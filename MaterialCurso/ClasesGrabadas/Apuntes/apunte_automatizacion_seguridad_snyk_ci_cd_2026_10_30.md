# Automatización continua de seguridad con Snyk en GitHub Actions

- **Área temática:** Desarrollo seguro, auditoría y pentesting
- **Fecha de referencia:** 2026-10-30
- **Conceptos y herramientas clave:** DevSecOps, GitHub Actions, workflows YAML, disparadores `push`, `schedule` y `workflow_dispatch`, `snyk monitor`, Security Gate, `--severity-threshold`, códigos de salida, identidades de máquina, secretos cifrados, rotación de tokens, *pull requests* de actualización
- **Práctica relacionada:** [SeguridadAplicaciones](../../../SeguridadAplicaciones/)

## Síntesis conceptual

Ejecutar escaneos de seguridad de forma manual no escala: consume tiempo, depende de la disciplina individual y deja ventanas en las que una vulnerabilidad nueva pasa inadvertida. DevSecOps resuelve este problema integrando la seguridad en el mismo pipeline que construye y despliega el software. El ciclo de seguridad automatizada tiene tres piezas: monitoreo continuo del estado del proyecto, una compuerta que impide integrar código vulnerable y un mecanismo de corrección que reduce el tiempo entre la detección y el parche.

La automatización introduce a la vez un nuevo activo crítico: las credenciales que usan las máquinas para actuar en nombre de la organización. El token de la plataforma de seguridad es una identidad de máquina con permisos programáticos; si se filtra, un atacante conoce todas las vulnerabilidades del proyecto sin necesidad de escanearlo. Por eso la gestión de secretos es parte inseparable de la automatización segura.

## Desarrollo técnico y normativo

### GitHub Actions como plataforma de automatización

GitHub Actions es la plataforma de integración y entrega continuas (CI/CD) de GitHub. Los flujos de trabajo se definen en archivos YAML dentro del directorio `.github/workflows/` (el punto inicial lo hace oculto y es la única ruta donde GitHub busca automatizaciones). Cada flujo declara:

| Elemento | Función |
|---|---|
| `on` | Disparadores: `push` a una rama, `schedule` con expresión cron, `workflow_dispatch` para ejecución manual, `pull_request` |
| `jobs` | Unidades de trabajo que se ejecutan en una máquina efímera (*runner*) |
| `runs-on` | Imagen del *runner*, por ejemplo `ubuntu-latest`, creada limpia en cada ejecución |
| `steps` | Pasos secuenciales: descargar el código, preparar el entorno y ejecutar comandos |

### Gestión de secretos e identidades de máquina

- El token de API de la organización en Snyk se obtiene desde la configuración de la organización.
- Nunca se escribe en el código ni en el YAML. Se registra como secreto del repositorio (Settings, Secrets and variables, Actions) con un nombre como `SNYK_TOKEN`.
- GitHub cifra el secreto en reposo, lo inyecta en memoria solo durante la ejecución del trabajo y lo descarta al finalizar; además lo enmascara en los registros.
- Ante cualquier sospecha de filtración, el token se revoca y se rota de inmediato.
- Distinguir identidades humanas de identidades de máquina permite aplicar mínimo privilegio, caducidad y auditoría específicas a cada tipo.

### Pieza 1: monitoreo programado

`snyk monitor --all-projects` registra una fotografía (*snapshot*) de las dependencias en el panel de Snyk y notifica por correo cuando se publica una vulnerabilidad nueva que afecta al proyecto, aunque el código no haya cambiado.

```yaml
# .github/workflows/snyk_monitor.yml
name: Snyk Monitor
on:
  push:
    branches: [main]
  schedule:
    - cron: "0 2 * * *"      # todos los días a las 02:00 UTC
  workflow_dispatch:          # botón de ejecución manual
jobs:
  monitor:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
      - run: npx snyk monitor --all-projects
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
```

El monitoreo programado aporta visibilidad de tendencia: el número de hallazgos críticos y altos puede evolucionar entre una revisión y otra sin intervención humana, ya sea porque se publican nuevas vulnerabilidades o porque se corrigen dependencias.

### Pieza 2: Security Gate

La compuerta de seguridad se ejecuta en cada `push` o `pull_request` y su función es bloquear, no registrar.

```yaml
# .github/workflows/security_gate.yml
name: Security Gate
on:
  push:
    branches: [main]
  pull_request:
jobs:
  gate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
      - run: npx snyk test --severity-threshold=high
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
```

**Códigos de salida.** Un proceso que termina con código `0` indica éxito; cualquier valor distinto de cero indica error y detiene el pipeline. `snyk test --severity-threshold=high` devuelve un código distinto de cero cuando encuentra al menos una vulnerabilidad alta o crítica, de modo que el trabajo falla intencionalmente y el cambio no avanza. Para que el bloqueo sea efectivo, el trabajo debe configurarse como verificación obligatoria en la protección de la rama principal.

| Comando | Propósito | Efecto en el pipeline |
|---|---|---|
| `snyk monitor` | Registrar y vigilar el estado del proyecto | No bloquea; notifica |
| `snyk test --severity-threshold=high` | Verificar dependencias contra un umbral | Bloquea si hay altas o críticas |
| `snyk code test` | Análisis estático del código propio | Puede bloquear según umbral |

Las notificaciones por correo pueden configurarse para enviarse solo ante fallos o también ante ejecuciones exitosas.

### Pieza 3: corrección automatizada

- **Dependencias actualizables:** se corrigen mediante *pull requests* de actualización. La plataforma indica qué hallazgos tienen versión corregida disponible y puede generar el cambio.
- **Fallas en el código propio:** la corrección depende del nivel de acceso y de control sobre el repositorio. Con control total es posible encadenar la alerta con un agente de IA que proponga el cambio y lo someta como *commit* o *pull request*, siempre sujeto a revisión humana y reescaneo.
- **Rol del analista:** no se limita a señalar. Si la falla está en una dependencia, se parchea; si está en el código, se reporta con detalle y se acompaña su corrección, para que la deuda técnica no se traslade a la siguiente auditoría.

## Criterios prácticos y controles defensivos

- Mantener los tres componentes del ciclo: monitoreo programado, compuerta de bloqueo y corrección con trazabilidad.
- Registrar los tokens exclusivamente como secretos cifrados; nunca en código, YAML, registros ni capturas.
- Rotar los tokens periódicamente y revocarlos de inmediato ante cualquier exposición.
- Configurar la compuerta como verificación requerida en la protección de rama para impedir fusiones que la omitan.
- Definir el umbral de severidad según el riesgo aceptado por la organización y documentarlo en una política de dependencias.
- Fijar las versiones de las acciones de terceros utilizadas en los flujos para reducir riesgos de cadena de suministro en el propio pipeline.
- Usar `workflow_dispatch` para ejecuciones bajo demanda durante auditorías o respuestas a incidentes.
- Revisar humanamente toda corrección automatizada antes de integrarla y confirmar con un reescaneo.
- Leer con detenimiento los requisitos de cada control antes de implementarlo y evitar automatizaciones que no responden a una necesidad definida.
