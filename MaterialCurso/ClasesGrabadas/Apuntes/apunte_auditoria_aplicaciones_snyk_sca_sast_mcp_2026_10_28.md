# Auditoría de seguridad de aplicaciones con Snyk: SCA, SAST, priorización y remediación asistida con MCP

- **Área temática:** Desarrollo seguro, auditoría y pentesting
- **Fecha de referencia:** 2026-10-28
- **Conceptos y herramientas clave:** AppSec, cadena de suministro de software, deuda técnica, alucinación de dependencias, Snyk (web, CLI, MCP), SCA, SAST, CWE, CVSS, Priority Score, exploit maturity, reachability, *shift left*, Quality Gates, Model Context Protocol, revisión humana
- **Práctica relacionada:** [SeguridadAplicaciones](../../../SeguridadAplicaciones/)

## Síntesis conceptual

El modelo de defensa perimetral, la analogía del castillo y el foso con firewall, DMZ y VPN, ya no es suficiente. Hoy la intrusión ocurre por un endpoint mal programado, una API pública o una inyección SQL, y para el firewall ese exploit es una petición HTTP legítima con código 200. La capa de aplicación se convirtió en el principal campo de batalla. A esto se suma que entre el 85 % y el 90 % del software moderno está compuesto por dependencias de código abierto: la organización escribe apenas una fracción del código que ejecuta y hereda la seguridad de miles de desarrolladores externos.

La auditoría de seguridad de aplicaciones (AppSec) debe ser continua y estar integrada al flujo del desarrollador. Herramientas como Snyk adoptan una filosofía orientada al desarrollador (*developer-first*): ayudar a corregir en el origen en lugar de castigar al final. Su valor no está solo en detectar, sino en priorizar lo realmente explotable, documentar la trazabilidad y cerrar el ciclo con controles automáticos. La asistencia con inteligencia artificial acelera la remediación, pero exige revisión humana obligatoria y límites explícitos a lo que el agente puede hacer.

## Desarrollo técnico y normativo

### Por qué falla el modelo tradicional

- **Desarrollo acelerado y asistido por IA:** el código generado rápidamente sin controles de arquitectura multiplica la deuda técnica (código rápido hoy, problema mañana, sin buenas prácticas ni pruebas).
- **Alucinación de dependencias:** los modelos de lenguaje sugieren paquetes inexistentes; los atacantes publican paquetes maliciosos con esos nombres en registros como npm o PyPI para que sean instalados.
- **Desventaja operativa:** la proporción habitual es de un analista de seguridad por cada 50 a 100 desarrolladores, lo que hace inviable la revisión manual exhaustiva.
- **Pentest tardío:** una prueba de penetración pocas semanas antes del lanzamiento entrega decenas de hallazgos críticos que no alcanzan a corregirse, genera fatiga y abunda en falsos positivos.

### Componentes de la plataforma Snyk

- **Consola central:** proyectos conectados desde GitHub, Bitbucket o registros de contenedores, con el árbol de dependencias de cada uno.
- **Base de datos de vulnerabilidades propia:** actualizada casi en tiempo real, frente a la latencia habitual del NVD.
- **Tres modos de uso:** interfaz web conectada al repositorio, línea de comandos (CLI) e integración en el editor mediante MCP (por ejemplo, en Cursor o Visual Studio Code).

### Los dos motores de análisis

| Motor | Qué analiza | Qué detecta | Archivos típicos |
|---|---|---|---|
| SCA (Software Composition Analysis) | Dependencias y librerías de terceros, directas y transitivas | CVE conocidos, riesgos de licencia, paquetes obsoletos | `package.json`, archivos de bloqueo, `requirements.txt`, `pom.xml` |
| SAST (Static Application Security Testing) | Código fuente propio, sin ejecutarlo (caja blanca) | Inyección SQL, XSS, *path traversal*, control de acceso roto | Código fuente de la aplicación |

Regla práctica: SAST corrige el código propio; SCA revisa la cadena de suministro. Son complementarios y ninguno reemplaza al otro. Un solo complemento instalado puede arrastrar decenas de vulnerabilidades transitivas sin que el desarrollador haya escrito una línea vulnerable.

### Identificadores y métricas de severidad

| Identificador | Qué representa | Administrador | Ejemplo |
|---|---|---|---|
| CWE | Tipo o clase de debilidad | MITRE | CWE-79 (XSS), CWE-89 (inyección SQL) |
| CVE | Vulnerabilidad concreta en un producto y versión | Programa CVE | Identificador único por hallazgo |
| CVSS | Severidad técnica en escala de 0 a 10 | FIRST | 9,8 crítica |
| Priority Score | Prioridad contextual de 0 a 1000 | Snyk | Combina severidad, explotabilidad y contexto |

**Priority Score.** Resuelve la fatiga de alertas: un CVSS de 9 no siempre es lo más urgente. Integra la severidad base, la madurez del exploit, la accesibilidad del código vulnerable, la inteligencia de amenazas, la facilidad de corrección y el contexto de negocio.

### Priorizar lo explotable

