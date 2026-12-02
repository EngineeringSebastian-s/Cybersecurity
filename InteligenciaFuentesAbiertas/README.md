# Inteligencia de Fuentes Abiertas (OSINT) y Correlación de Huella Digital

Evaluación pasiva de inteligencia de fuentes abiertas (*Open-Source Intelligence*) orientada a reconstruir la superficie de exposición pública de una marca digital y creador de contenido autorizado, correlacionar activos técnicos y comerciales mediante **Maltego** y formular medidas priorizadas contra ingeniería social, suplantación de correo y abuso de marca.

| Atributo | Detalle |
|---|---|
| **Dominio** | Reconocimiento pasivo, huella digital, seguridad de correo/DNS y modelado de amenazas |
| **Alcance técnico** | Recolección estrictamente pasiva sobre activos públicos de marca, canales, certificados y DNS |
| **Herramientas clave** | Maltego CE 4.14, Google / Bing / Brave Dorking, Sherlock, Maigret, WhatsMyName, theHarvester, `crt.sh`, `dnstwist`, RDAP/WHOIS, ExifTool |
| **Fecha de ejecución** | 2 de diciembre de 2026 |

## Alcance y objetivo

Responder con rigor metodológico qué información abierta puede correlacionar un adversario sin interactuar con los sistemas del objetivo y cómo dicha exposición habilita vectores reales de ataque (compromiso de cuentas mediante falsas propuestas comerciales, suplantación de dominio por políticas DMARC permisivas, toma de subdominios o fraude por reventa no autorizada), aplicando estrictamente el principio de minimización y enmascaramiento de datos sensibles de terceros.

## Estructura y entregables

- **[informe_inteligencia_fuentes_abiertas.pdf](informe_inteligencia_fuentes_abiertas.pdf)**: informe técnico completo en formato institucional.
- **[informe_inteligencia_fuentes_abiertas.docx](informe_inteligencia_fuentes_abiertas.docx)** y **[informe_inteligencia_fuentes_abiertas.md](informe_inteligencia_fuentes_abiertas.md)**: versiones editable y fuente en Markdown.
- **[Guias/guia_inteligencia_fuentes_abiertas.pdf](Guias/guia_inteligencia_fuentes_abiertas.pdf)**: guía metodológica oficial de la práctica de huella digital y Maltego.
- **[Diagramas/](Diagramas/)**: flujo metodológico de las siete fases OSINT (`metodologia_investigacion_osint.mmd` / `.png`) y matriz de riesgo de los hallazgos (`matriz_riesgo_exposicion.png`).
- **[Evidencias/](Evidencias/)**: veinticuatro evidencias visuales anonimizadas de *dorking*, enumeración de alias, infraestructura DNS/CT, inspección EXIF y correlación gráfica en Maltego.
- **[Registros/](Registros/)**: quince salidas técnicas depuradas (DNS en resolutores cruzados, transparencia de certificados, RDAP/WHOIS, permutaciones `dnstwist`, extractos de alias, ExifTool y [bitacora_consultas.csv](Registros/bitacora_consultas.csv)).
- **[Implementacion/](Implementacion/)**: [generar_grafo_maltego.py](Implementacion/generar_grafo_maltego.py), grafos nativos (`.mtgx`, `.mtgl`), exportación abierta [grafo_huella_correlacionado.graphml](Implementacion/grafo_huella_correlacionado.graphml) (60 entidades y 70 relaciones), [entidades_correlacionadas.csv](Implementacion/entidades_correlacionadas.csv) y [reporte_maltego.pdf](Implementacion/reporte_maltego.pdf).

## Hallazgos y controles principales

- **Riesgo de suplantación por `DMARC p=none`**: aunque el dominio principal define `SPF -all`, la política DMARC en modo monitoreo permite que correos suplantados lleguen a destinatarios; se recomienda transición gradual a `p=quarantine` y `p=reject` revisando reportes RUA.
- **Separación de canales comerciales y cuentas personales**: retirar direcciones personales expuestas en sitios públicos, proteger cuentas críticas con llaves físicas de seguridad (FIDO2) y validar fuera de banda cualquier adjunto o enlace en ofertas de patrocinio.
- **Higiene de dominios y monitoreo de marca**: corregir delegaciones DNS colgantes (`SERVFAIL`/`REFUSED`) en dominios secundarios, depurar subdominios históricos expuestos en registros `crt.sh` y gestionar bajas por uso no autorizado de marca.
