# Operación de un SOC moderno, respuesta ante incidentes, análisis forense y gestión de crisis

- **Área temática:** Gestión de incidentes y resiliencia digital
- **Fecha de referencia:** 2026-10-23
- **Conceptos y herramientas clave:** SOC, CSIRT, SIEM, SOAR, EDR/XDR, threat hunting, NIST SP 800-61, ciclo PICERL de SANS, cadena de custodia, orden de volatilidad, imagen bit a bit, SHA-256, Autopsy, FTK Imager, comité de crisis, BCP, DDoS
- **Práctica relacionada:** [RespuestaIncidentes](../../../RespuestaIncidentes/)

## Síntesis conceptual

La premisa de partida de la respuesta ante incidentes es que el ataque es inevitable: asumir que una organización nunca será comprometida es una irresponsabilidad estratégica. La pregunta relevante deja de ser si habrá un incidente para convertirse en cuándo ocurrirá y qué tan rápido la organización detecta, contiene y se recupera. Por eso la madurez se mide por la resiliencia (capacidad de seguir operando y volver a la normalidad) y no por la cantidad de firewalls desplegados. Un incidente mal gestionado destruye reputación y confianza, genera sanciones regulatorias y puede llevar a la quiebra, aun cuando el daño técnico inicial haya sido limitado.

Todo incidente tiene dos frentes simultáneos. El frente técnico, a cargo del SOC y del equipo de respuesta (CSIRT), sigue marcos probados como NIST SP 800-61 y el ciclo de seis fases de SANS. El frente ejecutivo exige rendir cuentas al negocio, decidir si la operación continúa o se detiene, comunicar a clientes y reguladores y activar la continuidad del negocio. La respuesta técnica es la mitad del trabajo; la otra mitad es la gestión de la crisis. El análisis forense conecta ambos frentes, porque convierte lo ocurrido en evidencia válida ante un auditor o un juez.

## Desarrollo técnico y normativo

### El panorama de amenazas moderno

- Los atacantes usan inteligencia artificial y automatización para clonar sitios legítimos, generar campañas de phishing personalizadas y producir scripts con técnicas de evasión de EDR.
- Existen modelos de servicio criminal (ransomware como servicio, exfiltración como servicio) que permiten a actores sin conocimientos técnicos contratar ataques completos.
- Los agentes de IA no están regulados, su propósito de diseño no siempre es transparente y la información que entregan debe cuestionarse; también se emplean para automatizar la extorsión. La personalización de esos sistemas se construye a partir de los datos que cada persona deja expuestos en redes.
- Como respuesta, las organizaciones aumentan la inversión en EDR/XDR avanzados y en capacidades proactivas de *threat hunting*.

### Por qué las organizaciones detectan tarde

| Causa | Efecto | Corrección |
|---|---|---|
| Ausencia de monitoreo continuo | El atacante permanece semanas sin ser visto (*dwell time* alto) | Centralización de registros en SIEM con casos de uso y guardia 24/7 |
| Procesos de respuesta indefinidos | Existe tecnología (incluso SOAR) pero nadie sabe qué hacer ante la alerta | *Playbooks* documentados, roles asignados y simulacros |
| Inteligencia de amenazas pobre o no fidedigna | Las alertas carecen de contexto y se ignoran | Fuentes de inteligencia verificadas e integradas al SIEM |

### Estructura del SOC y del CSIRT

- **SOC (Security Operations Center):** opera la monitorización, el triaje de alertas y la primera respuesta. Su gestión operativa abarca la supervisión de plataformas, la correlación de eventos y la escalada.
- **CSIRT (Computer Security Incident Response Team):** equipo que conduce la respuesta. Más que un gran departamento, lo indispensable es que los roles estén definidos y asignados: seguridad, redes, infraestructura, desarrollo, bases de datos, nube, jurídico y comunicaciones.
- **Competencias del equipo:** respuesta a incidentes, análisis forense digital, *threat hunting* (búsqueda proactiva de amenazas sin esperar la alerta del SIEM), análisis de malware (ingeniería inversa estática y dinámica) y perfil de equipo rojo para entender la perspectiva del atacante.

### Qué es y qué no es un incidente

Un incidente de seguridad es un evento que compromete la confidencialidad, la integridad o la disponibilidad de la información: ransomware, phishing exitoso, fuga de datos, denegación de servicio o amenaza interna (*insider threat*). Dos distinciones son esenciales:

- **Una alerta no es siempre un incidente.** Cincuenta intentos fallidos de inicio de sesión pueden ser un ataque de fuerza bruta o un usuario que olvidó su contraseña; la clasificación depende del contexto, el origen y la frecuencia.
- **No toda caída es un incidente de seguridad.** Una falla eléctrica, de hardware o de configuración interrumpe el servicio sin intención maliciosa; se trata como incidente de seguridad cuando hay acción deliberada. Aun así, un problema técnico puede escalar hasta convertirse en un asunto de la junta directiva.

### Ciclo de respuesta de SANS (PICERL)

NIST SP 800-61 agrupa algunas de estas etapas, pero el modelo de SANS las separa en seis fases:

