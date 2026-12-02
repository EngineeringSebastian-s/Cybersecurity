---
lang: es
---

```{=openxml}
<w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="1500" w:after="0" w:line="360" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:b/><w:sz w:val="36"/><w:szCs w:val="36"/></w:rPr><w:t xml:space="preserve">Operación Huella Digital</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="360" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:b/><w:sz w:val="30"/><w:szCs w:val="30"/></w:rPr><w:t xml:space="preserve">Evaluación OSINT pasiva de la huella digital pública de un creador de contenido</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="200" w:after="0" w:line="320" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="26"/><w:szCs w:val="26"/></w:rPr><w:t xml:space="preserve">Informe de la Práctica N.° 6: Maltego y otras herramientas OSINT</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="200" w:after="0" w:line="320" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Objetivo: Simón Pulgarín (@soysimon), faceta pública</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="1100" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:b/><w:sz w:val="26"/><w:szCs w:val="26"/></w:rPr><w:t xml:space="preserve">Sebastián López Osorno</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Politécnico Colombiano Jaime Isaza Cadavid</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Facultad de Ingenierías, Departamento de Informática</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Diplomado en Ciberseguridad Informática y Resiliencia Digital</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Docente: Edwin Andrés Ochoa Agudelo. Grupo 02. Semestre 2026-02</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="700" w:after="0" w:line="320" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">2 de diciembre de 2026</w:t></w:r></w:p>
```

# Ficha técnica de la evaluación

| Campo | Valor |
|------------------|----------------------------------------------------------------------------------|
| Tipo de evaluación | Reconocimiento OSINT pasivo de la huella digital pública |
| Caso de la guía | TECNORED S.A.S. (organización ficticia) solicita una evaluación previa a una campaña de concienciación |
| Objetivo | Simón Pulgarín, creador de contenido colombiano. Alias públicos: `@SimonPulgarin`, `@soysimon`, `@imsimon`, `@simonpulgarin` y `simonpulgarinc` |
| Activos de dominio | `soysimon.com` (sitio y correo de la marca) y `soysimon.co` (dominio de marca, atribución probable) |
| Autorización | Indicación del docente en la clase 19 (20/11/2026): la práctica puede hacerse sobre un influenciador o una figura pública, sin vulnerar su privacidad (apartado 2.2) |
| Alcance | Solo la faceta pública: canales, marca, cursos, dominios, infraestructura y colaboraciones comerciales |
| Periodo de recolección | Del 01/12/2026 a las 23:50 al 02/12/2026 a las 08:56, hora de Colombia (UTC-05:00) |
| Técnica | Pasiva: buscadores, perfilado de alias, fuentes de certificados e históricas, consultas DNS públicas y Maltego. Sin escaneo, sin inicio de sesión en cuentas del objetivo y sin contacto con él |
| Herramientas | Google, Bing, Brave Search, Sherlock 0.16.2, Maigret 0.6.7, Maltego CE 4.14.1, theHarvester 5.0.0, crt.sh, Wayback Machine, RDAP, WHOIS, `nslookup` y ExifTool 13.64 |
| Resultado | 13 hallazgos: 10 confirmados, 2 probables y 1 no confirmado. Cuatro tienen riesgo alto |
| Analista | Sebastián López Osorno |
| Clasificación | Uso académico restringido. La guía prohíbe publicar los resultados en GitHub, redes sociales u otros medios; el informe y sus evidencias se guardan solo en el equipo del analista |

*Tabla 1.* Ficha técnica de la evaluación.

Este informe aplica la minimización de datos que pide la guía. No contiene domicilios, teléfonos, documentos de identidad, datos de familiares ni de menores de edad, y las capturas tapan con un recuadro gris marcado "omitido" lo que no hace falta para demostrar un hallazgo. El correo personal que el objetivo publica aparece enmascarado como `p*****c@gmail.com`.

# 1. Resumen ejecutivo

La guía plantea una pregunta: qué podría conocer un adversario usando solo información pública, y cómo podría convertirse eso en un riesgo de ciberseguridad. Para responderla investigué de forma pasiva la huella digital de Simón Pulgarín, un creador de contenido colombiano con más de un millón de seguidores en YouTube, Instagram y TikTok, que además vende cursos en línea bajo la marca SoySimón. Elegí una figura pública porque el docente lo autorizó en clase, y limité el trabajo a lo que él mismo publica como creador y empresario.

En dos sesiones de trabajo, la noche del 1 de diciembre y la mañana del 2, con once consultas de buscador completadas (otras dos las bloquearon los sistemas anti-bots), tres herramientas de perfilado de alias (Sherlock, Maigret y WhatsMyName), fuentes de certificados e históricas, consultas DNS y un grafo en Maltego, reuní trece hallazgos. Diez quedaron confirmados con al menos dos fuentes independientes, dos quedaron como probables y uno se descartó como falso positivo. Ninguno requirió tocar un sistema: todo estaba indexado, publicado por el propio objetivo o registrado en fuentes abiertas como los registros de transparencia de certificados.

Cuatro hallazgos tienen riesgo alto:

- **El correo profesional `simon@soysimon.com` está publicado** en el sitio, en Facebook y en los extractos de los buscadores, y es el canal por el que llegan las propuestas comerciales. Es el punto de entrada de la campaña documentada contra creadores de YouTube, en la que ofertas de patrocinio falsas entregaban malware para robar la sesión y secuestrar el canal (Google Threat Analysis Group, 2021).

- **El dominio `soysimon.com` publica una política DMARC en modo `p=none`.** Los servidores de correo que reciben un mensaje que suplanta la dirección de la marca no reciben ninguna instrucción de rechazarlo. Lo comprobé con dos resolutores distintos.

- **El sitio publica también un correo personal de Gmail** junto al profesional, lo que señala a los atacantes una segunda cuenta, fuera de los controles del dominio, sobre la que dirigir phishing o intentos de recuperación de cuenta.

- **Al menos cuatro sitios y un anuncio de MercadoLibre revenden sus cursos** usando el nombre SoySimon. Es un abuso que ya está ocurriendo y que sirve tanto para la piratería como para estafar a compradores que creen pagarle a él.

Los riesgos medios vienen de la propia escala de la marca. Hay cinco variantes del alias repartidas entre siete plataformas, lo que facilita crear cuentas imitadoras creíbles. Los registros de certificados muestran 44 nombres de subdominio desde 2019, entre ellos `login`, `regalo` y `oferta`, que le indican a un atacante qué dominios parecidos resultarían creíbles. El dominio `soysimon.co` delega en servidores de nombres que no responden por la zona. Además, un buscador conserva el extracto de una página antigua con la edad y la ciudad de nacimiento del objetivo, datos útiles para responder preguntas de seguridad. El análisis de metadatos fue negativo: las imágenes públicas del sitio llegan recodificadas por la plataforma de alojamiento y no conservan EXIF, GPS ni autor.

Las medidas con más efecto son de bajo costo: pasar DMARC a `quarantine` y luego a `reject`, retirar el correo personal del sitio, proteger las cuentas de YouTube, Google e Instagram con llaves de seguridad, verificar por un canal independiente toda propuesta comercial que traiga adjuntos o enlaces de inicio de sesión, corregir la delegación de `soysimon.co`, pedir el retiro del extracto antiguo y denunciar la reventa ante las plataformas. El capítulo 11 las ordena por plazo.

# 2. Descripción del caso y alcance

## 2.1 El caso

La guía propone el caso de TECNORED S.A.S., una organización ficticia que pide al equipo de ciberseguridad una evaluación OSINT antes de una campaña de concienciación. El objetivo es saber qué información pública podría usar un adversario para perfilar a una persona vinculada a la organización y diseñar escenarios de ingeniería social. Adapté el caso a un perfil que tiene la misma exposición que interesa a TECNORED, pero amplificada: un creador de contenido que vive de su visibilidad, publica sus medios de contacto para atraer marcas, vende productos digitales y tiene un equipo y proveedores alrededor. Lo que se aprenda de su huella sirve para cualquier empleado que gestione redes, ventas o relaciones comerciales en nombre de una organización.

## 2.2 Objetivo y autorización

El objetivo es Simón Pulgarín, creador de contenido colombiano conocido por el alias `@soysimon`. Su canal de YouTube existe desde 2011, fue parte del proyecto BrosNación con Daniel Jaramillo y hoy vende cursos de Instagram, creación de contenido para marcas (UGC) y anuncios en su sitio `soysimon.com`.

La guía prefiere un perfil sintético, un voluntario con consentimiento o una identidad de laboratorio, y rechaza investigar a un ciudadano real elegido al azar. El docente aclaró en la clase 19, del 20 de noviembre de 2026, que la práctica podía hacerse sobre una empresa, un amigo, un influenciador o él mismo, siempre que no se vulnerara la privacidad de nadie; en la clase anterior había mostrado su propia investigación sobre una influenciadora. Verifiqué esa indicación en la transcripción de la clase (minuto 00:01:04 a 00:02:05) antes de empezar. Simón Pulgarín no es un ciudadano elegido al azar sino una figura pública que difunde por voluntad propia su nombre, sus alias, su marca y sus datos de contacto comercial, y el trabajo se limitó a esa faceta. No le pedí consentimiento y por eso fijé las restricciones del apartado 2.4, más estrictas que las de la guía en lo que toca a terceros.

## 2.3 Alcance

Dentro del alcance quedaron:

- la identidad digital del creador: nombre público, alias y cuentas en redes sociales;

- su información profesional: marca, cursos, plataformas de venta, agencia de representación y colaboraciones comerciales que él mismo anuncia;

- los dominios de la marca y su infraestructura visible desde fuentes públicas: registros DNS, certificados, registros de dominio y proveedores;

- la información histórica del sitio en la Wayback Machine y en los buscadores;

- los metadatos de las imágenes públicas del sitio;

- los falsos positivos y homónimos que aparecieran, para documentarlos y descartarlos.

Quedaron fuera, aunque algunos aparecieron en los resultados: domicilio, ubicación en tiempo real, rutinas, teléfonos, documentos de identidad, datos financieros, datos de salud, la vida familiar y cualquier dato de menores de edad. Tampoco hice consultas de brechas sobre sus correos, porque la guía las limita a cuentas propias o de laboratorio, ni usé Shodan, Censys o FOFA, que la guía reserva para activos de laboratorio.

## 2.4 Reglas de tratamiento de datos

Además de las reglas de la sección 5 de la guía, apliqué estas:

1. **Solo técnica pasiva.** No inicié sesión en ninguna cuenta del objetivo, no lo contacté, no envié formularios de sus sitios y no hice escaneo de puertos ni pruebas sobre sus servidores. theHarvester se ejecutó solo con fuentes pasivas y sin resolución de hosts virtuales.

2. **Nada de familia ni menores.** El objetivo publica contenido familiar. Ese contenido no se registra, no entra al grafo y queda tapado en las capturas. Los colaboradores comerciales que él anuncia sí se mencionan, solo en ese papel.

3. **Datos sensibles por categoría y no por valor.** Cuando un hallazgo depende de un dato personal, como la edad, la ciudad de nacimiento o la fecha de cumpleaños, el informe dice que el dato está expuesto y dónde, pero no lo reproduce.

4. **Correo personal enmascarado.** El sitio publica un Gmail personal. El informe lo nombra como `p*****c@gmail.com`.

5. **Homónimos sin identificar.** Las personas con el mismo nombre que aparecieron en LinkedIn, Instagram o documentos oficiales no se nombran ni se describen más allá de lo necesario para justificar el descarte. Un documento oficial que incluía un número de cédula se anotó sin ese número y se tachó en la captura antes de guardarla.

6. **Nada se publica.** El directorio del laboratorio está excluido del repositorio público; solo la guía se versiona.

## 2.5 Hipótesis iniciales

La fase 1 pide fijar hipótesis sin dar por hecho que dos perfiles pertenecen a la misma persona. Partí de estas seis y las contrasté durante la investigación:

| # | Hipótesis | Resultado |
|------|-------------------------------------------|---------------------------------------------------|
| HI-1 | La cuenta de Instagram `@soysimon` es del objetivo | Confirmada: la enlaza su canal oficial de YouTube y comparte biografía con Threads |
| HI-2 | El dominio `soysimon.com` es del objetivo | Confirmada: lo enlazan su Facebook y su YouTube, y su política de privacidad lo nombra como operador |
| HI-3 | Las cuentas `@soysimon` de TikTok, YouTube, Bluesky y Facebook son del objetivo | Rechazada: son de otras personas (hallazgo H-12) |
| HI-4 | Los perfiles de LinkedIn con su nombre son suyos | No confirmada: no hay enlace desde sus cuentas oficiales; se tratan como homónimos |
| HI-5 | La agencia Match Management lo representa | Confirmada: ficha de talento propia y resultado en el buscador |
| HI-6 | El dominio `soysimon.co` es de la misma marca | Probable: mismo registrador y página indexada de un curso de Reels, sin datos de titular |

*Tabla 2.* Hipótesis iniciales de la fase 1 y su resultado.

## 2.6 Correspondencia entre la guía y el informe

| Exigencia de la guía | Dónde se atiende |
|----------------------------------------------|------------------------------------------------------|
| Portada técnica y resumen ejecutivo | Portada, ficha técnica y capítulo 1 |
| Descripción del caso y alcance | Capítulo 2 |
| Metodología OSINT y fases 1 a 7 | Capítulo 3 (método) y capítulos 5 a 7 (ejecución) |
| Herramientas utilizadas y qué aportó cada una | Capítulo 4 |
| Al menos una consulta de Google Dorking documentada | Apartado 5.1: once consultas con `site:`, `intitle:`, `inurl:`, `filetype:` y exclusiones |
| Al menos una herramienta de perfilado | Apartado 5.2: Sherlock, Maigret y WhatsMyName |
| Al menos una correlación en Maltego, con transformaciones | Capítulo 6: grafo de 60 entidades y dos rondas de transformaciones |
| Reconocimiento de dominio cuando exista | Apartado 5.3: theHarvester, crt.sh, DNS, RDAP y WHOIS |
| Metadatos o justificación de por qué no aplica | Apartado 5.4 y hallazgo H-13 |
| Construcción de la huella digital por categorías | Capítulo 7 |
| Matriz de huella digital | Apartado 7.2 |
| Ficha de doce campos por hallazgo, con clasificación de confianza | Capítulo 8 |
| Mínimo tres hallazgos y dos fuentes para los críticos | Capítulo 8: trece hallazgos; los de riesgo alto tienen dos o más fuentes |
| Análisis de posibles delitos o abusos | Capítulo 9 |
| Evaluación del riesgo | Capítulo 10 |
| Recomendaciones de protección | Capítulo 11 |
| Conclusiones y preguntas de cierre | Capítulo 12 |
| Anexos y bitácora | Anexos A, B y C |

*Tabla 3.* Correspondencia entre lo que pide la guía y el contenido del informe.

# 3. Metodología OSINT

## 3.1 Fases

Seguí las siete fases de la guía en el orden en que se alimentan unas a otras. Los buscadores dieron los primeros alias y el dominio; los alias pasaron a Sherlock, Maigret y WhatsMyName; el dominio, a las fuentes de infraestructura; y todo lo que quedó confirmado o probable entró al grafo de Maltego. La figura 1 resume el recorrido.

![](Diagramas/metodologia_investigacion_osint.png){ width=6.30in }

*Figura 1.* Flujo de la investigación: qué entrega cada fase a la siguiente y dónde se descartan los falsos positivos.

1. **Definición del objetivo y planificación.** Registré el objetivo, el alcance, las exclusiones y las hipótesis del apartado 2.5, y abrí la bitácora del anexo A.

2. **Reconocimiento manual y Google Dorking.** Busqué por el nombre y por el alias en Bing, Brave Search y Google, con los operadores `site:`, `intitle:`, `inurl:`, `filetype:` y de exclusión. Visité las páginas que el propio objetivo enlaza: su sitio, el apartado "Acerca de" de YouTube, su perfil de TikTok y la ficha de la agencia.

