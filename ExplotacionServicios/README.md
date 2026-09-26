# Explotación Controlada de Servicios y Análisis de Tráfico

Evaluación práctica de vulnerabilidades sobre un entorno virtualizado aislado con Kali Linux y DockerLabs, enfocada en el reconocimiento de red, la validación controlada de una puerta trasera en el servicio FTP (`vsftpd 2.3.4`, `CVE-2011-2523`) y la captura empírica de tráfico en texto plano.

| Atributo | Detalle |
|---|---|
| **Dominio** | Seguridad ofensiva controlada, virtualización y seguridad en redes |
| **Entorno evaluado** | Contenedor aislado `FirstHacking` (`172.17.0.2`) sobre Kali Linux 2026.2 en VMware Workstation |
| **Herramientas clave** | Nmap, SearchSploit / Exploit-DB (`49757.py`), Python, `tcpdump`, utilidades de red y administración Linux |
| **Fecha de ejecución** | 25 de septiembre de 2026 |

## Alcance y objetivo

Ejecutar de extremo a extremo la metodología de evaluación de un servicio expuesto en red local aislada: preparación y recuperación del hipervisor mediante *snapshots*, descubrimiento y comparación de perfiles de escaneo con Nmap, correlación de versión contra bases públicas de vulnerabilidades (NVD/NIST y Exploit-DB), obtención controlada de acceso administrativo, demostración de intercepción pasiva de credenciales/comandos sobre protocolos sin cifrado y catalogación práctica de cuarenta y un comandos operativos en Linux.

## Estructura y entregables

- **[informe_explotacion_servicios.pdf](informe_explotacion_servicios.pdf)**: informe técnico final en formato institucional.
- **[informe_explotacion_servicios.docx](informe_explotacion_servicios.docx)** y **[informe_explotacion_servicios.md](informe_explotacion_servicios.md)**: versiones editable y fuente en Markdown.
- **[Guias/guia_explotacion_servicios.pdf](Guias/guia_explotacion_servicios.pdf)**: guía oficial de la práctica.
- **[Evidencias/](Evidencias/)**: cuarenta capturas verificadas del despliegue, diagnóstico de migración de VM, escaneos, explotación, captura de paquetes y ejecución de comandos del sistema.

## Hallazgos y controles principales

- **Puerta trasera en `vsftpd 2.3.4` (`CVE-2011-2523`)**: la versión comprometida abre un intérprete de comandos como `root` en el puerto `6200/tcp` al recibir una secuencia específica en la autenticación, lo que exige control de integridad de paquetes (firmas criptográficas y repositorios oficiales) y gestión continua de parches.
- **Exposición por texto plano en FTP**: la captura en `docker0` con `tcpdump` evidenció banners y comandos legibles en tránsito, justificando la sustitución obligatoria de FTP por SFTP o FTPS con TLS moderno.
- **Resiliencia mediante virtualización**: el uso de *snapshots* previos a pruebas e aislamiento de subredes virtuales permitió resolver una falla de arranque del sistema base y garantiza entornos reproducibles por equipo de auditoría.
