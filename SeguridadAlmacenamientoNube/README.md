# Seguridad de Almacenamiento en la Nube (AWS S3)

Ejecución controlada sobre infraestructura real de **Amazon Web Services (AWS)** para demostrar cómo una configuración permisiva en políticas de **Amazon S3** expone objetos sin necesidad de vulnerabilidades de software, cómo actúan las barreras de bloqueo de acceso público y cómo automatizar tanto la auditoría de postura como los mecanismos seguros de compartición y recuperación.

| Atributo | Detalle |
|---|---|
| **Dominio** | Seguridad en la nube, gestión de identidades y políticas de recursos (CSPM / IAM) |
| **Entorno evaluado** | Cuenta corporativa real de AWS operada mediante AWS CLI con restricción por IP de origen |
| **Herramientas clave** | AWS CLI (`s3`, `s3api`), IAM / Bucket Policies, Bash, `curl`, URLs prefirmadas SigV4, SSE-S3, versionado |
| **Fechas de ejecución** | 20 de noviembre de 2026 (diseño inicial) · 2 de diciembre de 2026 (verificación completa en AWS) |

## Alcance y objetivo

Ejecutar de forma segura y reproducible los pasos de exposición y remediación de un bucket S3 sin abrir recursos a Internet general (combinando `PublicAccessBlock` activo con políticas acotadas por condición `aws:SourceIp`), extendiendo el ejercicio con cuatro controles de ingeniería en producción: auditoría automatizada de múltiples buckets con códigos de salida para CI/monitoreo, exposición de alcance mínimo por prefijo, entrega temporal mediante URLs prefirmadas y recuperación ante borrado/sobrescritura con cifrado y versionado.

## Estructura y entregables

- **[informe_seguridad_almacenamiento_nube.pdf](informe_seguridad_almacenamiento_nube.pdf)**: informe técnico en formato institucional.
- **[informe_seguridad_almacenamiento_nube.docx](informe_seguridad_almacenamiento_nube.docx)** y **[informe_seguridad_almacenamiento_nube.md](informe_seguridad_almacenamiento_nube.md)**: versiones editable y fuente en Markdown.
- **[Guias/guia_seguridad_almacenamiento_nube.pdf](Guias/guia_seguridad_almacenamiento_nube.pdf)**: guía oficial de la práctica de almacenamiento en la nube.
- **[Diagramas/](Diagramas/)**: modelos de evaluación lógica de acceso en S3 y máquina de estados de la práctica (`.mmd` y `.png`).
- **[Implementacion/](Implementacion/)**: [practica_bucket_s3.sh](Implementacion/practica_bucket_s3.sh) (orquestador completo con limpieza garantizada mediante `trap`) y [auditoria_buckets_s3.sh](Implementacion/auditoria_buckets_s3.sh) (inspector automatizado de postura S3).
- **[Evidencias/](Evidencias/)** y **[Registros/](Registros/)**: trece capturas y trece trazas completas de ejecución verificadas sobre AWS.

## Hallazgos y controles principales

- **Defensa en capas con `BlockPublicAccess`**: mantener los cuatro indicadores de bloqueo activos a nivel de cuenta y de bucket impide que una política `*` mal redactada publique objetos accidentalmente a todo Internet.
- **Alternativas seguras a la apertura de buckets**: uso de URLs prefirmadas con expiración corta para terceros autenticados temporalmente, políticas acotadas a prefijos específicos únicamente cuando el caso lo exige, o distribución mediante CloudFront con Origin Access Control (OAC).
- **Auditoría continua y resiliencia de datos**: el script `auditoria_buckets_s3.sh` evalúa bloqueo público, estado efectivo de política, comodines condicionales, cifrado por defecto y versionado, permitiendo integrar el control en flujos continuos.
