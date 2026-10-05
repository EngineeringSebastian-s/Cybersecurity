# Diagnóstico de Seguridad y Respuesta ante Ciberataques

Consultoría técnica de análisis post-incidente, modelado de amenazas y diseño de arquitectura defensiva en la nube para el caso empresarial **Novacom Digital S.A.S.** tras un evento combinado de intrusión por credenciales comprometidas, movimiento lateral y afectación de disponibilidad.

| Atributo | Detalle |
|---|---|
| **Dominio** | Respuesta a incidentes, arquitectura de defensa en profundidad y continuidad operativa |
| **Caso evaluado** | Migración acelerada a la nube sin controles base en `Novacom Digital S.A.S.` |
| **Marcos aplicados** | ISO/IEC 27001, NIST CSF, NIST SP 800-61 (respuesta a incidentes), NIST SP 800-34 (contingencia), Ley 1581 y Ley 1273 |
| **Fecha de entrega** | 5 de octubre de 2026 |

## Alcance y objetivo

Reconstruir la cadena causal del incidente a partir de las debilidades técnicas, operativas y humanas descritas en el caso, evaluar su impacto sobre la tríada de confidencialidad, integridad y disponibilidad (CID) y estructurar un plan integral de contención, erradicación, recuperación y endurecimiento arquitectónico alineado con estándares internacionales y legislación colombiana.

## Estructura y entregables

- **[informe_respuesta_incidentes.pdf](informe_respuesta_incidentes.pdf)**: informe ejecutivo y técnico en formato institucional.
- **[informe_respuesta_incidentes.docx](informe_respuesta_incidentes.docx)** y **[informe_respuesta_incidentes.md](informe_respuesta_incidentes.md)**: versiones editable y fuente en Markdown.
- **[Guias/guia_respuesta_incidentes.pdf](Guias/guia_respuesta_incidentes.pdf)**: enunciado oficial del caso práctico.
- **[Diagramas/](Diagramas/)**: modelos en Mermaid (`.mmd`) e imágenes renderizadas (`.png`) de la línea de tiempo del incidente, anatomía del ataque, estrategia de defensa en profundidad, arquitectura segura en la nube y mapa resumen ejecutivo.

## Hallazgos y controles principales

- **Falla sistémica de control de acceso**: ausencia de autenticación multifactor (MFA), reutilización de credenciales y privilegios excesivos facilitaron el acceso inicial y la propagación interna; se define una matriz estricta de control de acceso basado en roles (RBAC) bajo mínimo privilegio.
- **Red plana sin visibilidad**: la carencia de segmentación lógica y monitoreo centralizado impidió contener el movimiento lateral; se diseña una arquitectura cloud segmentada con WAF, VPN/ZTNA, VPC aisladas por entorno y telemetría centralizada en SIEM.
- **Recuperación verificable**: incorporación de copias de seguridad inmutables bajo regla 3-2-1-1-0 y procedimientos formales de respuesta y contingencia con tiempos objetivo definidos.
