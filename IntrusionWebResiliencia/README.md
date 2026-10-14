# Intrusión Web Controlada y Resiliencia Operacional

Práctica integradora dividida en dos escenarios locales autorizados sobre Kali Linux: una intrusión completa sobre la máquina **BorazuwarahCTF** (enumeración web, metadatos, fuerza bruta SSH y escalada de privilegios) y una evaluación cuantitativa de disponibilidad sobre el endpoint `wp-cron.php` de **WordPress** bajo restricciones de contenedor.

| Atributo | Detalle |
|---|---|
| **Dominio** | Pentesting web/sistemas y pruebas controladas de agotamiento de recursos |
| **Entorno evaluado** | Contenedor `BorazuwarahCTF` (`172.17.0.2`) y pila Docker Compose WordPress + MySQL (`0,5 vCPU`, `512 MB RAM`) |
| **Herramientas clave** | Nmap, cURL, ExifTool, Hydra, WhatWeb, Nikto, Gobuster, SearchSploit, ApacheBench (`ab`), `wrk`, Docker |
| **Fecha de ejecución** | 13 de octubre de 2026 |

## Alcance y objetivo

Demostrar empíricamente las dos vertientes del aseguramiento técnico: cómo el encadenamiento de fugas de información en metadatos, credenciales débiles y políticas `sudo` permisivas compromete por completo un servidor con paquetes actualizados, y cómo un endpoint funcional expuesto sin control de tasa (`wp-cron.php`) degrada severamente la disponibilidad de una aplicación web.

## Estructura y entregables

- **[informe_intrusion_web_resiliencia.pdf](informe_intrusion_web_resiliencia.pdf)**: informe técnico completo en formato institucional.
- **[informe_intrusion_web_resiliencia.docx](informe_intrusion_web_resiliencia.docx)** y **[informe_intrusion_web_resiliencia.md](informe_intrusion_web_resiliencia.md)**: versiones editable y fuente en Markdown.
- **[Guias/](Guias/)**: [guia_intrusion_web_resiliencia.pdf](Guias/guia_intrusion_web_resiliencia.pdf) junto con las guías operativas detalladas [guia_ctf_borazuwarah.md](Guias/guia_ctf_borazuwarah.md) y [guia_wordpress_wpcron.md](Guias/guia_wordpress_wpcron.md).
- **[Implementacion/docker_compose_wordpress.yaml](Implementacion/docker_compose_wordpress.yaml)**: definición reproducible del entorno WordPress acotado en CPU y memoria para pruebas de estrés.
- **[Evidencias/](Evidencias/)**: cincuenta y dos capturas documentadas y verificadas por hash SHA-256 que cubren ambas fases del laboratorio.

## Hallazgos y controles principales

- **Compromiso sin CVE mediante errores de configuración**: OpenSSH 9.2 y Apache 2.4.59 carecían de exploits públicos aplicables; la intrusión prosperó por un usuario filtrado en metadatos EXIF, una clave trivial (`123456`) y una regla `(ALL : ALL) ALL` en `sudoers`.
- **Cuantificación de degradación en `wp-cron.php`**: bajo carga concurrente con ApacheBench y `wrk`, el contenedor alcanzó su techo de CPU (~50 %) y 99,97 % de RAM, elevando la latencia desde `0,045 s` en reposo hasta picos de `40,49 s` con 213 *timeouts*.
- **Mitigación efectiva en dos capas**: desactivar `DISABLE_WP_CRON` delegando la programación al `cron` del sistema operativo no basta por sí solo ante peticiones directas; es indispensable bloquear o limitar por tasa el acceso externo a `/wp-cron.php` en el servidor web o proxy inverso.