3. **Perfilado de alias.** Ejecuté Sherlock, Maigret y WhatsMyName sobre `soysimon` y comparé cada coincidencia con lo que ya sabía del objetivo.

4. **Correlación con Maltego.** Construí el grafo con las entidades confirmadas, probables y descartadas, cada clase con su estilo de enlace, y apliqué transformaciones DNS y de sitio web sobre el dominio.

5. **Dominio e infraestructura.** Consulté registros DNS públicos con dos resolutores, theHarvester con trece fuentes pasivas, los certificados de crt.sh, RDAP y WHOIS.

6. **Documentos, metadatos e historia.** Pasé ExifTool sobre las imágenes públicas del sitio, actuales y de una captura de 2024 en la Wayback Machine, y revisé las 57 direcciones que el archivo conserva del dominio.

7. **Huella digital.** Ordené los hallazgos en las ocho categorías de la guía, construí la matriz y redacté una ficha por hallazgo.

## 3.2 Niveles de confianza

La guía pide distinguir el dato observado, la inferencia y el dato no confirmado, y clasificar cada hallazgo como confirmado, probable o no confirmado. Usé estos criterios:

| Nivel | Criterio | Cómo se usa en el informe |
|------------|-----------------------------------------------------|----------------------------------|
| Confirmado | El dato se observó directamente y lo respalda al menos otra fuente independiente: otra plataforma, otro buscador, otra herramienta u otro resolutor | Se trata como hecho. Los hallazgos de riesgo alto solo se aceptan en este nivel |
| Probable | El dato se observó en una fuente, y otros indicios son coherentes con él, pero falta una segunda confirmación independiente | Se presenta como inferencia, con la palabra "probable" y la razón |
| No confirmado | Coincide el nombre o el alias pero no hay ningún vínculo verificable con el objetivo | Se documenta como falso positivo u homónimo y no se usa para sacar conclusiones |

*Tabla 4.* Criterios de clasificación de la confianza.

Cuento como fuentes independientes las que no se copian entre sí. El apartado "Acerca de" de YouTube y el pie de página del sitio son dos fuentes, porque las mantiene el objetivo en sistemas distintos. Dos buscadores que indexan la misma página no lo son para el contenido de esa página, aunque sí lo son para demostrar que la página está indexada. Del mismo modo, dos resolutores DNS distintos confirman que un registro se publica de forma estable, no quién lo administra.

## 3.3 Trazabilidad

Cada consulta quedó registrada con fecha, hora, herramienta, consulta, resultado y fuente (anexo A). Las salidas de los buscadores se guardaron en dos formas: una captura de pantalla y un archivo JSON con los resultados extraídos del DOM de la página (título, dirección, extracto y hora en UTC). Las herramientas de línea de comandos guardaron su salida completa con la hora de inicio y de fin. El anexo B lista cada archivo y lo que contiene. Las capturas de terminal del informe se generaron a partir de esas salidas; cuando una figura muestra solo un extracto, las líneas omitidas aparecen marcadas con `[...]`.

## 3.4 Limitaciones del método

- **Bloqueos anti-bots.** Google respondió con su página de verificación en el primer intento y DuckDuckGo con un desafío; no los resolví de forma automática. Más tarde resolví a mano la verificación de Google y las consultas siguientes funcionaron. Bing devolvió resultados sin relación en las dos consultas que llevaban operadores, y Brave pidió verificación después de unas pocas consultas seguidas.

- **Contenido que exige sesión.** X y la dirección de correo del apartado "Acerca de" de YouTube piden iniciar sesión. No lo hice, así que esos datos quedan como no verificados.

- **Momento único.** Los datos de seguidores, registros DNS y resultados de los buscadores corresponden a la fecha de la recolección y pueden cambiar.

- **Sin verificación activa.** Hallazgos como la posible toma de un subdominio o de la zona de `soysimon.co` se dejan como riesgo por evaluar. Comprobarlos exigiría acciones que salen del reconocimiento pasivo.

# 4. Herramientas utilizadas

Las herramientas de línea de comandos se instalaron en el equipo del analista, cada una en un entorno de Python aislado: Sherlock y Maigret con Python 3.12, y theHarvester 5.0, que exige Python 3.14, en un entorno aparte. ExifTool se instaló con el gestor de paquetes de Windows. Maltego Graph (Desktop) 4.14.1 se descargó del sitio del fabricante, con la firma digital del instalador verificada antes de ejecutarlo, y se activó con una cuenta Community Edition creada por el estudiante. Los buscadores se consultaron desde un navegador Chrome automatizado con las herramientas de desarrollo.

| Herramienta | Fase | Qué aportó | Limitación observada |
|---------------|------|--------------------------------------------|----------------------------------|
| Bing | 2 | Primer mapa del objetivo: YouTube, Instagram, sitio, agencia, Fandom y dos homónimos | En las dos consultas con operadores devolvió resultados sin relación con el objetivo |
| Brave Search | 2 | Respetó `site:` y las exclusiones; mostró la reventa de cursos, una página antigua de `es.soysimon.com` y un PDF oficial de un homónimo | Pidió verificación después de unas pocas consultas seguidas |
| Google | 2 | Las consultas con `intitle:` e `inurl:` más útiles: correo en la biografía de Facebook, Threads, Hotmart, ManyChat, coautoría del curso UGC | Página de verificación al primer intento; con `site:` mezcló resultados de otros dominios |
| Sherlock 0.16.2 | 3 | 43 sitios con una cuenta llamada `soysimon` en 28 segundos; confirmó Threads | Solo dice si la cuenta existe; no distingue a quién pertenece |
| Maigret 0.6.7 | 3 | 43 cuentas, 26 con datos extendidos (nombre, fecha de creación, zona horaria) que permitieron descartar falsos positivos y hallar Calendly | Mezcla cuentas de muchas personas y sugiere identificadores ajenos al objetivo |
| Maltego CE 4.14.1 | 4 | Grafo de 60 entidades y 70 relaciones en dos rondas; transformaciones de DNS, SOA, WHOIS, buscador y SecurityTrails | Las transformaciones de la edición gratuita cubren sobre todo infraestructura y consumen créditos |
| WhatsMyName | 3 | Tercera fuente de alias: 691 sitios; 44 coincidencias para `soysimon` y 14 para `simonpulgarin` | Igual que Sherlock, solo dice si la cuenta existe; muchas son de homónimos |
| theHarvester 5.0.0 | 5 | 47 nombres de host y 7 direcciones IP desde 13 fuentes pasivas | No encontró correos ni personas; una de las fuentes falló con errores 504 |
| crt.sh | 5 | 463 certificados y 44 nombres desde 2019 | Muestra nombres que existieron, no los que funcionan hoy |
| dnstwist | 5 | 4.417 permutaciones de `soysimon.com`; ocho dominios parecidos registrados | No dice si el parecido es malicioso, solo si está registrado |
| dnspython | 5 | Consulta autoritativa directa a los servidores delegados: confirmó la delegación colgante de `soysimon.co` (REFUSED) | Solo consultas DNS; no prueba si el proveedor permite reclamar la zona |
| `nslookup` (1.1.1.1 y 8.8.8.8) | 5 | Registros A, NS, MX, SPF y DMARC; qué subdominios siguen activos; fallo de la zona `.co` | Solo ve lo que publica el DNS |
| RDAP y WHOIS | 5 | Registrador, fechas y bloqueos de ambos dominios | El titular está oculto por privacidad; `.co` no ofrece RDAP |
| Wayback Machine (CDX) | 6 | 57 direcciones del sitio entre 2018 y 2025 y una página de 2024 con imágenes para analizar | Captura parcial; muchas páginas sin copia |
| ExifTool 13.64 | 6 | Confirmó que las imágenes públicas no tienen EXIF, GPS ni autor | Solo analiza lo que el sitio sirve, ya recodificado |

*Tabla 5.* Herramientas utilizadas, aporte y limitaciones.

Hubo herramientas de la lista de la guía que no usé, y conviene decir por qué. Have I Been Pwned, Shodan, Censys y FOFA quedaron fuera por las reglas de la propia guía, porque el objetivo no es un activo de laboratorio. Hunter.io y EmailRep validan y puntúan correos con consultas que dejan rastro en servicios de terceros, y el correo profesional ya estaba confirmado por tres fuentes, así que no aportaban nada. Hubo además un caso que no elegí: la lista de sitios de Sherlock incluye por defecto un servicio de inteligencia sobre registros de malware que roba credenciales. La herramienta lo consultó junto con los demás y lo marcó como coincidencia. No abrí ese resultado ni lo interpreto, porque equivale a una consulta de brechas sobre una persona que no es de laboratorio. En una próxima ejecución conviene excluir ese sitio de la lista. WhatsMyName volvió a marcar ese mismo servicio de brechas y varias coincidencias en sitios para adultos; se excluyeron igual, sin abrirlas.

# 5. Evidencias del reconocimiento

Este capítulo presenta, fase por fase, lo que se consultó, lo que devolvió cada consulta y lo que aporta a la huella. Los hallazgos que resultan se numeran como H-01 a H-13 y se desarrollan en el capítulo 8.

## 5.1 Reconocimiento manual y Google Dorking (fase 2)

Hice once consultas que se completaron en tres buscadores; otras dos, en Google y DuckDuckGo, se quedaron en la verificación anti-bots. La tabla 6 las resume. La columna de valor separa las que aportaron datos del objetivo de las que solo trajeron ruido, que también se registran porque muestran los límites de cada motor.

| Consulta | Motor | Operadores y términos | Resultado | Valor |
|------------|--------|---------------------------|-------------------------------------------|-----------|
| D01 | Bing | `"Simón Pulgarín"` | 231 resultados. YouTube, Instagram `@soysimon`, sitio, agencia, wiki de Fandom; dos perfiles de homónimos | Útil |
| D02 | Bing | `"soysimon" -site:instagram.com -site:youtube.com` | 1 060 resultados. Los diez primeros son portales universitarios sin relación | Ruido |
| D03 | Bing | `site:soysimon.com` | 87 resultados. Diez páginas de un exchange de criptomonedas | Ruido |
| D04 | Brave | `site:soysimon.com` | Páginas del dominio, `curso.soysimon.com` y una página antigua de `es.soysimon.com` con datos personales | Útil (H-09) |
| D05 | Brave | `"soysimon" -site:instagram.com -site:youtube.com` | 17 resultados. Páginas antiguas de Facebook llamadas SoySimon, `curso.soysimon.com`, `soysimon.co/reels`, reventa en cuatro sitios y cuentas de otras personas | Útil (H-06, H-08) |
| D06 | Brave | `"Simón Pulgarín" filetype:pdf` | 1 resultado. Resolución oficial de un consejo profesional con un homónimo | Falso positivo (H-12) |
| G01 | Google | `"Simón Pulgarín" site:soysimon.com` | Cerca de 67 resultados, mezclados con otros dominios. Del dominio: página de un curso y la política de privacidad, que nombra al objetivo como operador del sitio | Útil (HI-2) |
| G02 | Google | `"soysimon" -site:instagram.com -site:youtube.com -site:tiktok.com` | Cerca de 4 220. Sitio con los dos correos, Facebook `simonpulgarinc`, Threads, Hotmart, ManyChat, MercadoLibre y reventa | Útil (H-02, H-04, H-06) |
| G03 | Google | `intitle:"Simón Pulgarín" -site:youtube.com -site:linkedin.com -site:instagram.com` | 10 resultados. TikTok, video de BrosNación, reseñas del curso UGC con su coautora | Útil (H-11) |
| G04 | Google | `inurl:soysimon -site:soysimon.com -site:instagram.com -site:hotmart.com` | Cerca de 73. Facebook con el correo en la biografía, `@imsimon` y descripciones antiguas de videos con los enlaces a todas sus redes | Útil (H-01, H-02) |
| G05 | Google | `curso soysimon descargar OR mega OR barato -site:soysimon.com -site:hotmart.com` | Cerca de 57. Paquetes genéricos de cursos sin mención directa del objetivo | Ruido |

*Tabla 6.* Consultas de búsqueda avanzada ejecutadas y su resultado.

La búsqueda por el nombre exacto en Bing (figura 2) dio el primer mapa: el canal de YouTube, la cuenta `@soysimon` de Instagram, el sitio y la ficha de la agencia. También mostró los primeros dos problemas de atribución: un perfil de LinkedIn y otro de Instagram con el mismo nombre que no enlazan a ninguna cuenta oficial.

![](Evidencias/bing_busqueda_nombre.png){ width=6.30in }

*Figura 2.* Consulta D01 en Bing. Se tapan los datos del perfil de LinkedIn y el alias de la cuenta de Instagram, que corresponden a posibles homónimos.

El operador `site:` funcionó en Brave (figura 3) y trajo, además de las páginas actuales, una dirección de `es.soysimon.com` cuyo extracto conserva una presentación antigua del objetivo con su edad y su ciudad de nacimiento. Ese subdominio ya no resuelve (apartado 5.3), pero el buscador sigue mostrando el texto. Es el hallazgo H-09; el dato se tapa en la captura.

![](Evidencias/brave_busqueda_dominio.png){ width=6.30in }

*Figura 3.* Consulta D04 en Brave. El extracto de `es.soysimon.com/ecommerce/` incluye datos personales, que se tapan.

La consulta por el alias con exclusiones (figura 4) quita las dos redes donde el alias es obvio y deja ver lo que hay alrededor: páginas antiguas de Facebook con el nombre SoySimon, la plataforma de cursos `curso.soysimon.com`, el dominio `soysimon.co` y, más abajo, cuatro sitios que venden sus cursos sin autorización (H-06). También aparecen cuentas de otras personas que usan alias parecidos, como un `@simon_gc` en X, que no tienen relación con el objetivo.

![](Evidencias/brave_alias_exclusiones.png){ width=6.30in }

*Figura 4.* Consulta D05 en Brave: el alias sin Instagram ni YouTube.

La misma idea en Google (figura 5) dio el resultado más denso. El primer resultado es el sitio, y su extracto muestra los dos correos de contacto, el profesional y el personal (H-02 y H-04). Debajo aparecen la página de Facebook `simonpulgarinc`, la comunidad de Hotmart, la cuenta de Threads, una página de ManyChat con su nombre y el anuncio de MercadoLibre que vende uno de sus cursos.

![](Evidencias/google_alias_exclusiones.png){ width=6.30in }

*Figura 5.* Consulta G02 en Google. El correo personal se tapa en el extracto.

Con `intitle:` (figura 6) se buscan páginas cuyo título lleva el nombre, excluidas las redes ya conocidas. Aparecieron su TikTok, un video de 2018 del canal BrosNación y varias reseñas del curso de UGC, que lo presentan como coautor junto a Dani Salazar, otra creadora de contenido (H-11). El primer resultado y su miniatura muestran a un menor de edad y se tapan.

![](Evidencias/google_operador_intitle.png){ width=6.30in }

*Figura 6.* Consulta G03 en Google, recortada al primer resultado. Se tapan la miniatura y el extracto, que se refieren a un menor.

Con `inurl:` (figura 7) se buscan direcciones que contienen el alias fuera de sus dominios. Los primeros resultados son la página de Facebook `simonpulgarinc`, indexada en varios idiomas, con `simon@soysimon.com` en la biografía, y la cuenta `@imsimon`. Más abajo están las descripciones de videos antiguos, que repiten los enlaces a todas sus redes y sirven para unir los alias (H-01).

![](Evidencias/google_operador_inurl.png){ width=6.30in }

*Figura 7.* Consulta G04 en Google. Se tapa una miniatura de contenido familiar.

La búsqueda de documentos con `filetype:pdf` (figura 8) devolvió un solo resultado: una resolución de 2025 de un consejo profesional colombiano que lista a una persona con el mismo nombre, un segundo apellido, un número de cédula y un título profesional. Nada lo vincula con el objetivo, así que se trata como homónimo (H-12). Tapé el número en la página antes de capturarla, no abrí el PDF y la captura tampoco muestra el segundo apellido.

![](Evidencias/brave_documentos_pdf.png){ width=6.30in }

*Figura 8.* Consulta D06 en Brave. Documento oficial de un homónimo; se ocultan el número de cédula y el segundo apellido.

