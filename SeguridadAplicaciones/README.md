# Auditoría de Seguridad de Aplicaciones (AppSec) y DevSecOps

Auditoría real de seguridad de software sobre los veinte repositorios de la organización **SmartPotTech** (plataforma IoT de monitoreo hidropónico en transición arquitectónica del Stack A en Java/MongoDB/React al Stack B en Go/PostgreSQL/SolidJS/Rust), ejecutando el ciclo completo de detección, priorización, remediación verificada y automatización *shift-left*.

| Atributo | Detalle |
|---|---|
| **Dominio** | Seguridad de aplicaciones (SCA, SAST, contenedores), reglas personalizadas y CI/CD |
| **Proyecto auditado** | Organización `SmartPotTech` (20 repositorios, 43 proyectos monitoreados en Snyk) |
| **Herramientas clave** | Snyk CLI y Web (Open Source, Code, Container), Semgrep, CodeQL, GitHub Actions, `pre-commit`, Docker |
| **Fechas de auditoría** | 1 de noviembre de 2026 (cierre de auditoría) · 1 de diciembre de 2026 (verificación de PRs en `main`) |

## Alcance y objetivo

Evaluar de manera transversal dependencias de código abierto, código propio e imágenes de contenedor en ambos stacks; contrastar hallazgos entre Snyk, CodeQL, Dependabot y `cargo-audit`; remediar cuatro vulnerabilidades representativas comprobando su cierre mediante reescaneo e inspección de artefactos compilados; e implantar reglas preventivas automatizadas en el entorno local y en GitHub Actions.

## Estructura y entregables

- **[informe_seguridad_aplicaciones.pdf](informe_seguridad_aplicaciones.pdf)**: informe técnico de auditoría AppSec en formato institucional.
- **[informe_seguridad_aplicaciones.docx](informe_seguridad_aplicaciones.docx)** y **[informe_seguridad_aplicaciones.md](informe_seguridad_aplicaciones.md)**: versiones editable y fuente en Markdown.
- **[Guias/guia_seguridad_aplicaciones.pdf](Guias/guia_seguridad_aplicaciones.pdf)**: guía oficial de implementación práctica con Snyk CLI.
- **[Diagramas/](Diagramas/)**: ocho modelos arquitectónicos y de secuencia (`.mmd` y `.png`) sobre ambos stacks, el ciclo AppSec, vectores SSRF/Jackson/capas Docker/Go y el flujo CI/CD.
- **[Evidencias/](Evidencias/)** y **[Registros/](Registros/)**: veintiuna capturas comparativas (antes y después), veinticuatro salidas completas de consola y los cuatro parches `.diff` aplicados.
- **[Implementacion/](Implementacion/)**: controles listos para producción: [reglas_semgrep_smartpot.yml](Implementacion/reglas_semgrep_smartpot.yml), [flujo_ci_security_gate.yml](Implementacion/flujo_ci_security_gate.yml), [pre_commit_seguridad.yaml](Implementacion/pre_commit_seguridad.yaml), [plantilla_pr_seguridad.md](Implementacion/plantilla_pr_seguridad.md), [politica_dependencias.md](Implementacion/politica_dependencias.md), [reglas_agente_seguridad.cursorrules](Implementacion/reglas_agente_seguridad.cursorrules) y [control_positivo_mapper.java](Implementacion/control_positivo_mapper.java).

## Hallazgos y controles principales

- **Remediación verificada de cuatro vectores (V1 a V4)**: cierre de SSRF en scripts de QA mediante validación estricta de *loopback* (`PR #8`), actualización de `jackson-databind` y `logback` verificando el `.jar` final (`PR #121` y `#123`), alineación del *toolchain* de Go `1.27.3` (`PR #14`) y análisis de regresión funcional al endurecer capas base en PostgreSQL (`PR #10`).
- **Inspección de artefactos reales frente a manifiestos**: se demostró cómo un `pom.xml` secundario dentro del árbol puede inducir falsos positivos o desalineaciones si no se contrasta contra el grafo efectivo de dependencias del binario empaquetado.
- **Compuertas automáticas (*Security Gates*)**: reglas propias en Semgrep validadas con controles positivos y flujo de integración continua que exige reescaneo limpio antes de fusionar cambios.
