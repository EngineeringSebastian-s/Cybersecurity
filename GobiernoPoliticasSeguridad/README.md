# Gobierno, Políticas de Seguridad e Integridad de Auditoría

Evaluación integral de gobierno de seguridad de la información, modelado normativo, cuantificación financiera de riesgo y demostración técnica de registros a prueba de manipulación para el caso **Mapfre Seguros España**, derivado de un compromiso interno mediante envenenamiento ARP (*ARP spoofing*) y suplantación de dirección IP.

| Atributo | Detalle |
|---|---|
| **Dominio** | Gobierno corporativo de seguridad, cumplimiento regulatorio, DRP y trazabilidad forense |
| **Caso evaluado** | Acceso no autorizado a base de datos de pólizas de vida por confianza implícita en IP interna |
| **Marcos aplicados** | ISO/IEC 27001:2022, Reglamento DORA (UE), RGPD, LOPDGDD, Ley 1581 y Ley 1273, NIST CSF 2.0, COBIT, ITIL |
| **Fecha de entrega** | 15 de noviembre de 2026 |

## Alcance y objetivo

Desarrollar desde la perspectiva de auditoría las trece actividades del caso: inventario y clasificación de diez activos críticos, identificación de vulnerabilidades arquitectónicas en capa 2 y capa 3, articulación entre leyes, normas, marcos y buenas prácticas, valoración matricial de riesgos antes y después de controles, estimación financiera por escenarios, plan de recuperación ante desastres (DRP), cronograma regulatorio de notificación y verificación ejecutable de integridad en bitácoras de auditoría.

## Estructura y entregables

- **[informe_gobierno_politicas_seguridad.pdf](informe_gobierno_politicas_seguridad.pdf)**: informe completo de auditoría y gobierno en formato institucional.
- **[informe_gobierno_politicas_seguridad.docx](informe_gobierno_politicas_seguridad.docx)** y **[informe_gobierno_politicas_seguridad.md](informe_gobierno_politicas_seguridad.md)**: versiones editable y fuente en Markdown.
- **[presentacion_gobierno_politicas_seguridad.pdf](presentacion_gobierno_politicas_seguridad.pdf)** y **[presentacion_gobierno_politicas_seguridad.pptx](presentacion_gobierno_politicas_seguridad.pptx)**: sustentación ejecutiva del caso.
- **[Guias/](Guias/)**: [guia_gobierno_politicas_seguridad.pdf](Guias/guia_gobierno_politicas_seguridad.pdf), [pautas_ejercicio_politicas.md](Guias/pautas_ejercicio_politicas.md) y [guion_sustentacion.md](Guias/guion_sustentacion.md).
- **[Diagramas/](Diagramas/)**: diez diagramas y gráficos técnicos sobre anatomía del ataque, cronología, modelo normativo, mapa de calor de riesgos, arquitectura Zero Trust, hoja de ruta a 180 días, monitoreo SIEM, impacto financiero, DRP y flujo legal de notificación.
- **[Implementacion/](Implementacion/)**: [politica_seguridad_informacion.md](Implementacion/politica_seguridad_informacion.md) (política corporativa modelo) y [auditoria_integridad_registros.py](Implementacion/auditoria_integridad_registros.py).
- **[Evidencias/](Evidencias/)** y **[Registros/](Registros/)**: capturas y salidas de ejecución de la prueba de detección e integridad criptográfica de registros.

## Hallazgos y controles principales

- **Eliminación de confianza por dirección IP**: sustitución de listas blancas de IP en base de datos por autenticación mutua con certificados (mTLS), identidades de servicio temporales, segmentación VLAN y *Dynamic ARP Inspection* (DAI) con *DHCP Snooping* en conmutadores.
- **Reducción del 66 % del riesgo residual y cumplimiento de plazos**: hoja de ruta en cuatro horizontes (0 a 180 días) alineada con ventanas estrictas de notificación (4 horas bajo DORA al supervisor financiero y 72 horas bajo RGPD a la autoridad de protección de datos).
- **Trazabilidad inmutable**: el prototipo ejecutable en Python encadena cada evento mediante hashes criptográficos, detecta modificaciones anómalas sobre pólizas con independencia de la IP de origen y evidencia cualquier intento de alterar el propio registro.