**Qué se puede inferir y qué no.** Las consultas permiten inferir con seguridad qué cuentas son oficiales, porque se enlazan entre sí, y cuál es su modelo de negocio: contenido de entretenimiento, cursos vendidos en Hotmart y campañas con marcas gestionadas por una agencia. También muestran que hay terceros explotando su marca. No permiten confirmar a quién pertenecen los perfiles de LinkedIn con su nombre, si el documento oficial se refiere a él, quién administra hoy `soysimon.co` ni si la cuenta de X sigue activa, porque ninguna fuente independiente lo respalda.

### Páginas enlazadas por el objetivo

Además de los buscadores, visité las páginas que el propio objetivo enlaza, para tomar los datos de la fuente y no del extracto. El sitio `soysimon.com` (figura 9) presenta al objetivo, lista once cursos con enlaces a Hotmart, anuncia un curso de YouTube en preparación con Daniel Jaramillo y un programa de anuncios con un socio, señala la cuenta `@imsimon` y cierra con un bloque de "Información comercial y de contacto" con los dos correos.

![](Evidencias/web_sitio_principal.png){ width=6.30in }

*Figura 9.* Sitio `soysimon.com`: presentación y catálogo de cursos.

El apartado "Acerca de" de su canal de YouTube (figura 10) es la fuente más fuerte para atribuir cuentas, porque lo edita el titular del canal. Enlaza a `instagram.com/soysimon`, `twitter.com/simonpulgarin` y `facebook.com/simonpulgarinc`, e indica país, fecha de creación (23 de septiembre de 2011), 1,18 millones de suscriptores, 183 videos y 89,4 millones de vistas. El correo de contacto existe, pero YouTube solo lo muestra a usuarios con sesión iniciada.

![](Evidencias/web_canal_youtube.png){ width=6.30in }

*Figura 10.* Apartado "Acerca de" del canal `@SimonPulgarin`. Se tapan miniaturas de videos con contenido familiar.

La agencia Match Management publica una ficha de talento del objetivo (figura 11) con su descripción, territorio y el nombre del agente que gestiona sus campañas, que se tapa. Los íconos de redes que hay bajo su nombre no llevan a sus cuentas: apuntan a las de otra creadora de la misma agencia, un error de plantilla que confunde a quien quiera contactarlo por ese medio (H-05).

![](Evidencias/web_agencia_representacion.png){ width=6.30in }

*Figura 11.* Ficha de talento en la página de la agencia. Se tapa el nombre del agente.

## 5.2 Perfilado de alias (fase 3)

Ejecuté Sherlock y Maigret sobre `soysimon`, el alias más usado. Sherlock (figura 12) recorrió su lista de sitios en 28 segundos y encontró 43 con una cuenta de ese nombre. La herramienta comprueba que la dirección del perfil existe, no a quién pertenece, así que el resultado es una lista de candidatos y no de hallazgos.

![](Evidencias/terminal_sherlock_alias.png){ width=4.68in }

*Figura 12.* Salida de Sherlock para el alias `soysimon`.

Maigret (figura 13) consultó los 511 sitios más visitados de su base y encontró 43 cuentas, pero además extrajo datos de 26 de ellas. Esos datos sirvieron para descartar. La cuenta `@soysimon` de YouTube se creó en 2006, tiene 4 suscriptores y 8 videos, mientras el canal del objetivo es de 2011. La de Bluesky pertenece a una persona que vive en otro país. La de Facebook tiene otro nombre completo. En cambio, Maigret encontró una cuenta de Calendly con el usuario `soysimon` a nombre de Dani Salazar y con zona horaria de Bogotá, coherente con la coautoría del curso que mostró la consulta G03 (H-11). Entre las coincidencias había también sitios de contenido para adultos y de citas que no se abrieron ni se atribuyen.

![](Evidencias/terminal_maigret_perfiles.png){ width=6.14in }

*Figura 13.* Extracto de Maigret: tres coincidencias analizadas y el resumen. El nombre y la biografía de la persona de Bluesky se omiten.

Comparé cada coincidencia con lo conocido del objetivo: enlaces desde sus cuentas oficiales, nombre visible, fecha de creación, número de seguidores y tema. Para TikTok abrí el perfil (figura 14): `@soysimon` es la cuenta de otra persona con 8 seguidores y sin videos públicos, mientras su cuenta real es `@simonpulgarin`, con un millón de seguidores. La tabla 7 reúne el resultado.

![](Evidencias/web_falso_positivo_tiktok.png){ width=6.30in }

*Figura 14.* Perfil `@soysimon` en TikTok: otra persona. Se tapan el nombre visible y la foto de perfil.

| Plataforma | Alias | Dirección | Evidencia | Confianza |
|--------------|-----------------|---------------------|-----------------------------------|-------------|
| YouTube | `@SimonPulgarin` | `youtube.com/@SimonPulgarin` | Canal de 2011, 1,18 M de suscriptores; enlaza a las demás redes | Confirmado |
| Instagram | `soysimon` | `instagram.com/soysimon` | Enlazada desde YouTube y descripciones de videos; 1 M de seguidores | Confirmado |
| Threads | `@soysimon` | `threads.net/@soysimon` | Sherlock; Google muestra la misma biografía que Instagram (204,6 K seguidores) | Confirmado |
| Instagram | `imsimon` | `instagram.com/imsimon` | Señalada en el sitio y en descripciones antiguas de videos; 986 K seguidores | Confirmado |
| Facebook | `simonpulgarinc` | `facebook.com/simonpulgarinc` | Enlazada desde YouTube; biografía con el sitio y el correo; 214 K seguidores | Confirmado |
| TikTok | `@simonpulgarin` | `tiktok.com/@simonpulgarin` | Perfil visitado (1 M de seguidores); Google lo atribuye al objetivo | Confirmado |
| X | `@simonpulgarin` | `twitter.com/simonpulgarin` | Enlazada desde YouTube; X exige sesión para ver el perfil | Probable |
| Hotmart | SoySimon | `hotmart.com` (productos) | Once cursos enlazados desde el sitio | Confirmado |
| ManyChat | `meet-soysimon` | `manychat.com/meet-soysimon` | Una sola fuente (Google) | Probable |
| Calendly | `soysimon` | `calendly.com/soysimon` | Maigret: a nombre de su coautora, zona Bogotá | Probable |
| TikTok | `@soysimon` | `tiktok.com/@soysimon` | Otra persona, 8 seguidores | Descartado |
| YouTube | `@soysimon` | `youtube.com/@soysimon` | Canal de 2006, 4 suscriptores | Descartado |
| Bluesky | `soysimon` | `bsky.app/profile/soysimon.bsky.social` | Otra persona, en otro país | Descartado |
| Facebook | `soysimon` | `facebook.com/soysimon` | Otro nombre completo y otra actividad | Descartado |
| Otros 35 sitios | `soysimon` | Varios | Sin vínculo verificable | No confirmado |

*Tabla 7.* Coincidencias del perfilado de alias y su clasificación.

Para cerrar el perfilado verifiqué en X la única cuenta que había quedado sin comprobar. La abrí sin iniciar sesión (figura 15): `@simonpulgarin` muestra el banner de la marca "SIMÓN PULGARÍN", se unió en septiembre de 2011, la misma fecha del canal de YouTube, y tiene 58.895 seguidores. Es además el handle que enlaza su propia página "Acerca de", así que la cuenta de X pasa de probable a confirmada (H-01). El perfil mostraba una publicación con un menor, que se excluye de la evidencia.

![](Evidencias/web_perfil_oficial_x.png){ width=6.30in }

*Figura 15.* Perfil público de `@simonpulgarin` en X, recortado al encabezado para excluir una publicación con un menor.

Como tercera fuente de alias ejecuté WhatsMyName, que comprueba 691 sitios (figura 16). Encontró 44 coincidencias para `soysimon` y 14 para `simonpulgarin`. El contraste confirma lo que ya mostraban Sherlock y Maigret: `soysimon` es una frase común y la mayoría de esas cuentas son de otras personas, mientras `simonpulgarin` apunta mejor al objetivo. La herramienta reencontró las cuentas ya confirmadas y marcó pistas sin corroborar; las coincidencias en sitios para adultos y en un servicio de registros de brechas se excluyeron sin abrirlas.

![](Evidencias/terminal_whatsmyname_alias.png){ width=6.30in }

*Figura 16.* WhatsMyName sobre `soysimon` y `simonpulgarin`: 691 sitios, con las categorías sensibles excluidas.

El perfilado muestra el punto débil de una identidad repartida: el alias de marca, `soysimon`, solo es del objetivo en Instagram y Threads. En TikTok, YouTube, Bluesky y Facebook ese nombre lo tienen otras personas, y él usa variantes distintas en cada red. Para un seguidor no hay forma sencilla de saber cuál cuenta es la oficial, y eso es lo que aprovechan las cuentas imitadoras (H-01).

## 5.3 Dominio e infraestructura (fase 5)

El dominio `soysimon.com` es el centro de la huella: lo enlazan sus redes, aloja el sitio y la plataforma de cursos y es el dominio del correo profesional. Lo consulté con `nslookup` contra dos resolutores públicos (figura 17).

![](Evidencias/terminal_resolucion_dns.png){ width=4.95in }

*Figura 17.* Registros públicos de `soysimon.com` consultados en 1.1.1.1 y comprobados en 8.8.8.8, y consulta de la zona `soysimon.co`.

La salida describe la infraestructura sin tocar un solo servidor del objetivo. Los servidores de nombres son de GoDaddy (`ns43` y `ns44.domaincontrol.com`), y el correo también, con dos intercambiadores de `secureserver.net`. El dominio raíz apunta a la dirección `75.2.60.5` y `www` es un alias de `soysimon.netlify.app`, es decir, el sitio está en Netlify. Los subdominios `cursos` y `ads` son alias de `cdn.webflow.com`. El registro SPF termina en `-all`, que es correcto: solo los servidores de GoDaddy pueden enviar correo del dominio. El registro DMARC, en cambio, publica `p=none`: pide informes de autenticación a un servicio externo pero no le indica a ningún receptor que rechace o ponga en cuarentena los mensajes que fallen (H-03). Los dos resolutores devolvieron los mismos registros.

La segunda parte de la figura corresponde a `soysimon.co`. El registro del dominio delega en dos servidores de nombres de SiteGround. Esos servidores existen y resuelven, pero cuando se les pregunta por la zona los dos resolutores responden `Server failed`, el error SERVFAIL del DNS. El dominio sigue registrado hasta 2027 y delega en un proveedor que ya no lo sirve (H-08).

theHarvester (figura 18) consultó trece fuentes pasivas, entre ellas registros de certificados, archivos web y bases de DNS histórico, y reunió 47 nombres de host y 7 direcciones IP. No encontró correos ni personas, un resultado que también informa: el correo del objetivo está en su sitio y en sus redes, no en las fuentes técnicas.

![](Evidencias/terminal_theharvester_dominio.png){ width=6.30in }

*Figura 18.* theHarvester con fuentes pasivas sobre `soysimon.com`.

Los registros de transparencia de certificados de crt.sh suman 463 certificados emitidos desde el 21 de agosto de 2019 y 44 nombres distintos. Para saber cuáles siguen en uso resolví cada nombre (figura 19): solo cinco responden hoy (el dominio raíz, `www`, `cursos`, `ads` y `links`). Los otros 39 son la historia de la marca: `curso`, `masterclass`, `reels`, `retos`, `taller`, `regalo`, `oferta`, `login`, `ingreso` y `pixel`, entre otros (H-07).

![](Evidencias/terminal_subdominios_certificados.png){ width=5.59in }

*Figura 19.* Resolución actual de los 44 nombres que aparecen en los certificados.

El resumen de registro (figura 20) completa el cuadro. `soysimon.com` está registrado en GoDaddy desde el 21 de agosto de 2019, vence el 21 de agosto de 2027 y tiene activos los cuatro bloqueos de cliente, que impiden transferirlo, modificarlo o borrarlo sin pasar por el registrador. `soysimon.co` está en el mismo registrador desde el 8 de junio de 2020. En ambos casos los datos del titular están ocultos por el servicio de privacidad, así que el registro no sirve para atribuir el dominio. Los certificados vienen sobre todo de Let's Encrypt, lo que es coherente con plataformas como Netlify y Webflow, que los emiten de forma automática.

![](Evidencias/terminal_registro_rdap_whois.png){ width=6.30in }

*Figura 20.* Resumen de RDAP, WHOIS, crt.sh y Wayback Machine calculado sobre las salidas guardadas.

Dos comprobaciones adicionales cierran la infraestructura. La primera es la delegación de `soysimon.co`. El dominio está registrado, pero el padre `.co` lo delega en `ns1` y `ns2.giowm1101.siteground.biz`, y cuando se consulta a esos servidores directamente por la zona responden `REFUSED`, sin autoridad (figura 21). Es la condición de una delegación colgante: la zona no existe en el proveedor al que apunta la delegación. Confirmarlo son solo consultas DNS; tomar realmente el dominio exigiría crear la zona en ese proveedor, lo que no se hizo. La segunda es una revisión de dominios parecidos con dnstwist: de 4.417 permutaciones de `soysimon.com`, ocho están registradas y resuelven (`saysimon.com`, `sosimon.com`, `soysimo.com`, `soysimone.com`, `soysion.com` y otras), además del propio `soysimon.co`. Cualquiera serviría para una página que imite la marca (H-07).

![](Evidencias/terminal_delegacion_dominio_secundario.png){ width=6.30in }

*Figura 21.* Validación de la delegación de `soysimon.co` (respuesta REFUSED de los servidores delegados) y dominios parecidos registrados.

## 5.4 Documentos, metadatos e información histórica (fase 6)

La guía pide analizar metadatos solo de archivos públicos. El sitio actual no publica documentos descargables, así que analicé lo que sí publica: la foto principal, la imagen del curso UGC y la imagen para redes sociales, y tres imágenes de una página de 2024 recuperada de la Wayback Machine. ExifTool (figura 22) no encontró en ninguna de las seis campos de GPS, cámara, programa de edición, autor, fecha de captura, XMP ni IPTC. Solo hay datos de formato y perfiles de color.

![](Evidencias/terminal_analisis_exiftool.png){ width=6.30in }

*Figura 22.* ExifTool sobre seis imágenes públicas: la consulta de campos sensibles no devuelve nada.

El resultado tiene una explicación técnica. Las imágenes del sitio actual se publican en WebP y en JPEG sin bloques EXIF ni XMP, lo que indica que se exportaron o recodificaron antes de publicarlas, y las de 2024 venían del servicio de imágenes de Google (`lh3.googleusercontent.com`), que entrega el archivo recodificado. En los dos casos lo que llega al público ya no conserva los metadatos de la cámara. Por eso este punto se resuelve con una justificación (H-13): con las imágenes que publica hoy, el riesgo de exponer ubicación o equipo por metadatos es bajo. El riesgo sí existiría con archivos que se publicaran sin pasar por esas plataformas, como un PDF de un curso o una foto adjunta en un correo.

La Wayback Machine conserva 57 direcciones del dominio entre 2018 y 2025. Las de 2018 muestran una página de cuenta de alojamiento suspendida, anterior a la fecha de registro actual, lo que sugiere que el dominio tuvo un registro anterior. En 2021 aparece un sitio de WordPress y entre 2022 y 2024 varias páginas de captación con clases gratuitas (`/clase/`, `/clase-tiktok/`, `/clase-exclusiva/`, `/metodo-instagram/`), algunas con píxeles de seguimiento de TikTok y Meta. Esa historia no expone datos personales, pero documenta con precisión el modelo de captación de la marca: una clase gratuita a cambio de los datos de contacto. Es el mismo formulario que un atacante copiaría para un sitio falso. Los buscadores también conservan el extracto de `es.soysimon.com`, comentado en el apartado 5.1, que es la única pieza histórica con datos personales.

# 6. Grafo de Maltego (fase 4)

## 6.1 Construcción del grafo