| Fase | Objetivo | Ejemplo operativo |
|---|---|---|
| Preparación | Tener definidos procedimientos, responsables, herramientas, respaldos y canales de comunicación antes del incidente | Crear el CSIRT, centralizar registros en el SIEM, redactar *playbooks* y probar respaldos fuera de línea en un entorno aislado |
| Identificación | Confirmar si la alerta es un falso positivo o una intrusión real | El SIEM alerta por ejecución sospechosa de PowerShell con tráfico hacia una IP externa desconocida |
| Contención | Detener la propagación sin destruir evidencia | Aislar el equipo de la red mediante una regla del EDR, sin apagarlo, para que el ransomware no alcance el Directorio Activo y la memoria RAM se conserve |
| Erradicación | Eliminar la causa raíz | Aplicar el parche, cerrar el puerto expuesto, revocar credenciales, eliminar cuentas creadas por el atacante y el malware |
| Recuperación | Devolver los sistemas a producción de forma segura | Restaurar la base de datos desde un respaldo limpio, parchear y monitorear con atención reforzada antes de reabrir el servicio |
| Lecciones aprendidas | Analizar la brecha entre lo esperado y lo ocurrido y corregirla | Si el acceso inicial fue por una VPN sin MFA, imponer MFA obligatorio en un plazo corto; si una cuenta de un empleado retirado seguía activa, revisar toda la gestión de identidades |

### Análisis forense digital

**Cadena de custodia.** Registro documental de quién recolectó cada evidencia, en qué momento, dónde se almacenó y quién la manipuló posteriormente. Si la cadena se rompe, la evidencia pierde validez ante un juez o un auditor.

**Orden de volatilidad.** La evidencia se degrada con el tiempo, por lo que se recolecta primero lo que desaparece antes:

1. Memoria RAM: procesos en ejecución, conexiones activas, claves y credenciales en texto plano.
2. Archivos temporales, caché y espacio de intercambio (*swap*).
3. Disco duro.
4. Almacenamiento en la nube y respaldos remotos.

Esta jerarquía explica por qué la contención aísla el equipo en lugar de apagarlo: apagar destruye el contenido de la memoria.

**Proceso forense sistemático.**

| Etapa | Práctica |
|---|---|
| Adquisición | Clonación bit a bit del medio; nunca se trabaja sobre el original |
| Preservación | Uso de bloqueador de escritura y cálculo del hash SHA-256 del original y de la copia para demostrar que son idénticos |
| Análisis | Examen de la copia con herramientas como Autopsy o FTK Imager |
| Presentación | Informe pericial reproducible, con la metodología y los hallazgos |

```bash
# Verificación de integridad de una imagen forense frente al original
sha256sum /dev/sdb            # hash del medio original (con bloqueador de escritura)
sha256sum evidencia_sdb.img   # hash de la imagen adquirida; ambos deben coincidir
```

### Gestión de crisis

- **Comité de crisis:** dirección general, área legal, tecnología, talento humano y comunicaciones. Las decisiones son de negocio, no solo técnicas.
- **Plan de continuidad del negocio (BCP):** procedimientos manuales o alternos que permiten seguir operando mientras se reconstruye la infraestructura.
- **Comunicación de crisis:** mensajes coherentes a clientes, prensa y reguladores. En Colombia, una fuga de datos personales obliga a notificar a la Superintendencia de Industria y Comercio conforme a la Ley 1581 de 2012. Ocultar un ataque suele causar más daño que el ataque mismo.

**Caso tipo: denegación de servicio contra una entidad financiera.** Ante un ataque DDoS en un día de alta transaccionalidad, el equipo técnico conmuta el tráfico hacia servicios de mitigación en la nube (por ejemplo Cloudflare o Akamai), mientras el comité comunica que los fondos están seguros para evitar el pánico de los clientes. Superada la emergencia, la red se rediseña con limitación de tasa (*rate limiting*) y capacidad de absorción permanente.

## Criterios prácticos y controles defensivos

- Asumir el compromiso como escenario de planeación: el incidente es inevitable, la interrupción prolongada y el pánico no lo son.
- Definir roles del CSIRT con nombres, suplentes y canales de contacto fuera de banda antes de que ocurra un incidente.
- Centralizar registros en un SIEM con retención suficiente y casos de uso probados; una herramienta SOAR sin *playbooks* no aporta respuesta.
- Clasificar cada alerta con contexto (origen, frecuencia, activo afectado) antes de declararla incidente, para reducir falsos positivos y fatiga.
- Contener aislando de la red, nunca apagando ni reinstalando de inmediato; capturar primero la memoria volátil.
- Mantener respaldos fuera de línea e inmutables y probar su restauración periódicamente en entornos aislados.
- Documentar la cadena de custodia desde el primer minuto y calcular hashes de toda evidencia adquirida.
- Cerrar cada incidente con un análisis de lecciones aprendidas que produzca acciones con responsable y fecha.
- Incluir en el plan de crisis las obligaciones de notificación regulatoria y mensajes preaprobados para clientes y prensa.
- Desarrollar capacidad proactiva de *threat hunting* en lugar de depender exclusivamente de alertas reactivas.
- Usar NIST SP 800-61 y el portal del NIST NCCoE como referencias de implementación y madurez.