- **Exploit maturity:** existencia de un exploit funcional publicado o de explotación activa.
- **Reachability:** si la aplicación efectivamente invoca la función vulnerable. Una librería vulnerable presente en disco cuya función nunca se ejecuta baja de prioridad, lo que ahorra horas de trabajo.
- **Exposición en producción:** una vulnerabilidad XSS en un componente que se ejecuta en el navegador del cliente final prima sobre una falla en una herramienta de compilación.

Los hallazgos pueden agruparse por superficie de ejecución:

| Superficie | Ejemplos de debilidad |
|---|---|
| Tiempo de ejecución | XSS (CWE-79), confusión de tipos en deserialización (CWE-843) |
| Tiempo de compilación | Binarios descargados por rutas no controladas o sin verificación de integridad (CWE-426, CWE-494) |
| Red y transporte | Inyección CRLF, validación deficiente de certificados TLS (CWE-295) con riesgo de intermediario, validación de origen insuficiente (CWE-346) |

### Uso de la línea de comandos

```bash
# Ejecutar sin instalación global: evita conflictos y usa siempre la versión vigente
npx snyk auth                       # autenticación con el token de la organización
npx snyk test --all-projects        # SCA sobre todos los manifiestos del repositorio
npx snyk code test                  # SAST sobre el código propio
npx snyk monitor --all-projects     # registra un snapshot y notifica nuevas vulnerabilidades
```

- Algunas correcciones de dependencias se resuelven con una actualización (Snyk puede proponer el *commit* o el *pull request*); las fallas de código se corrigen en el editor.
- Los antivirus pueden bloquear los scripts del CLI; en ese caso se configuran exclusiones controladas.

### *Shift left* y Quality Gates

Desplazar la seguridad a la izquierda significa auditar en el origen: el editor y el repositorio. Las compuertas de calidad (*Quality Gates*) bloquean el pipeline de CI/CD cuando entra una vulnerabilidad crítica que ya tiene parche disponible. Funcionan como una baranda que guía, no como un policía que sanciona.

### Remediación asistida con IA mediante MCP

El Model Context Protocol (MCP), propuesto por Anthropic, conecta un modelo de lenguaje con herramientas externas y le permite actuar (corregir, ejecutar, consultar) además de diagnosticar. La arquitectura combina el CLI de Snyk, el agente del editor, un servidor MCP local y la API de Snyk; requiere conexión a internet y que el agente esté en modo agente y no en modo de consulta.

Flujo de trabajo recomendado:

1. Indicar al agente que actúe como analista, audite el proyecto con Snyk (SCA y SAST) filtrando severidad alta o superior y guarde el resultado en un informe Markdown.
2. Mantener un archivo de seguimiento de estado que registre cada hallazgo y su corrección, útil para automatizaciones y trazabilidad.
3. Generar, por cada hallazgo crítico, una ficha con versiones afectadas y corregidas, impacto, causa raíz, corrección, mitigaciones y referencias.
4. Aplicar la corrección y verificar con un reescaneo que el hallazgo desaparece.
5. Confirmar la versión efectivamente resuelta (no solo la declarada en el manifiesto) y reforzar con controles complementarios, como una política de seguridad de contenido (CSP) frente a XSS.

**Límites del agente.** Sin reglas que acoten su alcance, la IA puede instalar de más y reintroducir deuda técnica. Las capacidades de control del equipo (*computer use*) con privilegios administrativos pueden dañar el sistema operativo si se usan mal. Conviene definir reglas del agente con compuertas humanas sucesivas (propuesta, diseño, código), sin avanzar a la siguiente sin aprobar la anterior.

**Revisión humana obligatoria.** Toda corrección se valida para no romper la lógica de negocio y se confirma con un reescaneo. El auditor actúa como un filtro que no debe dejar pasar nada y busca la causa raíz, no solo el parche.

### Valor de cumplimiento

La documentación generada (informes, estado, reescaneos) constituye evidencia de trazabilidad para auditorías y marcos como ISO/IEC 27001, SOC 2 y PCI DSS. El ciclo cerrado queda así: el CLI escanea, el agente documenta, el MCP aplica el parche con revisión humana y el flujo de integración continua bloquea los cambios vulnerables sin frenar la entrega.

## Criterios prácticos y controles defensivos

- Combinar siempre SCA y SAST; cubrir también imágenes de contenedor cuando la aplicación se despliega en ellas.
- Priorizar por explotabilidad y alcanzabilidad, no solo por CVSS, para evitar la fatiga de alertas.
- Verificar paquetes sugeridos por asistentes de IA antes de instalarlos: existencia, mantenedor, antigüedad y popularidad.
- Ejecutar el CLI con `npx` y versionar la configuración de escaneo junto al código.
- Revisar la versión resuelta en el artefacto final, no solo la declarada en el manifiesto.
- Integrar compuertas en CI/CD que bloqueen severidades altas o críticas con parche disponible.
- Acotar a los agentes de IA con reglas explícitas, modo de permisos mínimos y aprobaciones humanas por etapa.
- Exigir reescaneo antes y después de cada corrección como evidencia en el *pull request*.
- Conservar los informes y archivos de estado como evidencia de cumplimiento.
- Nunca versionar tokens de la plataforma; usar variables de entorno o gestores de secretos.