La edición gratuita de Maltego trae transformaciones sobre todo para infraestructura (DNS, sitios web, direcciones IP) y muy pocas para personas y redes sociales. Por eso el grafo se construyó en dos capas. La primera recoge lo que las fases 2, 3 y 5 ya habían establecido: la persona, sus alias, sus perfiles, el dominio, los correos, las organizaciones con las que trabaja y los falsos positivos. La generé como archivo de Maltego (`.mtgx`) a partir de una tabla de entidades y relaciones, con las entidades estándar de Maltego (Person, Alias, Affiliation, Domain, DNS Name, Email Address, Company, Organization, Website, URL, Phrase y Document). La segunda capa son las transformaciones que se ejecutaron dentro de Maltego sobre el dominio.

Cada relación lleva una etiqueta que dice de dónde sale, por ejemplo "enlaza en Acerca de" o "publicado en el sitio", y un estilo según su nivel de confianza:

| Estilo del enlace | Nivel | Cantidad |
|------------------------------------------------|-------------------------------|------------|
| Línea continua verde, gruesa | Confirmado | 36 |
| Línea discontinua naranja | Probable (inferencia) | 9 |
| Línea punteada roja, fina | Falso positivo o descarte | 4 |
| Línea continua verde azulada (estilo de Maltego) | Resultado de una transformación | 21 |

*Tabla 8.* Convención de estilos de enlace del grafo.

El grafo inicial tenía 42 entidades y 49 relaciones (figura 23). Lo abrí en Maltego Graph (Desktop) 4.14.1 con la cuenta Community Edition del estudiante.

![](Evidencias/maltego_grafo_inicial.png){ width=6.30in }

*Figura 23.* Grafo inicial abierto en Maltego CE, antes de las transformaciones.

## 6.2 Transformaciones aplicadas

Sobre la entidad `soysimon.com` se ejecutaron cuatro transformaciones del grupo Utilities el 2 de diciembre entre las 08:45 y las 08:46. El panel de salida de Maltego (figura 24) registra cada ejecución con su duración y el número de entidades devueltas; el plan gratuito no descontó créditos.

| Transformación | Duración | Entidades devueltas | Resultado en el grafo |
|--------------------------|------------|-----------------|---------------------------------------------|
| To DNS Name - MX (mail server) | 1,47 s | 2 | `smtp.secureserver.net`, que ya existía, y `mailstore1.secureserver.net`, nueva |
| To IP Addresses [within Properties] | 0,87 s | 0 | Sin resultado: la entidad no traía direcciones en sus propiedades |
| To DNS Name - NS (name server) | 0,78 s | 2 | `ns43.domaincontrol.com`, que ya existía, y `ns44.domaincontrol.com`, nueva |
| To Website [Quick lookup] | 0,80 s | 1 | El sitio web `www.soysimon.com` |

*Tabla 9.* Transformaciones ejecutadas en Maltego y su resultado.

![](Evidencias/maltego_ejecucion_transformaciones.png){ width=6.30in }

*Figura 24.* Maltego después de la transformación MX: el panel "Transform Output" registra la ejecución y las dos entidades devueltas.

Cuando una transformación devuelve una entidad que ya está en el grafo, Maltego no la duplica: le añade un enlace nuevo. Eso pasó con el servidor de correo principal y con el primer servidor de nombres, que yo había agregado a partir de `nslookup`. Que la transformación los confirmara es una segunda fuente para esos registros. Tras esta primera ronda el grafo tenía 45 entidades y 54 relaciones.

## 6.3 Segunda ronda de transformaciones y pivote al ecosistema

Más tarde, entre las 09:21 y las 09:24, ejecuté una segunda ronda para completar la infraestructura del dominio y pivotar hacia el ecosistema comercial. La tabla 10 resume el resultado, en el que tanto dos hallazgos como tres resultados en cero merecen comentario.

| Transformación | Entidad de partida | Devueltas | Resultado |
|------------------------|-----------------|-------------|----------------------------------------------|
| To DNS Name - SOA | `soysimon.com` | 2 | El registro de autoridad del dominio: `ns43.domaincontrol.com` y `dns@jomax.net`, ambos de GoDaddy |
| To Email address [From whois info] | `soysimon.com` | 2 | `abuse@godaddy.com` y `dns@jomax.net`: solo contactos del registrador, sin correo personal del titular |
| To Emails @domain [Search Engine] | `soysimon.com` | 1 | `simon@soysimon.com`, que ya se conocía (H-02) |
| To GPS [within Properties] | `soysimon.com` | 0 | Sin coordenadas |
| To Person [PGP] | `soysimon.com` | 0 | Sin clave PGP pública |
| To Phone Numbers [Search Engine] | `soysimon.com` | 0 | Sin teléfono en los buscadores |
| Website, NS, MX y DNS [SecurityTrails] | `danisalazar.com` | 8 | El dominio de la coautora del curso y su infraestructura |

*Tabla 10.* Segunda ronda de transformaciones y su resultado.

Los tres resultados en cero son en sí un hallazgo: el dominio no expone coordenadas GPS, ni una clave PGP, ni un teléfono indexado. El WHOIS lo complementa: el registro está protegido con cuatro bloqueos de cliente y los datos del titular bajo privacidad, aunque la zona no está firmada con DNSSEC. El único correo asociado al dominio sigue siendo el profesional publicado.

El pivote sobre `danisalazar.com`, el dominio de la coautora del curso UGC, se incluye solo como nodo comercial del ecosistema: su infraestructura corre en Cloudflare (`edna` y `jaxson.ns.cloudflare.com`) y Google Workspace (`smtp.google.com`), con los subdominios `www`, `mail` y `botcake-mcp`. La identidad de registro de ese tercero, que su propio sitio publica, se excluye por minimización y queda en el anexo C. El pivote confirma la relación comercial que ya mostraban la biografía de TikTok y la consulta G03; no añade datos personales del objetivo.

Con las dos rondas el grafo quedó en 60 entidades y 70 relaciones (figura 25).

![](Evidencias/maltego_grafo_correlacionado.png){ width=6.30in }

*Figura 25.* Grafo final en disposición jerárquica, exportado desde Maltego: 60 entidades y 70 relaciones. El Gmail aparece enmascarado y el dato de identidad del homónimo, omitido.

## 6.4 Las tres relaciones más relevantes

**1. El canal de YouTube valida todas las demás cuentas, y todas convergen en el dominio.** La relación más útil del grafo va de la persona a `@SimonPulgarin` y de ahí, por los enlaces del apartado "Acerca de", a `@soysimon` en Instagram y a `simonpulgarinc` en Facebook. Desde Facebook, la biografía lleva a `soysimon.com` y a `simon@soysimon.com`, y el sitio a su vez señala `@imsimon`. Todo el tramo es verde: cada salto lo hizo el propio titular. Para un defensor, esto quiere decir que la identidad oficial se puede verificar. Para un atacante, que basta un solo punto de partida para reconstruir toda la presencia de la marca y saber qué imitar.

**2. El correo publicado vive en un dominio que no exige autenticación.** Del dominio salen los dos intercambiadores de correo (confirmados por `nslookup` y por la transformación MX), los servidores de nombres y la frase que registra la política DMARC `p=none`. Del mismo dominio sale el correo `simon@soysimon.com`, que el objetivo publica en tres lugares. Juntas, estas relaciones describen la base de los escenarios E1 y E2 del capítulo 9: un buzón conocido que recibe propuestas de desconocidos y un dominio cuyo nombre puede usarse en mensajes falsos sin que los receptores los rechacen.

**3. Su marca la usan terceros.** La frase "Reventa no autorizada de cursos SoySimon" se une a cuatro sitios web y la sostienen dos buscadores distintos. Esta relación no la creó el objetivo sino otros, y prueba que su nombre ya tiene valor comercial para quien quiere aprovecharlo.

## 6.5 Relaciones confirmadas e inferidas

Las relaciones naranjas son inferencias que el grafo muestra sin darlas por hechas: la cuenta de Calendly y el dominio de su coautora, que se apoyan en una sola fuente directa; la representación por Match Management y el caso de cliente de ManyChat, que en el momento de armar el grafo se apoyaban en una sola fuente; el dominio `soysimon.co`, sin datos de titular; y el correo personal, cuya relación con el dominio es "publicado en el sitio". Las rojas son los descartes: las cuentas `@soysimon` de TikTok, YouTube y Facebook, que pertenecen a otras personas, y la resolución oficial del homónimo. Mantenerlas en el grafo, con su estilo, deja constancia de que se revisaron y de por qué no cuentan.

# 7. Huella digital (fase 7)

## 7.1 Organización por categorías

La fase 7 pide ordenar los hallazgos en ocho categorías. La tabla 11 lo hace y señala qué hallazgo desarrolla cada parte.

| Categoría | Qué se encontró | Hallazgos |
|-----------------|-------------------------------------------------------------------|----------------|
| Identidad digital | Nombre público, cinco variantes de alias y un nombre de marca (SoySimón) que no coincide con el alias en todas las redes | H-01 |
| Plataformas | YouTube, Instagram (dos cuentas), Threads, Facebook, TikTok, X, Hotmart, ManyChat y Calendly | H-01, H-11 |
| Información profesional | Creador de contenido y formador; once cursos en Hotmart; agencia de representación con agente asignado; correo comercial publicado; colaboraciones con otros creadores | H-02, H-05, H-06 |
| Documentos y metadatos | Sin documentos propios publicados; imágenes sin metadatos; un documento oficial de un homónimo | H-12, H-13 |
| Infraestructura | Dominio en GoDaddy con correo de GoDaddy, sitio en Netlify, cursos en Webflow, DMARC sin aplicar, 44 nombres de subdominio en certificados, dominio `.co` con delegación rota | H-03, H-07, H-08, H-10 |
| Información histórica | 57 direcciones archivadas desde 2018; páginas de captación con clases gratuitas; extracto antiguo con edad y ciudad de nacimiento | H-09, H-10 |
| Relaciones digitales | BrosNación y Daniel Jaramillo, coautora del curso UGC, socio del programa de anuncios, agencia, plataformas de venta | H-05, H-11 |
| Posibles falsos positivos | Cuentas `@soysimon` de otras personas, homónimos en LinkedIn e Instagram, documento oficial de un homónimo, más de 35 coincidencias de alias sin vínculo | H-12 |

*Tabla 11.* Huella digital organizada por las categorías de la guía.

Lo que más pesa en esta huella es su coherencia: los datos se unen con facilidad. El objetivo enlaza sus cuentas entre sí, publica sus correos y anuncia con quién trabaja, porque su negocio depende de que lo encuentren. Esa misma coherencia es la que permite a un adversario armar en minutos un perfil preciso y elegir el pretexto más creíble.

## 7.2 Matriz de huella digital

La matriz sigue el formato de la sección 10 de la guía. La confianza usa los criterios de la tabla 4 y el nivel de riesgo es el que se calcula en el capítulo 10.

| # | Hallazgo | Fuente y herramienta | Evidencia | Confianza | Riesgo | Posible abuso | Mitigación |
|-----|-----------------|----------------|-----------------|-------------|---------|---------------|---------------|
| 1 | H-01. Cinco variantes de alias en siete redes, enlazadas entre sí | YouTube, sitio, Google; Sherlock, Maigret | Fig. 10, 7, 12; tabla 7 | Confirmado | Medio | Cuentas imitadoras con un alias libre en otra red | Página de cuentas oficiales; reservar variantes; verificación |
| 2 | H-02. Correo profesional `simon@soysimon.com` publicado | Sitio, Facebook, Google | Fig. 5, 7; `w01_soysimon_com.json` | Confirmado | Alto | Propuestas de marca falsas con malware o robo de sesión | Verificar por otro canal; llaves de seguridad; equipo aislado |
| 3 | H-03. DMARC en `p=none` | `nslookup` en dos resolutores; Maltego MX | Fig. 17, 24 | Confirmado | Alto | Correos falsos con su dominio a alumnos, marcas o su equipo | Pasar a `quarantine` y después a `reject` |
| 4 | H-04. Correo personal de Gmail publicado en el sitio | Sitio, Google | Fig. 5; `w01_soysimon_com.json` | Confirmado | Alto | Phishing y recuperación de cuenta sobre un buzón personal | Retirarlo; MFA resistente al phishing |
| 5 | H-05. Agencia de representación pública con error en los enlaces de redes | Página de la agencia, Bing | Fig. 11, 2 | Confirmado | Medio | Suplantar a la agencia o a una marca; desviar contactos | Corregir la ficha; protocolo de verificación de propuestas |
| 6 | H-06. Reventa no autorizada de sus cursos | Brave, Google, Maltego | Fig. 4, 5 | Confirmado | Alto | Estafa a compradores; piratería; malware en descargas | Denuncias de retiro; aviso de canales oficiales |
| 7 | H-07. 44 nombres de subdominio en certificados; 5 activos, 2 en Webflow | crt.sh, theHarvester, `nslookup` | Fig. 18, 19 | Confirmado | Medio | Dominios parecidos creíbles (`login`, `regalo`); vigilar registros colgantes | Inventario y limpieza; vigilancia de dominios parecidos |
| 8 | H-08. `soysimon.co` delega en servidores que no responden por la zona | WHOIS, `nslookup` en dos resolutores, Brave | Fig. 17, 20, 4 | Probable | Medio | Si un tercero logra servir la zona, página falsa en un dominio de la marca | Corregir la delegación o retirar el dominio |
| 9 | H-09. Extracto indexado con edad y ciudad de nacimiento | Brave; crt.sh y DNS para el subdominio | Fig. 3, 19 | Confirmado | Medio | Responder preguntas de seguridad; dar credibilidad a un pretexto | Pedir retiro del extracto en los buscadores |
| 10 | H-10. Proveedores identificables: GoDaddy, Netlify, Webflow, Hotmart, ManyChat | DNS, sitio, Wayback, Google | Fig. 17, 9; `wayback_soysimon.json` | Confirmado | Bajo | Phishing que imita avisos de esos proveedores | MFA en cada proveedor; desconfiar de avisos urgentes |
| 11 | H-11. Cuenta de Calendly `soysimon` a nombre de su coautora | Maigret, Google, TikTok | Fig. 13, 6 | Probable | Bajo | Agendar reuniones con un pretexto creíble | Revisar qué muestra la página de agenda |
| 12 | H-12. Falsos positivos y homónimos | Sherlock, Maigret, TikTok, Bing, Brave | Fig. 14, 8; tabla 7 | No confirmado | Bajo | Atribuir a la persona algo de otro | Corroborar con dos fuentes antes de atribuir |
| 13 | H-13. Imágenes públicas sin metadatos | ExifTool, Wayback | Fig. 22 | Confirmado | Bajo | Ninguno con las imágenes actuales | Mantener la exportación sin metadatos |

*Tabla 12.* Matriz de huella digital.

# 8. Fichas de hallazgos

Cada hallazgo tiene la ficha de doce campos de la sección 9 de la guía. Las horas son de Colombia (UTC-05:00); las de los buscadores salen del archivo JSON de cada consulta. Los hallazgos de riesgo alto (H-02, H-03, H-04 y H-06) tienen dos o más fuentes independientes, como pide la guía para los hallazgos críticos.

## 8.1 H-01. Identidad repartida en cinco alias

