# Ciberseguridad Informática y Resiliencia Digital

Portafolio técnico de auditorías, laboratorios prácticos, controles defensivos y material de referencia desarrollados durante el **Diplomado en Ciberseguridad Informática y Resiliencia Digital** en el **Politécnico Colombiano Jaime Isaza Cadavid** (Facultad de Ingenierías, 2026).

El repositorio cubre el ciclo integral de la seguridad de la información: reconocimiento pasivo, explotación controlada en entornos aislados, seguridad de aplicaciones y contenedores en integración continua, protección de almacenamiento en la nube, respuesta ante incidentes, privacidad de datos personales y gobierno corporativo bajo estándares internacionales.

## Estructura del portafolio

Cada módulo práctico sigue una estructura homogénea con su informe técnico en tres formatos (`.pdf`, `.docx` y `.md`), enunciados en `Guias/` y artefactos verificables organizados en `Diagramas/`, `Evidencias/`, `Registros/` e `Implementacion/`.

| Módulo | Dominio técnico y normativo | Caso / Entorno evaluado | Herramientas y marcos clave | Entregables principales |
|---|---|---|---|---|
| [ExplotacionServicios](ExplotacionServicios/) | Explotación controlada de servicios y análisis de tráfico | Máquina DockerLabs `FirstHacking` sobre Kali Linux | Kali Linux, Nmap, Exploit-DB (`CVE-2011-2523`), `tcpdump`, VMware | [Informe PDF](ExplotacionServicios/informe_explotacion_servicios.pdf) · [Fuente MD](ExplotacionServicios/informe_explotacion_servicios.md) |
| [RespuestaIncidentes](RespuestaIncidentes/) | Diagnóstico de ciberataque y defensa en profundidad | Caso empresarial `Novacom Digital S.A.S.` | ISO/IEC 27001, NIST CSF, NIST SP 800-61 / 800-34, Ley 1581, Ley 1273 | [Informe PDF](RespuestaIncidentes/informe_respuesta_incidentes.pdf) · [Fuente MD](RespuestaIncidentes/informe_respuesta_incidentes.md) |
| [IntrusionWebResiliencia](IntrusionWebResiliencia/) | Intrusión CTF y pruebas de disponibilidad web | `BorazuwarahCTF` y pila contenerizada WordPress (`wp-cron.php`) | Nmap, ExifTool, Hydra, Gobuster, Nikto, ApacheBench, `wrk`, Docker Compose | [Informe PDF](IntrusionWebResiliencia/informe_intrusion_web_resiliencia.pdf) · [Fuente MD](IntrusionWebResiliencia/informe_intrusion_web_resiliencia.md) |
| [ProteccionDatosPersonales](ProteccionDatosPersonales/) | Privacidad de datos sensibles, SIEM y resiliencia digital | Fuga masiva en plataforma escolar `EduData Colombia S.A.S.` | RGPD, LOPDGDD, ISO/IEC 27701 / 27002, Ley 1581 de 2012, SIEM, DevSecOps | [Informe PDF](ProteccionDatosPersonales/informe_proteccion_datos_personales.pdf) · [Fuente MD](ProteccionDatosPersonales/informe_proteccion_datos_personales.md) |
| [SeguridadAplicaciones](SeguridadAplicaciones/) | Auditoría AppSec multi-repositorio y compuertas CI/CD | Plataforma IoT `SmartPot` (20 repositorios, Stack A y Stack B) | Snyk CLI (SCA, SAST, Container), Semgrep, CodeQL, GitHub Actions, Go, Java | [Informe PDF](SeguridadAplicaciones/informe_seguridad_aplicaciones.pdf) · [Fuente MD](SeguridadAplicaciones/informe_seguridad_aplicaciones.md) |
| [GobiernoPoliticasSeguridad](GobiernoPoliticasSeguridad/) | Gobierno de seguridad, riesgo financiero y auditoría forense | Suplantación ARP/IP en `Mapfre Seguros España` | ISO/IEC 27001:2022, Reglamento DORA, RGPD, COBIT, ITIL, Python (`HMAC`/hash) | [Informe PDF](GobiernoPoliticasSeguridad/informe_gobierno_politicas_seguridad.pdf) · [Sustentación PDF](GobiernoPoliticasSeguridad/presentacion_gobierno_politicas_seguridad.pdf) |
| [SeguridadAlmacenamientoNube](SeguridadAlmacenamientoNube/) | Exposición controlada y endurecimiento en la nube | Almacenamiento de objetos Amazon S3 en cuenta real de AWS | AWS CLI, IAM, S3 Block Public Access, políticas por IP/prefijo, SSE, versionado | [Informe PDF](SeguridadAlmacenamientoNube/informe_seguridad_almacenamiento_nube.pdf) · [Fuente MD](SeguridadAlmacenamientoNube/informe_seguridad_almacenamiento_nube.md) |
| [InteligenciaFuentesAbiertas](InteligenciaFuentesAbiertas/) | Reconocimiento OSINT pasivo y correlación de entidades | Evaluación de huella digital pública y superficie de marca | Maltego CE, Sherlock, Maigret, WhatsMyName, theHarvester, `crt.sh`, `dnstwist`, DMARC | [Informe PDF](InteligenciaFuentesAbiertas/informe_inteligencia_fuentes_abiertas.pdf) · [Fuente MD](InteligenciaFuentesAbiertas/informe_inteligencia_fuentes_abiertas.md) |

## Material de referencia y estudio

El directorio [MaterialCurso](MaterialCurso/) reúne el acervo documental y las síntesis técnicas del diplomado:

- **[Programa oficial](MaterialCurso/Programa/cronograma_diplomado_ciberseguridad.pdf)**: estructura curricular por módulos, unidades y ejes temáticos.
- **[Lecturas temáticas](MaterialCurso/Lecturas/)**: manuales, marcos de referencia (NIST CSF 2.0, ISO/IEC 27001, RGPD, Ley 1581) y guías técnicas clasificadas en diez áreas.
- **[Clases grabadas y apuntes técnicos](MaterialCurso/ClasesGrabadas/)**: diecinueve guías de estudio en [Apuntes](MaterialCurso/ClasesGrabadas/Apuntes/) destiladas del contenido técnico impartido, junto con las [Grabaciones](MaterialCurso/ClasesGrabadas/Grabaciones/) versionadas mediante Git LFS.

## Autor

**Sebastián López Osorno**  
Ingeniería Informática · Politécnico Colombiano Jaime Isaza Cadavid
