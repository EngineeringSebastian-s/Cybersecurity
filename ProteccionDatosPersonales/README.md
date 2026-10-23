# Protección de Datos Personales y Resiliencia Digital

Evaluación jurídico-técnica y plan integral de remediación para el caso **EduData Colombia S.A.S.**, una plataforma de gestión escolar afectada por la exfiltración no autorizada de registros personales, académicos y de salud de aproximadamente 35.000 usuarios, en su mayoría menores de edad.

| Atributo | Detalle |
|---|---|
| **Dominio** | Privacidad desde el diseño, cumplimiento regulatorio, observabilidad SIEM y resiliencia |
| **Caso evaluado** | Brecha de confidencialidad y cesión indebida a terceros en `EduData Colombia S.A.S.` |
| **Marcos aplicados** | RGPD, LOPDGDD, derechos ARCO-POL, ISO/IEC 27701, 27001 y 27002, NIST CSF, Ley 1581 de 2012 y Ley 1273 de 2009 |
| **Fecha de entrega** | 23 de octubre de 2026 |

## Alcance y objetivo

Diagnosticar las fallas organizacionales, técnicas y contractuales que permitieron el acceso con una cuenta inactiva de exfuncionario, la descarga masiva durante dos horas sin respuesta a las alertas y el uso comercial no autorizado de datos de menores; articulando el estándar europeo de responsabilidad proactiva (*accountability*) con el régimen colombiano de *habeas data* para diseñar controles preventivos, detectivos y de continuidad.

## Estructura y entregables

- **[informe_proteccion_datos_personales.pdf](informe_proteccion_datos_personales.pdf)**: informe de consultoría en formato institucional.
- **[informe_proteccion_datos_personales.docx](informe_proteccion_datos_personales.docx)** y **[informe_proteccion_datos_personales.md](informe_proteccion_datos_personales.md)**: versiones editable y fuente en Markdown.
- **[Guias/](Guias/)**: [guia_proteccion_datos_personales.pdf](Guias/guia_proteccion_datos_personales.pdf) y [pautas_entrega.txt](Guias/pautas_entrega.txt).
- **[Diagramas/](Diagramas/)**: seis diagramas en Mermaid (`.mmd`) y PNG sobre la cronología de la brecha, matriz de riesgos valorada, arquitectura de mínimo privilegio, correlación SIEM, integración DevSecOps y plan de continuidad ante interrupciones de 72 horas.

## Hallazgos y controles principales

- **Deber reforzado sobre datos de menores**: la recolección excesiva de información clínica y familiar sin minimización ni cifrado agravó el impacto legal bajo el artículo 7 de la Ley 1581 de 2012 y el artículo 8 del RGPD.
- **Gobierno de identidades y bajas laborales**: revocación automatizada de cuentas en el flujo de retiro, prohibición de cuentas compartidas, MFA obligatorio y bloqueo o alerta inmediata ante accesos geográficos anómalos y exportaciones masivas.
- **Contratos de encargo de tratamiento y monitoreo activo**: clausulado estricto de finalidad y supresión con proveedores terceros, acompañado de reglas de correlación SIEM con protocolo de escalamiento 24/7 y plan de resiliencia operativa para 72 horas.