| Campo | Contenido |
|----------------|------------------------------------------------------------------------------------|
| ID del hallazgo | H-01 |
| Dato encontrado | El objetivo usa cinco variantes de alias: `@SimonPulgarin` (YouTube), `soysimon` (Instagram y Threads), `imsimon` (Instagram), `@simonpulgarin` (TikTok y X) y `simonpulgarinc` (Facebook). El alias de marca, `soysimon`, lo tienen otras personas en TikTok, YouTube, Bluesky y Facebook. La cuenta `@simonpulgarin` de X quedó verificada por el banner de marca y la fecha de creación de 2011 (apartado 5.2) |
| Fuente y URL | `youtube.com/@SimonPulgarin` (Acerca de); `soysimon.com`; `facebook.com/simonpulgarinc`; `tiktok.com/@simonpulgarin`; resultados de Google |
| Herramienta | Navegador (incluida la verificación en X), Google (G04), Sherlock, Maigret y WhatsMyName |
| Consulta o procedimiento | Lectura de los enlaces del apartado "Acerca de"; `inurl:soysimon -site:soysimon.com -site:instagram.com -site:hotmart.com`; `sherlock soysimon`; `maigret soysimon` |
| Fecha y hora | 01/12/2026 23:54 (Sherlock) a 02/12/2026 00:09 (G04) |
| Evidencia | Figuras 10, 7, 12, 13 y 14; tabla 7 |
| Nivel de confianza | Confirmado (dato observado) |
| Corroboración | Los enlaces del canal de YouTube, el pie del sitio, la biografía de Facebook y las descripciones antiguas de los videos coinciden |
| Riesgo asociado | Medio. Un seguidor no tiene una referencia única para saber qué cuenta es oficial, y el alias de marca está libre o en manos de terceros en cuatro redes |
| Posible abuso | Crear una cuenta con el alias que falta en otra red, o con una variante cercana, para anunciar sorteos o descuentos falsos y pedir pagos o datos |
| Medida de protección | Publicar en el sitio una lista de cuentas oficiales; reservar las variantes del alias en las redes principales; pedir la verificación donde no la tenga; denunciar las cuentas imitadoras |

*Tabla 13.* Ficha del hallazgo H-01.

## 8.2 H-02. Correo profesional publicado

| Campo | Contenido |
|----------------|------------------------------------------------------------------------------------|
| ID del hallazgo | H-02 |
| Dato encontrado | `simon@soysimon.com` aparece como correo de contacto comercial en el sitio, en la biografía de Facebook y en los extractos de Google. Es el buzón que recibe consultas de clientes y propuestas de marcas |
| Fuente y URL | `soysimon.com` (bloque "Información comercial y de contacto"); `facebook.com/simonpulgarinc`; resultados de Google |
| Herramienta | Navegador con extracción del DOM; Google (G02 y G04) |
| Consulta o procedimiento | Extracción de los enlaces `mailto:` del sitio; `"soysimon" -site:instagram.com -site:youtube.com -site:tiktok.com`; `inurl:soysimon ...` |
| Fecha y hora | 01/12/2026 23:55 (sitio); 02/12/2026 00:09 (G02 y G04) |
| Evidencia | Figuras 5 y 7; archivo `w01_soysimon_com.json` |
| Nivel de confianza | Confirmado (dato observado) |
| Corroboración | Dos fuentes que el objetivo mantiene en plataformas distintas, el sitio y la biografía de Facebook, más el índice de Google, que muestra esa biografía en varios idiomas |
| Riesgo asociado | Alto. Publicar el correo es necesario para su negocio, pero lo convierte en el blanco natural de phishing dirigido, porque recibe a diario mensajes de desconocidos con enlaces y adjuntos |
| Posible abuso | Propuesta de patrocinio falsa con un "contrato" o una "presentación de campaña" que instala malware para robar las cookies de sesión y tomar el canal, como en la campaña documentada contra creadores de YouTube (Google Threat Analysis Group, 2021) |
| Medida de protección | Verificar toda propuesta por un canal distinto del correo; no abrir ejecutables ni archivos comprimidos con contraseña; revisar las propuestas en un equipo sin sesiones abiertas de sus cuentas; llaves de seguridad en Google, YouTube e Instagram |

*Tabla 14.* Ficha del hallazgo H-02.

## 8.3 H-03. Política DMARC sin aplicar

| Campo | Contenido |
|----------------|------------------------------------------------------------------------------------|
| ID del hallazgo | H-03 |
| Dato encontrado | `_dmarc.soysimon.com` publica `v=DMARC1; p=none; pct=100` con informes agregados hacia un servicio externo. El SPF del dominio es estricto (`include:secureserver.net -all`), pero sin una política DMARC de cuarentena o rechazo los receptores no tienen instrucción de bloquear los mensajes que suplantan el remitente visible |
| Fuente y URL | DNS público de `soysimon.com` |
| Herramienta | `nslookup` contra 1.1.1.1 y 8.8.8.8; transformación MX de Maltego |
| Consulta o procedimiento | `nslookup -type=TXT _dmarc.soysimon.com 1.1.1.1` y lo mismo contra `8.8.8.8`; `nslookup -type=MX`; To DNS Name - MX en Maltego |
| Fecha y hora | 01/12/2026 23:58 (1.1.1.1); 02/12/2026 08:45 (Maltego) y 08:56 (8.8.8.8) |
| Evidencia | Figuras 17 y 24; archivos `dns_soysimon.txt` y `dns_soysimon_8888.txt` |
| Nivel de confianza | Confirmado (dato observado) |
| Corroboración | Dos resolutores independientes devuelven el mismo registro; la transformación de Maltego confirma los intercambiadores de correo |
| Riesgo asociado | Alto. El dominio de la marca puede aparecer como remitente de correos falsos y no hay ninguna instrucción para que los servidores receptores los frenen. Muchos filtros los marcarán por otras señales, pero la protección que el dueño del dominio sí controla no está activa |
| Posible abuso | Correos "de Simón" a alumnos para que renueven el acceso a un curso en un enlace falso, a marcas para cambiar los datos de pago de una campaña o a su equipo para pedir credenciales |
| Medida de protección | Revisar los informes que ya recibe, confirmar que todo el correo legítimo pasa SPF y DKIM y subir la política a `p=quarantine` y luego a `p=reject`, como prevé la especificación de DMARC (Kucherawy y Zwicky, 2015) |

*Tabla 15.* Ficha del hallazgo H-03.

## 8.4 H-04. Correo personal publicado

| Campo | Contenido |
|------------------|----------------------------------------------------------------------------------|
| ID del hallazgo | H-04 |
| Dato encontrado | El bloque de contacto del sitio publica, además del correo profesional, una dirección personal de Gmail (`p*****c@gmail.com`) |
| Fuente y URL | `soysimon.com`; extracto del sitio en Google |
| Herramienta | Navegador con extracción del DOM; Google (G02) |
| Consulta o procedimiento | Extracción de enlaces `mailto:` del sitio; `"soysimon" -site:instagram.com -site:youtube.com -site:tiktok.com` |
| Fecha y hora | 01/12/2026 23:55 (sitio); 02/12/2026 00:09 (G02) |
| Evidencia | Figura 5 (dirección tapada); archivo `w01_soysimon_com.json` |
| Nivel de confianza | Confirmado que está publicado. Que la cuenta sea del objetivo es probable: la publica su sitio, pero no se verificó de otra forma |
| Corroboración | El sitio y el índice de Google, que la muestra en el extracto |
| Riesgo asociado | Alto. Una cuenta personal de Google suele estar ligada a la recuperación de otras cuentas y queda fuera de los controles que se apliquen al dominio de la marca |
| Posible abuso | Phishing dirigido a la cuenta personal; intentos de recuperación de cuenta combinados con los datos del hallazgo H-09; usarla como pretexto ("le escribo a su correo personal porque el profesional no responde") |
| Medida de protección | Retirar el correo personal del sitio y dejar solo el del dominio o un formulario; proteger la cuenta con llaves de seguridad y revisar los métodos de recuperación |

*Tabla 16.* Ficha del hallazgo H-04.

## 8.5 H-05. Canal comercial público a través de una agencia

| Campo | Contenido |
|------------------|----------------------------------------------------------------------------------|
| ID del hallazgo | H-05 |
| Dato encontrado | La agencia Match Management publica una ficha de talento del objetivo con su descripción, territorio y el nombre del agente que lo representa. Los íconos de redes de esa ficha apuntan a las cuentas de otra creadora |
| Fuente y URL | `matchmgmt.co/talento-simon-pulgarin/`; resultado de Bing |
| Herramienta | Navegador con extracción del DOM; Bing (D01) |
| Consulta o procedimiento | `"Simón Pulgarín"` en Bing; visita a la ficha y extracción de sus enlaces |
| Fecha y hora | 01/12/2026 23:54 (Bing) y 23:56 (ficha) |
| Evidencia | Figuras 11 y 2; archivo `w02_match_management.json` |
| Nivel de confianza | Confirmado que la agencia publica la ficha. Que la representación esté vigente es una inferencia razonable |
| Corroboración | La ficha de la agencia y el índice de Bing, que la asocia al nombre del objetivo |
| Riesgo asociado | Medio. Revela por qué canal llegan las propuestas comerciales y a nombre de quién, que es justo lo que necesita un pretexto de suplantación |
| Posible abuso | Escribir al objetivo haciéndose pasar por el agente o por una marca que "viene de la agencia"; o escribir a marcas haciéndose pasar por la agencia para cobrar una campaña |
| Medida de protección | Pedir a la agencia que corrija los enlaces; acordar con ella un procedimiento de verificación de propuestas y pagos (confirmación por un segundo canal y cuentas bancarias conocidas) |

*Tabla 17.* Ficha del hallazgo H-05.

## 8.6 H-06. Reventa no autorizada de sus cursos

| Campo | Contenido |
|-----------------|-----------------------------------------------------------------------------------|
| ID del hallazgo | H-06 |
| Dato encontrado | Cuatro sitios (`miscursosbaratos.com`, `cursossengrupo.com`, `cursosoferta.com` y `directoriodecursos.co`) y un anuncio de MercadoLibre México ofrecen cursos de SoySimon a bajo precio fuera de Hotmart |
| Fuente y URL | Resultados de Brave y de Google con las direcciones de esos sitios |
| Herramienta | Brave (D05), Google (G02) y Maltego (relación en el grafo) |
| Consulta o procedimiento | `"soysimon" -site:instagram.com -site:youtube.com` en Brave; `"soysimon" -site:instagram.com -site:youtube.com -site:tiktok.com` en Google |
| Fecha y hora | 02/12/2026 00:00 (Brave) y 00:09 (Google) |
| Evidencia | Figuras 4 y 5; figura 25 |
| Nivel de confianza | Confirmado que existen las ofertas. No se visitaron los sitios de reventa ni se verificó qué entregan |
| Corroboración | Dos buscadores independientes muestran ofertas en sitios distintos |
| Riesgo asociado | Alto. Es un abuso que ya ocurre: pérdida de ingresos, compradores estafados que culpan a la marca y archivos descargados de fuentes no confiables |
| Posible abuso | Venta de copias piratas o de enlaces que no entregan nada; "packs" con malware; uso del nombre para posicionar sitios de dudosa reputación |
| Medida de protección | Solicitudes de retiro por infracción de derechos de autor ante los sitios, sus proveedores y MercadoLibre; usar las herramientas de protección de contenido de Hotmart; publicar en el sitio que la única venta oficial es la suya |

*Tabla 18.* Ficha del hallazgo H-06.

## 8.7 H-07. Superficie de subdominios

| Campo | Contenido |
|----------------|------------------------------------------------------------------------------------|
| ID del hallazgo | H-07 |
| Dato encontrado | Los certificados registran 44 nombres bajo `soysimon.com` desde 2019. Hoy resuelven cinco; `cursos` y `ads` son alias de Webflow. Entre los inactivos hay nombres como `login`, `ingreso`, `regalo`, `oferta`, `masterclass` y `pixel`. El dominio no usa DNSSEC (sin firmar) |
| Fuente y URL | `crt.sh/?q=%.soysimon.com`; fuentes pasivas de theHarvester; DNS público |
| Herramienta | crt.sh (API JSON), theHarvester 5.0 y `nslookup` |
| Consulta o procedimiento | Consulta JSON de crt.sh; `theHarvester -d soysimon.com -b crtsh,certspotter,...`; resolución de cada nombre contra 1.1.1.1 |
| Fecha y hora | 01/12/2026 23:58 a 23:59 |
| Evidencia | Figuras 18, 19 y 20; archivos `crtsh_soysimon.json` y `subdominios_dns.txt` |
| Nivel de confianza | Confirmado (dato observado). La posibilidad de tomar un subdominio no se probó |
| Corroboración | crt.sh y theHarvester, que consulta otras fuentes además de crt.sh, coinciden en los nombres; el DNS confirma cuáles están activos |
| Riesgo asociado | Medio. Los nombres muestran el vocabulario de la marca, y con él qué dominios parecidos resultarían creíbles. Un alias hacia una plataforma externa que deje de usarse sin borrar el registro DNS puede permitir que otro cliente de esa plataforma publique contenido en el subdominio |
| Posible abuso | Registrar `soysimon-login.com` o `regalo-soysimon.com` para una campaña de phishing; vigilar los alias de Webflow por si quedan colgados. dnstwist halló ocho dominios parecidos ya registrados (`saysimon.com`, `sosimon.com`, `soysimo.com`, `soysimone.com`, `soysion.com`, entre otros) que podrían alojar una copia de la marca |
| Medida de protección | Inventariar los subdominios y borrar los registros que ya no se usen; vigilar nuevos certificados y dominios parecidos con alertas de transparencia de certificados |

*Tabla 19.* Ficha del hallazgo H-07.

## 8.8 H-08. Delegación rota de `soysimon.co`

| Campo | Contenido |
|----------------|------------------------------------------------------------------------------------|
| ID del hallazgo | H-08 |
| Dato encontrado | `soysimon.co`, registrado en GoDaddy desde 2020 y vigente hasta 2027, delega en dos servidores de nombres de SiteGround que resuelven (75.2.77.104 y 99.83.229.113) pero, consultados directamente por la zona, responden `REFUSED` y sin autoridad; los resolutores públicos devuelven SERVFAIL. Brave aún indexa `soysimon.co/reels/` con un formulario de registro para una clase gratuita |
| Fuente y URL | WHOIS de `whois.registry.co`; DNS público; resultado de Brave |
| Herramienta | WHOIS por el puerto 43, `nslookup` y consulta autoritativa directa con dnspython a los servidores delegados, Brave (D05) |
| Consulta o procedimiento | Consulta WHOIS de `soysimon.co`; `nslookup -type=NS soysimon.co` en los dos resolutores; resolución del nombre del servidor de SiteGround |
| Fecha y hora | 02/12/2026 00:02 (WHOIS), 00:00 (Brave) y 08:56 (resolutores) |
| Evidencia | Figuras 17, 20 y 4; archivos `whois_soysimon_co.txt`, `dns_soysimon_8888.txt` y `zona_soysimon_co.txt` |
| Nivel de confianza | Probable. El fallo de delegación está confirmado; que el dominio sea de la marca es una inferencia (mismo registrador, página de un curso de Reels), porque el titular está oculto |
| Corroboración | Dos resolutores devuelven SERVFAIL, los dos servidores delegados responden REFUSED a la consulta directa y el WHOIS muestra la delegación |
| Riesgo asociado | Medio. Mientras la delegación siga rota el dominio no funciona. Si el proveedor permitiera a otro cliente crear esa zona, el tercero controlaría un dominio con el nombre de la marca y una dirección ya indexada |
| Posible abuso | Publicar en `soysimon.co/reels/` una página falsa de registro que recoja datos de seguidores interesados en el curso |
| Medida de protección | Apuntar el dominio a los servidores de nombres que se usan hoy o dejar de renovarlo de forma ordenada; no dejar delegaciones a proveedores que ya no se usan |

*Tabla 20.* Ficha del hallazgo H-08.

## 8.9 H-09. Datos personales en un extracto histórico

| Campo | Contenido |
|-----------------|-----------------------------------------------------------------------------------|
| ID del hallazgo | H-09 |
| Dato encontrado | Brave muestra un extracto de `es.soysimon.com/ecommerce/` en el que el objetivo se presenta con su edad de entonces y su ciudad de nacimiento. El subdominio ya no resuelve, pero el texto sigue indexado. El informe no reproduce los valores |
| Fuente y URL | Resultado de Brave para `site:soysimon.com`; crt.sh (nombre `es.soysimon.com`) |
| Herramienta | Brave (D04), crt.sh y `nslookup` |
| Consulta o procedimiento | `site:soysimon.com` en Brave; resolución de `es.soysimon.com` |
| Fecha y hora | 01/12/2026 23:59 (resolución); 02/12/2026 00:00 (Brave) |
| Evidencia | Figura 3 (dato tapado) y figura 19 |
| Nivel de confianza | Confirmado que el extracto está indexado y que el subdominio existió y hoy no resuelve |
| Corroboración | El índice de Brave, el registro de certificados y la consulta DNS |
| Riesgo asociado | Medio. La ciudad de nacimiento y la edad son respuestas típicas de preguntas de seguridad y datos que dan credibilidad a una llamada o un correo de soporte falso |
| Posible abuso | Usarlos en un intento de recuperación de cuenta o en un pretexto ante un banco, un operador o un proveedor |
| Medida de protección | Pedir al buscador el retiro del contenido desactualizado; no usar preguntas de seguridad con respuestas verdaderas en ninguna cuenta |

*Tabla 21.* Ficha del hallazgo H-09.

## 8.10 H-10. Proveedores tecnológicos identificables

| Campo | Contenido |
|-----------------|-----------------------------------------------------------------------------------|
| ID del hallazgo | H-10 |
| Dato encontrado | El dominio y el correo están en GoDaddy, el sitio en Netlify, la plataforma de cursos en Webflow, la venta en Hotmart y la automatización de mensajes en ManyChat; entre 2022 y 2024 usó páginas de captación con píxeles de TikTok y Meta |
| Fuente y URL | DNS de `soysimon.com`; enlaces del sitio; Wayback Machine; resultado de Google (ManyChat) |
| Herramienta | `nslookup`, navegador, Wayback CDX, Google (G02) |
| Consulta o procedimiento | Registros NS, MX y CNAME; extracción de enlaces externos del sitio; listado CDX de `soysimon.com/*` |
| Fecha y hora | 01/12/2026 23:55 a 23:59; 02/12/2026 00:09 |
| Evidencia | Figuras 17 y 9; archivo `wayback_soysimon.json` |
| Nivel de confianza | Confirmado para GoDaddy, Netlify, Webflow y Hotmart; probable para ManyChat |
| Corroboración | DNS y sitio para la infraestructura; sitio y Google para la venta |
| Riesgo asociado | Bajo. Conocer los proveedores no compromete nada, pero permite que un correo falso imite al proveedor correcto |
| Posible abuso | "Tu dominio vence hoy" a nombre de GoDaddy, "tu pago de Hotmart está retenido" o "tu bot de ManyChat fue suspendido", con un enlace a una página de inicio de sesión falsa |
| Medida de protección | MFA en cada proveedor; entrar siempre escribiendo la dirección del proveedor y no desde enlaces de correo |

*Tabla 22.* Ficha del hallazgo H-10.

## 8.11 H-11. Agenda pública de una colaboradora con el alias de la marca

| Campo | Contenido |
|------------------|----------------------------------------------------------------------------------|
| ID del hallazgo | H-11 |
| Dato encontrado | La cuenta `calendly.com/soysimon` está a nombre de Dani Salazar, con zona horaria de Bogotá. Ella es coautora de su curso de UGC, y la biografía del TikTok del objetivo enlaza a una clase gratuita en su dominio |
| Fuente y URL | `calendly.com/soysimon`; resultados de Google sobre el curso; `tiktok.com/@simonpulgarin` |
| Herramienta | Maigret, Google (G03), navegador |
| Consulta o procedimiento | `maigret soysimon`; `intitle:"Simón Pulgarín" ...`; lectura del enlace de la biografía de TikTok |
| Fecha y hora | 01/12/2026 23:55 (Maigret) y 23:57 (TikTok); 02/12/2026 00:09 (G03) |
| Evidencia | Figuras 13 y 6; archivo `w05_tiktok_simonpulgarin.json` |
| Nivel de confianza | Probable. Maigret es la única fuente de la cuenta de Calendly; la colaboración la respaldan otras dos |
| Corroboración | Google y TikTok respaldan la relación comercial; la cuenta de agenda solo la ve Maigret |
| Riesgo asociado | Bajo. Una agenda pública con el alias de la marca facilita pedir una reunión con un pretexto comercial creíble |
| Posible abuso | Reservar una "reunión de marca" para enviar después el enlace o el adjunto malicioso del hallazgo H-02 |
| Medida de protección | Revisar qué tipos de reunión y qué datos muestra la página de agenda; aplicar el mismo protocolo de verificación a las reuniones agendadas por desconocidos |

*Tabla 23.* Ficha del hallazgo H-11.

## 8.12 H-12. Falsos positivos y homónimos

| Campo | Contenido |
|----------------|------------------------------------------------------------------------------------|
| ID del hallazgo | H-12 |
| Dato encontrado | Las cuentas `@soysimon` de TikTok, YouTube, Bluesky y Facebook son de otras personas; hay perfiles de LinkedIn e Instagram de personas con el mismo nombre; una resolución oficial de un consejo profesional lista a un homónimo; más de 35 coincidencias de alias no tienen ningún vínculo con el objetivo |
| Fuente y URL | Perfiles de cada plataforma; resultados de Bing y Brave |
| Herramienta | Sherlock, Maigret, navegador, Bing (D01) y Brave (D06) |
| Consulta o procedimiento | Comparación de cada coincidencia con nombre visible, fecha de creación, seguidores, tema y enlaces desde las cuentas oficiales |
| Fecha y hora | 01/12/2026 23:54 a 02/12/2026 00:01 |
| Evidencia | Figuras 14, 13, 2 y 8; tabla 7 |
| Nivel de confianza | No confirmado (descartados como pertenecientes al objetivo) |
| Corroboración | En cada caso hay un dato que contradice la atribución: otro nombre, otra fecha, otro país o ningún enlace desde las cuentas oficiales |
| Riesgo asociado | Bajo para el objetivo. El riesgo es del analista: atribuirle algo de otro sería un error grave y, con el documento oficial, expondría a una persona ajena |
| Posible abuso | Un adversario descuidado podría usar los datos del homónimo contra el objetivo, o al revés, y perjudicar a un tercero |
| Medida de protección | Exigir dos fuentes antes de atribuir; no registrar datos de homónimos; tapar los identificadores en la evidencia |

*Tabla 24.* Ficha del hallazgo H-12.

## 8.13 H-13. Imágenes públicas sin metadatos

| Campo | Contenido |
|---------------------|-------------------------------------------------------------------------------|
| ID del hallazgo | H-13 |
| Dato encontrado | Seis imágenes públicas, tres del sitio actual y tres de una página de 2024 archivada, no tienen campos de GPS, cámara, programa, autor, fecha de captura, XMP ni IPTC |
| Fuente y URL | Imágenes de `soysimon.com`; captura del 13/11/2024 de `soysimon.com/metodo-instagram/` en la Wayback Machine |
| Herramienta | ExifTool 13.64 y Wayback Machine |
| Consulta o procedimiento | `exiftool -a -G1 -s` y `exiftool -gps:all -XMP:all -EXIF:Make -EXIF:Model -EXIF:Software -EXIF:Artist -EXIF:DateTimeOriginal -IPTC:all` |
| Fecha y hora | 02/12/2026 00:11 |
| Evidencia | Figura 22; archivo `exiftool_imagenes.txt` |
| Nivel de confianza | Confirmado (resultado negativo) |
| Corroboración | Seis archivos de dos épocas y dos plataformas distintas dan el mismo resultado |
| Riesgo asociado | Bajo con lo que se publica hoy |
| Posible abuso | Ninguno con estas imágenes. Sí lo habría con archivos originales: una foto con GPS revela dónde se tomó |
| Medida de protección | Mantener la exportación sin metadatos y revisar con ExifTool cualquier documento o imagen original antes de publicarlo |

*Tabla 25.* Ficha del hallazgo H-13.

# 9. Análisis de posibles delitos o abusos

La guía pide explicar qué escenarios podría facilitar la información recopilada, sin ejecutarlos, y responder cinco preguntas por escenario: qué dato lo facilita, por qué resulta útil, qué requisito adicional necesitaría el atacante, qué evidencia demuestra el riesgo y qué control reduciría la exposición. Los seis escenarios siguientes se construyen solo con lo que muestran los hallazgos. Ninguno se probó.

## 9.1 E1. Propuesta de marca falsa para tomar el canal

El atacante escribe a `simon@soysimon.com` como si fuera una marca, o como si viniera de la agencia, con una propuesta de campaña. El adjunto es un "brief" o un "contrato" que en realidad instala un programa que roba las cookies de sesión del navegador. Con ellas entra a YouTube sin necesitar contraseña ni segundo factor, cambia el nombre del canal y lo usa para transmitir estafas de criptomonedas ante más de un millón de suscriptores. Es el patrón de la campaña que el Grupo de Análisis de Amenazas de Google documentó en 2021 contra creadores de YouTube.

- **Dato que lo facilita:** el correo comercial publicado (H-02), la agencia y el nombre del agente (H-05) y la agenda pública (H-11).

- **Por qué es útil:** el objetivo espera correos de marcas desconocidas, y esos correos traen enlaces y adjuntos. Saber cómo se llama la agencia y quién la representa vuelve creíble el pretexto.

- **Requisito adicional:** el malware, un dominio o una cuenta de correo con apariencia de marca y que el objetivo abra el adjunto en un equipo con sesión iniciada.

- **Evidencia del riesgo:** figuras 5, 7 y 11.

- **Control:** confirmar cada propuesta por un canal independiente, abrir los documentos en un equipo o perfil sin sesiones, llaves de seguridad y revisión periódica de las sesiones activas de YouTube y Google.

## 9.2 E2. Correo falso con el dominio de la marca

Como la política DMARC no pide rechazar nada, el atacante envía correos con `soysimon.com` en el remitente visible. A los alumnos les dice que su acceso a un curso vence y que deben pagar la renovación en un enlace. A una marca le dice que cambió la cuenta bancaria para el pago de una campaña. Al equipo le pide las credenciales de la plataforma de cursos.

- **Dato que lo facilita:** DMARC en `p=none` (H-03), el correo y su formato conocidos (H-02) y los proveedores identificados (H-10).

- **Por qué es útil:** un correo que dice venir del dominio real es más convincente que uno de un dominio parecido.

- **Requisito adicional:** una lista de destinatarios (compradores, marcas) y superar los filtros de spam del receptor, que tienen sus propias señales además de DMARC.

- **Evidencia del riesgo:** figura 17, con el mismo resultado en dos resolutores.

- **Control:** DMARC en `quarantine` y luego `reject`, avisar a los alumnos de que los pagos solo se hacen en Hotmart y confirmar por teléfono cualquier cambio de datos de pago.

## 9.3 E3. Venta fraudulenta de sus cursos

No hay que imaginar este escenario porque ya ocurre. Sitios de terceros y un anuncio de MercadoLibre venden cursos de SoySimon a bajo precio. El comprador puede recibir una copia pirata, nada o un archivo con malware, y en cualquiera de los casos asocia el problema a la marca.

- **Dato que lo facilita:** el catálogo público de cursos y la reputación del nombre (H-06, H-10).

- **Por qué es útil:** el nombre de la marca atrae búsquedas, y el precio bajo convence a quien no puede pagar el original.

- **Requisito adicional:** una copia del curso o solo la promesa de entregarla.

- **Evidencia del riesgo:** figuras 4 y 5.

- **Control:** solicitudes de retiro ante los sitios, sus proveedores y MercadoLibre, protección de contenido en Hotmart y un aviso visible de cuál es el único canal de venta.

## 9.4 E4. Cuenta imitadora con un sorteo falso

El atacante abre una cuenta `@soysimon_oficial` o similar en una red donde el objetivo no usa ese alias, copia sus fotos y anuncia un sorteo o un descuento en un curso. A los ganadores les pide un pago de envío o sus datos bancarios.

- **Dato que lo facilita:** la dispersión de alias y el alias de marca ocupado por terceros en cuatro redes (H-01, H-12).

- **Por qué es útil:** los seguidores ya ven variantes distintas del nombre en cada red, así que una más no llama la atención.

- **Requisito adicional:** contenido copiado y algo de alcance inicial, que suele comprarse o conseguirse etiquetando a seguidores reales.

- **Evidencia del riesgo:** tabla 7 y figura 14.

- **Control:** una página de cuentas oficiales, reservar variantes, pedir verificación y denunciar las cuentas imitadoras.

## 9.5 E5. Recuperación de cuenta con datos personales

El atacante apunta al correo personal publicado. Intenta recuperar la cuenta o convencer a un soporte de que es el titular usando la edad y la ciudad de nacimiento que conserva el extracto antiguo, más los datos públicos de su perfil.

- **Dato que lo facilita:** el Gmail publicado (H-04) y los datos del extracto histórico (H-09).

- **Por qué es útil:** son respuestas típicas de verificación de identidad y dan credibilidad al pretexto.

- **Requisito adicional:** que el proveedor o el soporte acepte preguntas de conocimiento como prueba. Con un segundo factor fuerte el escenario casi no prospera.

- **Evidencia del riesgo:** figuras 5 y 3.

- **Control:** retirar el correo personal del sitio, pedir el retiro del extracto, usar llaves de seguridad y no responder preguntas de seguridad con datos verdaderos.

## 9.6 E6. Página falsa en un dominio de la marca

Si un tercero lograra servir la zona de `soysimon.co`, o publicar contenido en un subdominio cuyo registro DNS apunte a una plataforma abandonada, tendría una página de captura de datos en un dominio con el nombre de la marca y, en el primer caso, en una dirección que los buscadores ya indexan como página de registro a una clase gratuita.

- **Dato que lo facilita:** la delegación rota de `soysimon.co` (H-08) y los alias de subdominio hacia plataformas externas (H-07).

- **Por qué es útil:** un dominio de la marca evita la desconfianza que despierta un dominio parecido.

- **Requisito adicional:** que el proveedor permita a otro cliente reclamar la zona o el subdominio. No se comprobó, porque hacerlo exigiría crear cuentas en esos proveedores y deja de ser reconocimiento pasivo.

- **Evidencia del riesgo:** figuras 17, 19 y 4.

- **Control:** corregir la delegación, borrar registros DNS que no se usen y vigilar los certificados que se emitan para los dominios de la marca.

## 9.7 Encuadre legal

Varios de estos escenarios corresponden a conductas tipificadas en Colombia. La tabla 26 las relaciona como orientación académica, sin pretender una calificación jurídica.

| Escenario | Conducta | Norma |
|-------------|-----------------------------------------------------|----------------------------------|
| E1, E5 | Acceso abusivo a un sistema informático (la cuenta del canal o del correo) | Ley 1273 de 2009, art. 269A |
| E1 | Uso de software malicioso | Ley 1273 de 2009, art. 269E |
| E2, E4, E6 | Suplantación de sitios web para capturar datos personales | Ley 1273 de 2009, art. 269G |
| E2, E4 | Transferencia no consentida de activos, si hay pagos inducidos por medios informáticos | Ley 1273 de 2009, art. 269J |
| E2, E4, E5 | Falsedad personal (suplantar a una persona para obtener provecho) | Ley 599 de 2000, art. 296 |
| E3, E4 | Estafa | Ley 599 de 2000, art. 246 |
| E3 | Violación a los derechos patrimoniales de autor | Ley 599 de 2000, art. 271; Ley 23 de 1982 |
| Todos | Tratamiento de datos personales sin autorización | Ley 1581 de 2012; Ley 1273 de 2009, art. 269F |

*Tabla 26.* Conductas relacionadas con los escenarios y normas colombianas aplicables.

La última fila también le aplica al analista. Recoger datos públicos con un propósito definido y autorizado, y minimizarlos, es distinto de compilarlos para perfilar a una persona y difundirlos. Por eso este informe no se publica.

# 10. Evaluación del riesgo

## 10.1 Método

Valoré cada hallazgo con dos escalas de tres niveles. La probabilidad mide qué tan fácil es que alguien aproveche el dato: alta si el abuso ya ocurre o no necesita nada más que el dato, media si exige preparar algo que está al alcance de cualquier atacante (un correo, un dominio, una cuenta) y baja si depende de una condición que no se comprobó. El impacto mide el daño si el abuso sale bien: alto si compromete el canal, las cuentas principales o el dinero de terceros, medio si afecta la reputación o permite un fraude acotado y bajo si solo facilita un pretexto. El nivel es el producto de los dos: de 1 a 2 es bajo, de 3 a 4 es medio y de 6 a 9 es alto.

## 10.2 Resultado

![](Diagramas/matriz_riesgo_exposicion.png){ width=6.30in }

*Figura 26.* Matriz de probabilidad e impacto de los trece hallazgos.

| Hallazgo | Probabilidad | Impacto | Nivel | Justificación |
|--------------------|----------------|----------|--------|---------------------------------------------|
| H-02 Correo profesional publicado | Alta | Alto | Alto (9) | El buzón recibe a diario mensajes de desconocidos y es la vía de entrada documentada para secuestrar canales |
| H-03 DMARC en `p=none` | Media | Alto | Alto (6) | Basta un servidor de correo para enviar mensajes con el dominio; el daño recae en alumnos, marcas y equipo |
| H-04 Correo personal publicado | Media | Alto | Alto (6) | Requiere preparar el phishing; una cuenta personal comprometida suele abrir la recuperación de otras |
| H-06 Reventa de cursos | Alta | Medio | Alto (6) | Ya ocurre; el daño es económico y de reputación, sin comprometer cuentas |
| H-01 Alias repartidos | Media | Medio | Medio (4) | Crear una cuenta imitadora es sencillo; el fraude afecta a seguidores, no a las cuentas del objetivo |
| H-05 Agencia pública | Media | Medio | Medio (4) | Da el pretexto; el daño depende de que el objetivo o una marca crean el mensaje |
| H-07 Subdominios en certificados | Media | Medio | Medio (4) | Registrar un dominio parecido es trivial; la toma de un subdominio no se comprobó |
| H-09 Extracto con datos personales | Media | Medio | Medio (4) | Datos útiles para un pretexto; con MFA fuerte su efecto baja |
| H-08 Delegación rota de `.co` | Baja | Alto | Medio (3) | Depende de que el proveedor permita reclamar la zona; si ocurriera, el atacante tendría un dominio de la marca |
| H-10 Proveedores identificables | Media | Bajo | Bajo (2) | Solo mejora la credibilidad de un correo falso |
| H-11 Agenda pública | Baja | Medio | Bajo (2) | Atribución probable; facilita una reunión con pretexto |
| H-12 Falsos positivos | Baja | Medio | Bajo (2) | El riesgo es de error de atribución, controlado con el método |
| H-13 Imágenes sin metadatos | Baja | Bajo | Bajo (1) | No hay datos que aprovechar |

*Tabla 27.* Valoración de probabilidad, impacto y nivel de riesgo por hallazgo.

## 10.3 Lectura del resultado

Cuatro hallazgos quedan en riesgo alto y tres de ellos giran alrededor del correo: el buzón profesional publicado, el dominio que no exige autenticación y el buzón personal expuesto. Coincide con la campaña documentada contra creadores de YouTube, en la que el atacante no rompió ningún sistema: llegó por correo, con una oferta que el creador tenía motivos para abrir. El cuarto, la reventa de cursos, es el único abuso que la investigación encontró en marcha.

El riesgo global de la huella es medio, con una concentración clara. Los hallazgos altos se resuelven con controles sobre el canal (autenticación del correo, verificación de propuestas y llaves de seguridad) sin esconder información que el negocio necesita publicar, y ahí pone la prioridad el capítulo 11.

# 11. Recomendaciones de protección

Las recomendaciones están escritas para el objetivo y su equipo, y se ordenan por plazo. Cada una indica qué hallazgos atiende. La tabla 28 muestra cómo cubren las recomendaciones generales de la sección 12 de la guía.

## 11.1 Inmediatas (primera semana)

1. **Activar DMARC de forma gradual (H-03).** Revisar los informes agregados que ya llegan, confirmar que el correo legítimo, incluidos los envíos de Hotmart o de herramientas de correo masivo si los usa, pasa SPF y DKIM alineados, y subir la política a `p=quarantine` y después a `p=reject`. Es un cambio de un registro TXT y es el control con más efecto por costo de todo el informe.

2. **Retirar el correo personal del sitio (H-04).** Dejar solo `simon@soysimon.com` o un formulario. Revisar los métodos de recuperación de la cuenta personal.

3. **Llaves de seguridad en las cuentas que sostienen el negocio (H-02, H-04, H-10).** Google y YouTube, Instagram y Facebook, TikTok, Hotmart, GoDaddy y Netlify. Las llaves FIDO2 o las claves de acceso resisten el phishing, a diferencia de los códigos por SMS o por aplicación (Grassi et al., 2017). En la cuenta de Google conviene además el Programa de Protección Avanzada.

4. **Protocolo para propuestas comerciales (H-02, H-05, H-11).** Ninguna propuesta se acepta solo por correo: se confirma con la marca o la agencia por un canal ya conocido. Los adjuntos se abren en un equipo o perfil del navegador sin sesiones de las cuentas del canal. Los archivos ejecutables, los comprimidos con contraseña y los "visores" que haya que instalar se descartan.

## 11.2 Corto plazo (primer mes)

5. **Corregir la delegación de `soysimon.co` (H-08).** Apuntarlo a los servidores de nombres que se usan hoy y redirigirlo al sitio principal, o dejar de renovarlo de forma ordenada después de retirar la delegación.

6. **Limpiar el DNS y vigilar certificados (H-07).** Borrar los registros de subdominios que ya no se usan, revisar que `cursos` y `ads` sigan configurados en Webflow y activar alertas de transparencia de certificados para los dominios de la marca. Además, firmar `soysimon.com` con DNSSEC y reservar o vigilar los dominios parecidos ya registrados que encontró dnstwist (`saysimon.com`, `sosimon.com`, `soysimo.com`, `soysimone.com`, `soysion.com` y el propio `soysimon.co`).

7. **Pedir el retiro de contenido desactualizado (H-09).** Solicitar a Brave y a Google que retiren el extracto de `es.soysimon.com`, que ya no existe.

8. **Atacar la reventa (H-06).** Enviar solicitudes de retiro por infracción de derechos de autor a los sitios, a sus proveedores de alojamiento y a MercadoLibre, y usar las herramientas de protección de contenido de Hotmart.

9. **Página de cuentas oficiales (H-01).** Publicar en el sitio la lista de cuentas y canales de venta oficiales, reservar las variantes del alias en las redes principales y pedir a la agencia que corrija los enlaces de su ficha (H-05).

## 11.3 Continuas

10. **Revisión trimestral de la huella.** Repetir las consultas del anexo A, los perfilados de alias y la consulta de certificados, y comparar con este informe.

11. **Formación del equipo.** Quien gestione el correo, las redes o los pagos debe conocer los escenarios del capítulo 9, en especial la propuesta de marca falsa y el cambio de cuenta bancaria.

12. **Procedimiento de retiro.** Tener redactadas las plantillas de denuncia para cuentas imitadoras, sitios de reventa y contenido incorrecto, con los enlaces de cada plataforma.

13. **Revisar archivos antes de publicarlos (H-13).** Pasar ExifTool o una herramienta equivalente sobre cualquier documento o imagen original que se publique sin pasar por las plataformas actuales.

| Recomendación de la guía | Cómo se aplica aquí |
|---------------------------------------|-------------------------------------------------------------|
| Reducir información personal innecesaria | Retirar el correo personal (2) y el extracto antiguo (7) |
| Revisar configuraciones de privacidad | Página de agenda (H-11) y métodos de recuperación de la cuenta personal (2) |
| Evitar reutilizar nombres de usuario cuando facilite correlación | Aquí la correlación es deseada por el negocio; se compensa con la página de cuentas oficiales y la reserva de variantes (9) |
| Eliminar documentos con metadatos innecesarios | No hay documentos expuestos; revisión antes de publicar (13) |
| Aplicar MFA y contraseñas únicas | Llaves de seguridad en las cuentas principales (3) |
| Revisar periódicamente la huella digital | Revisión trimestral (10) |
| Controlar la información institucional publicada por empleados | Coordinación con la agencia y con los colaboradores que publican su nombre (4, 9) |
| Establecer procedimientos para retirar información incorrecta | Retiro de extractos, reventa y cuentas imitadoras (7, 8, 12) |
| Capacitar en phishing e ingeniería social | Protocolo de propuestas y formación del equipo (4, 11) |

*Tabla 28.* Recomendaciones de la guía y su aplicación al caso.

# 12. Conclusiones

La pregunta central de la guía era qué podría conocer un adversario solo con información pública. En el caso de Simón Pulgarín, con dos sesiones de trabajo y herramientas gratuitas, puede conocer todas sus cuentas oficiales y cuáles no lo son, el correo por el que recibe propuestas, el nombre de su agencia y de su agente, los proveedores de su dominio, de su correo y de su plataforma de cursos, los nombres de subdominio que ha usado desde 2019 y su modelo de captación de clientes. También puede saber que el dominio de su marca no les pide a los receptores que rechacen correos falsos y que un buscador conserva su edad y su ciudad de nacimiento en un extracto antiguo. Nada de esto requirió vulnerar un sistema.

La segunda parte de la pregunta es cómo se convierte eso en riesgo. En los escenarios del capítulo 9 la información pública sirve para captar la atención del creador con un correo creíble en el momento justo, y ninguno necesita atacar sus servidores. Por eso los hallazgos de mayor riesgo están en el canal de correo y las medidas con más efecto son de configuración y de procedimiento. Como su negocio depende de que lo encuentren, la protección tiene que venir de esos controles sobre el correo y las cuentas.

La práctica dejó también lecciones de método. La mayor parte del trabajo de un analista OSINT consiste en descartar: entre las 43 coincidencias de Sherlock y las 43 de Maigret, solo una cuenta resultó ser del objetivo (Threads) y otra quedó como probablemente relacionada con él (Calendly). Los buscadores no son intercambiables, porque cada uno respetó o ignoró los operadores a su manera. Y la minimización exigió decisiones en cada paso: el contenido familiar, los menores, el documento de un homónimo y los datos de terceros aparecieron sin buscarlos, y fue necesario decidir en cada caso qué no registrar.

## 12.1 Preguntas de cierre

**1. ¿Cuál fue el hallazgo más relevante y por qué?** La combinación del correo profesional publicado (H-02) con la política DMARC en `p=none` (H-03). Por separado, uno es una necesidad del negocio y el otro un ajuste técnico pendiente. Juntos describen la vía de entrada más probable: un buzón que espera mensajes de desconocidos en un dominio que no impide que otros se hagan pasar por él. Es además el hallazgo que se corrige con menos esfuerzo.

**2. ¿Qué información fue más fácil de correlacionar?** Las cuentas oficiales. El objetivo las enlaza entre sí desde el apartado "Acerca de" de YouTube, el pie de su sitio y la biografía de Facebook, así que un solo punto de partida lleva a todos los demás. La infraestructura del dominio también fue inmediata: cuatro consultas DNS describen sus proveedores.

**3. ¿Qué falso positivo o ambigüedad apareció?** El más claro fue la cuenta `@soysimon` de TikTok, que coincide con su alias de marca pero pertenece a otra persona con 8 seguidores. El más delicado, una resolución oficial que lista a una persona con su mismo nombre y su número de cédula: no hay nada que la vincule con el objetivo y por eso no se registró el número. También hubo ambigüedad en los perfiles de LinkedIn con su nombre, que ninguna cuenta oficial enlaza.

**4. ¿Qué herramienta aportó mayor valor y qué limitación presentó?** Google, con los operadores `inurl:` e `intitle:`, aportó los datos más útiles: el correo en la biografía de Facebook, Threads, Hotmart, ManyChat, la coautoría del curso y la reventa. Su limitación fue la página de verificación anti-bots y que con `site:` mezcló resultados de otros dominios. Entre las herramientas especializadas, Maigret aportó más que Sherlock porque sus datos extendidos permiten descartar, aunque también mezcla cuentas de muchas personas.

**5. ¿Cómo podría un atacante utilizar la información sin vulnerar técnicamente un sistema?** Con ingeniería social: una propuesta de marca falsa que instale un ladrón de sesiones, un correo con el dominio de la marca para cobrar a alumnos o desviar el pago de una campaña, una cuenta imitadora con un sorteo falso o la venta de sus cursos a nombre suyo, que ya ocurre. En todos los casos la víctima abre la puerta.

**6. ¿Qué medidas reducirían significativamente la huella digital?** Las de más efecto limitan el abuso de la huella sin borrarla: DMARC en `reject`, retirar el correo personal y el extracto antiguo, llaves de seguridad en las cuentas principales, verificar las propuestas por otro canal, publicar la lista de cuentas oficiales y corregir el DNS que ya no se usa.

**7. ¿Qué diferencia existe entre información pública y tratamiento legítimo de esa información?** Que un dato sea público no autoriza cualquier uso. El objetivo publica su correo para recibir propuestas de trabajo, no para que se reúna en un expediente junto con su ciudad de nacimiento y su agenda. El tratamiento es legítimo cuando tiene una finalidad definida y autorizada, se limita a lo necesario y protege lo que recopila. En esta práctica eso significó trabajar con la autorización del docente, excluir a la familia y a los terceros, enmascarar lo sensible y no publicar el resultado.

**8. ¿Qué parte del proceso requiere criterio humano y no solo automatización?** La atribución y la minimización. Sherlock, Maigret y WhatsMyName encuentran decenas de cuentas `soysimon`, pero decidir cuál es del objetivo exige comparar nombres, fechas, seguidores y enlaces, y aceptar que a veces la respuesta es "no se puede confirmar". Decidir qué no registrar, como la foto de un menor o el número de cédula de un homónimo, tampoco lo hace ninguna herramienta. Lo mismo ocurre con traducir un dato técnico en un riesgo concreto: un registro DMARC no dice nada por sí solo hasta que alguien lo relaciona con el buzón publicado y con la forma en que el objetivo trabaja.

# 13. Referencias

Congreso de Colombia. (1982). *Ley 23 de 1982, sobre derechos de autor*. Diario Oficial.

Congreso de Colombia. (2000). *Ley 599 de 2000, por la cual se expide el Código Penal*. Diario Oficial n.° 44.097.

Congreso de Colombia. (2009). *Ley 1273 de 2009, por medio de la cual se modifica el Código Penal, se crea un nuevo bien jurídico tutelado, denominado "de la protección de la información y de los datos"*. Diario Oficial n.° 47.223.

Congreso de Colombia. (2012). *Ley Estatutaria 1581 de 2012, por la cual se dictan disposiciones generales para la protección de datos personales*. Diario Oficial n.° 48.587.

Google Threat Analysis Group. (2021, 20 de octubre). *Phishing campaign targets YouTube creators with cookie theft malware*. Google. https://blog.google/threat-analysis-group/phishing-campaign-targets-youtube-creators-cookie-theft-malware/

Grassi, P. A., Fenton, J. L., Newton, E. M., Perlner, R. A., Regenscheid, A. R., Burr, W. E., Richer, J. P., Lefkovitz, N. B., Danker, J. M., Choong, Y.-Y., Greene, K. K. y Theofanos, M. F. (2017). *Digital identity guidelines: Authentication and lifecycle management* (NIST Special Publication 800-63B). National Institute of Standards and Technology. https://doi.org/10.6028/NIST.SP.800-63b

Harvey, P. (2026). *ExifTool* (versión 13.64) [Software]. https://exiftool.org/

Internet Archive. (s. f.). *Wayback CDX Server API*. https://github.com/internetarchive/wayback/tree/master/wayback-cdx-server

Kitterman, S. (2014). *Sender Policy Framework (SPF) for authorizing use of domains in email, version 1* (RFC 7208). Internet Engineering Task Force. https://doi.org/10.17487/RFC7208

Kucherawy, M. y Zwicky, E. (2015). *Domain-based Message Authentication, Reporting, and Conformance (DMARC)* (RFC 7489). Internet Engineering Task Force. https://doi.org/10.17487/RFC7489

Laurie, B., Langley, A. y Kasper, E. (2013). *Certificate Transparency* (RFC 6962). Internet Engineering Task Force. https://doi.org/10.17487/RFC6962

Maltego Technologies. (2026). *Maltego Graph (Desktop)* (versión 4.14.1, Community Edition) [Software]. https://www.maltego.com/

Martorella, C. (2026). *theHarvester* (versión 5.0.0) [Software]. https://github.com/laramies/theHarvester

Ochoa Agudelo, E. A. (2026). *Práctica N.° 6: Implementación de Maltego y otras herramientas. Operación Huella Digital* [Guía de laboratorio]. Diplomado en Ciberseguridad Informática y Resiliencia Digital, Politécnico Colombiano Jaime Isaza Cadavid.

Sectigo. (s. f.). *crt.sh: Certificate search*. https://crt.sh/

Sherlock Project. (2026). *Sherlock: Hunt down social media accounts by username* (versión 0.16.2) [Software]. https://github.com/sherlock-project/sherlock

Soxoj. (2026). *Maigret: Collect a dossier on a person by username* (versión 0.6.7) [Software]. https://github.com/soxoj/maigret

# Anexo A. Bitácora de la investigación

La bitácora registra cada consulta en el orden en que se hizo, con la hora de Colombia (UTC-05:00). Las horas con segundos salen de las propias salidas (marcas de tiempo de los archivos JSON o líneas de inicio de las herramientas); las de los dos primeros intentos bloqueados no quedaron registradas con exactitud. La columna de fuente remite al artefacto verificable correspondiente dentro de `Evidencias/`, `Registros/` o `Implementacion/`. La misma tabla consolidada se encuentra en `Registros/bitacora_consultas.csv`.

| Fecha y hora | Fase | Herramienta | Consulta | Resultado | Fuente |
|----------|------|---------------|---------------------------|------------------------|-----------------|
| 01/12 23:50 | F1 | Bitácora | Definición de objetivo, alcance, exclusiones e hipótesis | Alcance e hipótesis definidos | Apuntes de reconocimiento OSINT |
| 01/12 23:5x | F2 | Google | "Simón Pulgarín" soysimon | Página de verificación anti-bots; no se resolvió | `google.com` |
| 01/12 23:5x | F2 | DuckDuckGo | `"soysimon" -site:instagram.com -site:youtube.com` | Desafío anti-bots; no se resolvió | `duckduckgo.com` |
| 01/12 23:54:06 | F3 | Sherlock 0.16.2 | `sherlock soysimon --timeout 20 --print-found --csv` | 43 coincidencias en 28 s | `Registros/extracto_sherlock_alias.txt` |
| 01/12 23:54:34 | F3 | Maigret 0.6.7 | `maigret soysimon --timeout 20 -T -H` | 43 cuentas, 26 con datos extendidos | `Registros/extracto_maigret_perfiles.txt` |
| 01/12 23:54:45 | F2 | Bing | "Simón Pulgarín" | 231 resultados: YouTube, Instagram, sitio, agencia, Fandom, 2 homónimos | `Evidencias/bing_busqueda_nombre.png` |
| 01/12 23:54:53 | F2 | Bing | `"soysimon" -site:instagram.com -site:youtube.com` | Ruido (portales universitarios) | `Consulta descartada (ruido)` |
| 01/12 23:55:56 | F2 | Navegador | soysimon.com | Cursos, Hotmart, 2 correos, @imsimon | `Evidencias/web_sitio_principal.png` |
| 01/12 23:56:25 | F2 | Navegador | matchmgmt.co/talento-simon-pulgarin | Ficha de talento, agente, enlaces erróneos | `Evidencias/web_agencia_representacion.png` |
| 01/12 23:56:52 | F3 | Navegador | youtube.com/@SimonPulgarin (Acerca de) | Enlaces a Instagram, X y Facebook; 2011; 1,18 M | `Evidencias/web_canal_youtube.png` |
| 01/12 23:57:20 | F3 | Navegador | tiktok.com/@soysimon | Otra persona, 8 seguidores (falso positivo) | `Evidencias/web_falso_positivo_tiktok.png` |
| 01/12 23:57:36 | F3 | Navegador | tiktok.com/@simonpulgarin | 1 M seguidores; enlace a dominio de la coautora | `Verificacion cruzada TikTok` |
| 01/12 23:58:24 | F5 | theHarvester 5.0.0 | -d soysimon.com -b 13 fuentes pasivas -l 200 | 47 hosts, 7 IP, 0 correos | `Registros/enumeracion_theharvester.txt` |
| 01/12 23:58:25 | F5 | nslookup (1.1.1.1) | A, AAAA, NS, MX, TXT, _dmarc, cursos, www | GoDaddy, Netlify, Webflow, SPF -all, DMARC p=none | `Registros/dns_resolutor_cloudflare.txt` |
| 01/12 23:58 | F5 | crt.sh | `%.soysimon.com (JSON)` | 463 certificados, 44 nombres | `Registros/transparencia_certificados_crtsh.json` |
| 01/12 23:59 | F6 | Wayback CDX | soysimon.com/* (URL únicas) | 57 URL de 2018 a 2025 | `Registros/historial_urls_wayback.json` |
| 01/12 23:59:33 | F5 | nslookup (1.1.1.1) | 44 nombres de crt.sh | 5 resuelven | `Registros/resolucion_subdominios_crtsh.txt` |
| 02/12 00:00:02 | F2 | Bing | `site:soysimon.com` | Ruido (exchange de criptomonedas) | `Consulta descartada (ruido)` |
| 02/12 00:00:35 | F2 | Brave | `site:soysimon.com` | Páginas del dominio y extracto antiguo de es.soysimon.com | `Evidencias/brave_busqueda_dominio.png` |
| 02/12 00:00:58 | F2 | Brave | `"soysimon" -site:instagram.com -site:youtube.com` | 17 resultados; reventa en 4 sitios; soysimon.co | `Evidencias/brave_alias_exclusiones.png` |
| 02/12 00:01:19 | F2 | Brave | `"Simón Pulgarín" filetype:pdf` | Documento oficial de un homónimo (cédula omitida) | `Evidencias/brave_documentos_pdf.png` |
| 02/12 00:02 | F5 | RDAP (Verisign) | soysimon.com | GoDaddy, 2019-08-21 a 2027-08-21, 4 bloqueos | `Registros/registro_rdap_dominio_principal.json` |
| 02/12 00:02 | F5 | RDAP y WHOIS | soysimon.co | Sin RDAP; WHOIS: GoDaddy, 2020-06-08, NS SiteGround | `Registros/registro_whois_dominio_secundario.txt` |
| 02/12 00:06:14 | F2 | Google | `"Simón Pulgarín" site:soysimon.com` | Cerca de 67; mezcla de dominios; política de privacidad | `Verificacion Google site` |
| 02/12 00:09:09 | F2 | Google | `"soysimon" -site:instagram.com -site:youtube.com -site:tiktok.com` | Cerca de 4 220; correos, Facebook, Threads, Hotmart, ManyChat, reventa | `Evidencias/google_alias_exclusiones.png` |
| 02/12 00:09:33 | F2 | Google | `intitle:"Simón Pulgarín" -site:youtube.com -site:linkedin.com -site:instagram.com` | 10; BrosNación, curso UGC | `Evidencias/google_operador_intitle.png` |
| 02/12 00:09:57 | F2 | Google | `inurl:soysimon -site:soysimon.com -site:instagram.com -site:hotmart.com` | Cerca de 73; Facebook con correo, @imsimon | `Evidencias/google_operador_inurl.png` |
| 02/12 00:10:41 | F2 | Google | `curso soysimon descargar OR mega OR barato -site:soysimon.com -site:hotmart.com` | Cerca de 57; ruido genérico | `Consulta descartada (ruido)` |
| 02/12 00:11 | F6 | Wayback | soysimon.com/metodo-instagram/ (13/11/2024) | Página y 3 imágenes descargadas | `Registros/inspeccion_metadatos_exiftool.txt` |
| 02/12 00:11:42 | F6 | ExifTool 13.64 | 6 imágenes públicas | Sin EXIF, GPS, autor, XMP ni IPTC | `Registros/inspeccion_metadatos_exiftool.txt` |
| 02/12 00:14:37 | F4 | Maltego CE 4.14.1 | Apertura del grafo construido | 42 entidades, 49 enlaces | `Implementacion/grafo_huella_base.mtgx` |
| 02/12 08:45:22 | F4 | Maltego | To DNS Name - MX sobre soysimon.com | 2 entidades | `Evidencias/maltego_ejecucion_transformaciones.png` |
| 02/12 08:46 | F4 | Maltego | To IP Addresses [within Properties] | 0 entidades | Panel Transform Output de Maltego |
| 02/12 08:46 | F4 | Maltego | To DNS Name - NS | 2 entidades | Panel Transform Output de Maltego |
| 02/12 08:46 | F4 | Maltego | To Website [Quick lookup] | 1 entidad | Panel Transform Output de Maltego |
| 02/12 08:48 | F4 | Maltego | Exportes: imagen, GraphML, reporte PDF, tabla | 45 entidades, 54 enlaces | `Evidencias/maltego_ejecucion_transformaciones.png` |
| 02/12 08:56:32 | F5 | nslookup (8.8.8.8 y 1.1.1.1) | TXT y _dmarc de soysimon.com; NS de soysimon.co | Mismos SPF y DMARC; SERVFAIL en soysimon.co | `Registros/dns_resolutor_google.txt` |

| 02/12 09:21 | F4 | Maltego | Website, NS, MX, SecurityTrails y DNS sobre `danisalazar.com` (coautora) | 8 entidades: infra en Cloudflare y Google Workspace | `Implementacion/grafo_huella_correlacionado.graphml` |
| 02/12 09:23 | F4 | Maltego | `soysimon.com`: SOA, correo de WHOIS, Emails @domain, GPS, PGP, teléfono | SOA (2), correos de registrador (2), `simon@` (1); GPS, PGP y teléfono = 0 | Panel Transform Output de Maltego |
| 02/12 09:26 | F4 | Maltego | Reexporte del grafo ampliado | 60 entidades, 70 enlaces | `Implementacion/reporte_maltego.pdf` |
| 02/12 10:10 | F5 | dnspython | Consulta autoritativa directa a los NS delegados de `soysimon.co` | REFUSED, sin autoridad: delegación colgante confirmada | `Registros/verificacion_autoritativa_zona_co.txt` |
| 02/12 10:15 | F5 | dnstwist | Permutaciones de `soysimon.com` resueltas por registro A | 4.417 permutaciones, 8 dominios parecidos registrados | `Registros/permutaciones_dominios_similares.txt` |
| 02/12 10:20 | F3 | WhatsMyName | 691 sitios para `soysimon` y `simonpulgarin` | 44 y 14 coincidencias; NSFW y brechas excluidas | `Registros/extracto_whatsmyname_alias.txt` |
| 02/12 10:25 | F3 | Navegador (X) | Perfil público `x.com/simonpulgarin` | Confirmada: banner de marca, 2011, 58.895 seguidores | `Evidencias/web_perfil_oficial_x.png` |

*Tabla 29.* Bitácora de consultas (fechas de 2026).

# Anexo B. Inventario de artefactos y evidencias

Los artefactos verificables, capturas anonimizadas, diagramas y exportaciones del grafo se organizan dentro de las subcarpetas estándar del laboratorio bajo el principio de minimización de datos descrito en el Anexo C.

| Ubicación | Contenido |
|---|---|
| `Diagramas/metodologia_investigacion_osint.(mmd\|png)` | Flujo metodológico de las siete fases de evaluación OSINT pasiva |
| `Diagramas/matriz_riesgo_exposicion.png` | Distribución de los hallazgos confirmados y probables por probabilidad e impacto |
| `Evidencias/bing_*.png`, `brave_*.png`, `google_*.png` | Capturas anonimizadas de consultas avanzadas (*dorking*) en motores de búsqueda |
| `Evidencias/web_*.png` | Evidencias visuales de canales públicos, sitio principal, agencia y descarte de falso positivo |
| `Evidencias/terminal_*.png` | Extractos visuales de consola para perfilado de alias, DNS, certificados, RDAP/WHOIS y ExifTool |
| `Evidencias/maltego_*.png` | Apertura del grafo base, ejecución de transformaciones y grafo correlacionado final (60 entidades) |
| `Registros/extracto_*.txt` | Salidas depuradas de enumeración pasiva de alias en Sherlock, Maigret y WhatsMyName |
| `Registros/dns_*.txt`, `resolucion_subdominios_crtsh.txt`, `verificacion_autoritativa_zona_co.txt` | Resoluciones DNS cruzadas (Cloudflare y Google), validación de subdominios y diagnóstico de delegación |
| `Registros/transparencia_certificados_crtsh.json`, `historial_urls_wayback.json` | Registros públicos de transparencia de certificados (`crt.sh`) e historial de URLs en Wayback Machine |
| `Registros/registro_rdap_dominio_principal.json`, `registro_whois_dominio_secundario.txt`, `permutaciones_dominios_similares.txt` | Consultas registrales RDAP/WHOIS y detección de dominios similares registrados (`dnstwist`) |
| `Registros/enumeracion_theharvester.txt`, `inspeccion_metadatos_exiftool.txt`, `bitacora_consultas.csv` | Correlación pasiva de hosts (`theHarvester`), verificación de ausencia de EXIF y bitácora cronológica |
| `Implementacion/generar_grafo_maltego.py`, `grafo_huella_base.mtgx`, `grafo_huella_transformado.mtgl` | Generador programático del grafo base y archivos nativos de Maltego antes y después de transformaciones |
| `Implementacion/grafo_huella_correlacionado.graphml`, `entidades_correlacionadas.csv`, `configuracion_maltego.mtz`, `reporte_maltego.pdf` | Exportación estructurada final del grafo (60 entidades y 70 relaciones), tabla de enlaces y reporte técnico |

*Tabla 18.* Inventario de artefactos y evidencias publicadas en el laboratorio.

# Anexo C. Datos excluidos por minimización

La guía pide anonimizar los datos sensibles que no hagan falta para demostrar un hallazgo. La tabla 31 deja constancia de lo que apareció durante la investigación y no se registró, para que otro analista entienda por qué no está en el informe.

| Dato que apareció | Dónde | Tratamiento |
|---------------------------------------|--------------------------|-----------------------------------|
| Fotos, nombre y anécdotas de un hijo menor de edad | Miniaturas y extractos de Google, TikTok y YouTube | No se registra; se tapa en las capturas |
| Pareja, madre y otros familiares y su relación con el objetivo | Títulos de videos, prensa y ficha de la agencia | No se registra. La coautora del curso se menciona solo en su papel comercial |
| Fecha de cumpleaños y edad | Publicaciones y extracto de Google | Se menciona solo la categoría; se tapa en las capturas |
| Edad y ciudad de nacimiento | Extracto de Brave (H-09) | Se menciona solo la categoría; se tapa en la captura |
| Correo personal de Gmail | Sitio y extracto de Google (H-04) | Enmascarado como `p*****c@gmail.com`; se tapa en la captura |
| Correo de contacto de YouTube | Apartado "Acerca de" | No se consultó: exige iniciar sesión |
| Nombre del agente de la agencia | Ficha de talento | No se registra; se tapa en la captura |
| Nombre de un socio con el mismo apellido | Sitio del objetivo | No se registra; se menciona como "un socio" |
| Número de cédula, segundo apellido y título de un homónimo | Resolución oficial en PDF | Se tachó en la página antes de capturarla; el PDF no se abrió |
| Datos de perfiles de homónimos en LinkedIn e Instagram | Resultados de Bing | No se registran; se tapan en la captura |
| Nombre, foto y país de personas con alias parecidos | Perfiles de TikTok y Bluesky, salida de Maigret | Se omiten en las capturas y en los extractos |
| Coincidencias de Sherlock en un servicio de registros de malware y en sitios para adultos | Salidas de Sherlock y Maigret | No se abrieron ni se interpretan |

| Razón social, NIT y nombre legal de la coautora del curso | Página de términos de `danisalazar.com` | No se registran; la coautora figura solo como nodo comercial |
| Publicación con un menor de edad en el perfil de X | `x.com/simonpulgarin` | Se recorta la captura al encabezado; no se incluye |

*Tabla 31.* Datos que aparecieron y se excluyeron, y cómo se trataron.
