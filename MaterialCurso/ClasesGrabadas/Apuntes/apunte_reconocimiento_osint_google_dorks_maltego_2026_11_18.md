# Inteligencia de fuentes abiertas (OSINT), Google Dorking, enumeración de superficie y análisis con Maltego

- **Área temática:** OSINT y reconocimiento
- **Fecha de referencia:** 2026-11-18
- **Conceptos y herramientas clave:** OSINT, ciclo de inteligencia, huella digital, OPSEC, Google Dorking (`site:`, `inurl:`, `filetype:`, `intitle:`, `intext:`, `-`, `""`), GHDB (Exploit-DB), SIGINT, COMINT, HUMINT, GEOINT, SOCMINT, Shodan, Censys, FOFA, OWASP Amass, Subfinder, Findomain, Assetfinder, Have I Been Pwned, Sherlock, theHarvester, Maltego (entidades, grafos y transformaciones).
- **Práctica relacionada:** [InteligenciaFuentesAbiertas](../../../InteligenciaFuentesAbiertas/)

## Síntesis conceptual

La Inteligencia de Fuentes Abiertas (**OSINT**, *Open Source Intelligence*) no consiste en realizar consultas improvisadas en buscadores web ni en acumular salidas inconexas de múltiples utilidades automatizadas; constituye un proceso investigativo riguroso destinado a recopilar, procesar, correlacionar, verificar y analizar información procedente de fuentes públicamente accesibles para responder una pregunta concreta de inteligencia. La diferencia medular entre acumular datos y producir inteligencia radica en la correlación cruzada y la verificación de fiabilidad: una herramienta solo se ejecuta cuando se ha definido previamente qué hipótesis se busca contrastar y qué evidencia resulta necesaria para sustentarla.

En el plano jurídico y ético, el atributo definitorio de OSINT es el carácter **abierto y legal** de las fuentes consultadas, lo que excluye cualquier intrusión en sistemas, evasión de controles de autenticación o sustracción de credenciales. Investigar registros públicos para medir la exposición digital de una organización es distinto del *pentesting* (el cual valida vulnerabilidades activas dentro de un alcance contractualmente autorizado); asimismo, localizar en fuentes abiertas una dirección IP, un subdominio administrativo o un correo corporativo jamás otorga permiso legal para atacar dicho activo ni para incurrir en conductas de acoso u hostigamiento sobre personas naturales. Integrada con buenas prácticas de seguridad operacional (**OPSEC**), esta disciplina permite a auditores y equipos defensivos descubrir su propia huella digital expuesta antes de que sea instrumentalizada por actores de amenaza.

## Desarrollo técnico y normativo

### 1. Fundamentos de OSINT, disciplinas de inteligencia y ciclo investigativo

Dentro de la taxonomía clásica de disciplinas de recolección de inteligencia (*INTs*), OSINT interactúa conceptualmente con dominios especializados según la naturaleza de la fuente:
- **OSINT (*Open Source Intelligence*):** explotación metódica de registros públicos en internet, boletines oficiales, metadatos, DNS, certificados, repositorios de código, prensa y bases abiertas.
- **SIGINT (*Signals Intelligence*):** recopilación y análisis de señales electrónicas emitidas por sistemas de comunicación, radares o radiofrecuencia; comprende subdisciplinas como **COMINT (*Communications Intelligence*)**, centrada en el análisis de comunicaciones electrónicas entre interlocutores.
- **HUMINT (*Human Intelligence*):** información obtenida a partir de fuentes humanas e interacción interpersonal.
- **GEOINT / IMINT (*Geospatial & Imagery Intelligence*):** análisis de imágenes satelitales, fotografías, cartografía y referencias geográficas.
- **SOCMINT (*Social Media Intelligence*), TECHINT, FININT y DARKINT:** ramas orientadas respectivamente al análisis de plataformas sociales, huellas tecnológicas, trazas financieras públicas y monitoreo de foros o índices de filtraciones en redes superpuestas.

Toda actividad humana o corporativa en entornos conectados genera una **huella digital** acumulativa: fotografías, documentos indexados, tiquetes de transporte publicados sin censura, ubicaciones geográficas, menús o repositorios públicos revelan patrones precisos cuando se correlacionan entre sí. Frente a ello, el concepto de **OPSEC (*Operational Security*)** opera en doble vía: para el investigador, implica aislar su entorno técnico de consulta con el fin de no contaminar la evidencia ni exponer la investigación; para la organización evaluada, implica identificar y reducir la información sensible que publica inadvertidamente.

Para evitar caer en la mera recolección desordenada, toda investigación OSINT profesional sigue un **ciclo estructurado de siete fases**:

| Fase | Denominación | Actividad técnica y criterio de calidad |
|---|---|---|
| **1** | **Definición del objetivo** | Formular las preguntas exactas de negocio o auditoría (ej. ¿qué infraestructura pública, subdominios, servicios, contactos o secretos expone la organización X?). |
| **2** | **Recolección** | Seleccionar las fuentes abiertas y herramientas idóneas para cada pregunta sin interactuar de forma intrusiva con los sistemas. |
| **3** | **Organización** | Normalizar formatos, estructurar hallazgos por categoría (red, dominios, identidades, documentos) y depurar registros duplicados. |
| **4** | **Correlación** | Cruzar los resultados obtenidos de múltiples herramientas independientes para descubrir vínculos entre activos e identidades. |
| **5** | **Verificación** | Comprobar la autenticidad y vigencia del dato en fuentes secundarias; **una coincidencia aislada (como un alias o correo similar) no demuestra identidad**. |
| **6** | **Análisis** | Valorar el nivel de sobreexposición encontrado y cómo podría ser encadenado por un adversario en ataques de ingeniería social o intrusión. |
| **7** | **Informe** | Documentar objetivos, metodología reproducible, evidencias verificadas y recomendaciones concretas de remediación defensiva. |

### 2. Google Dorking (Google Hacking) y motores de búsqueda alternativos

El **Google Dorking** (o *Google Hacking*) emplea operadores avanzados de indexación para filtrar millones de páginas públicas y localizar activos de difícil acceso, paneles administrativos expuestos, listados de directorios abiertos o documentos corporativos indexados por error. Como catálogo comunitario de referencia destaca el **Google Hacking Database (GHDB)**, mantenido dentro de **Exploit-DB**, que clasifica miles de consultas avanzadas (*dorks*) orientadas a auditoría pasiva de configuraciones, archivos sensibles, portales de inicio de sesión y mensajes de error informativos.

| Operador | Sintaxis correcta | Función técnica en el motor de búsqueda | Ejemplo aplicado de auditoría defensiva |
|---|---|---|---|
| `site:` | `site:ejemplo.com` | Restringe los resultados exclusivamente al dominio, subdominio o extensión territorial indicada | `site:empresa.co` (inventario indexado del dominio) |
| `inurl:` | `inurl:admin` | Exige que la cadena especificada aparezca dentro de la ruta o parámetros de la URL | `site:empresa.co inurl:login` (localización de portales de acceso) |
| `filetype:` / `ext:` | `filetype:pdf` | Filtra documentos públicos según su extensión exacta (sin espacio tras los dos puntos) | `site:empresa.co filetype:xlsx` (detección de hojas de cálculo públicas) |
| `intitle:` | `intitle:"index of"` | Busca términos específicos dentro de la etiqueta HTML `<title>` de la página | `site:empresa.co intitle:"index of"` (directorios con listado abierto) |
| `intext:` | `intext:"confidencial"` | Fuerza la presencia del término dentro del cuerpo textual del documento indexado | `site:empresa.co filetype:pdf intext:"uso interno"` |
| `-` (exclusión) | `-inurl:www` | Excluye del conjunto de resultados cualquier registro que coincida con el término o subdominio precedido por guion | `site:empresa.co -inurl:www` (descubrimiento pasivo de subdominios indexados) |
| `""` (comillas) | `"nombre apellido"` | Obliga a buscar la cadena literal exacta respetando orden y palabras completas | `site:instagram.com -inurl:cuenta "Nombre Apellido"` (menciones cruzadas) |

```text
# Ejemplos comentados de consultas Google Dorking para evaluar exposición organizacional

# 1. Descubrir subdominios indexados distintos al portal principal www
site:organizacion-objetivo.com -inurl:www

# 2. Identificar documentos ofimáticos o PDFs potencialmente sensibles publicados por error
site:organizacion-objetivo.com filetype:pdf "confidencial"
site:organizacion-objetivo.com filetype:env OR filetype:sql OR filetype:log

# 3. Auditar menciones externas de una identidad o marca en una red específica excluyendo su propio perfil
"marca-corporativa" site:instagram.com -inurl:marcacorporativa
```

Dado que cada motor aplica algoritmos de rastreo (*crawling*), políticas de exclusión y reglas sintácticas particulares sobre el uso de comillas y operadores, una investigación OSINT exhaustiva contrasta las consultas en múltiples buscadores generales: **Google, Microsoft Bing, Yandex, DuckDuckGo y Brave Search**.

### 3. Motores de búsqueda de infraestructura conectada (Shodan, Censys y FOFA)

Mientras los buscadores convencionales indexan contenido documental en la web superficial (HTTP/HTTPS), los motores especializados de reconocimiento de infraestructura escanean periódicamente el espacio global de direcciones IPv4/IPv6 capturando *banners* de servicios, puertos abiertos, certificados TLS y cabeceras de dispositivos conectados al Internet de las Cosas (IoT) o tecnología operativa (OT):

| Plataforma | Enfoque técnico principal | Capacidades y filtros habituales en auditoría OSINT |
|---|---|---|
| **Shodan** | Primer motor mundial de búsqueda de dispositivos conectados a internet (más allá de sitios web) | Identifica servidores expuestos, firewalls, cámaras IP, bases de datos abiertas y sistemas industriales SCADA mediante filtros como `org:`, `country:`, `port:`, `os:` o `ssl:`. |
| **Censys** | Descubrimiento continuo de superficie de ataque en internet y análisis profundo de certificados TLS/SSL | Inspecciona configuraciones criptográficas, puertos en escucha, registros de transparencia de certificados y relación entre hosts y dominios. |
| **FOFA** | Motor de mapeo de activos en ciberespacio orientado a huellas tecnológicas (*fingerprinting*) | Correlaciona aplicaciones web, *frameworks*, paneles de administración, servicios cloud, VPN y componentes expuestos mediante consultas booleanas de sintaxis propia. |
| **SecurityTrails / Netcraft** | Inteligencia histórica de DNS, dominios y tecnologías de alojamiento | Reconstruye historiales de registros A/MX/NS, cambios de proveedor de hosting, subdominios asociados e infraestructura compartida. |

### 4. Reconocimiento de dominios, subdominios y pivoteo por correo electrónico

Al auditar el dominio principal de una organización se obtiene un mapa amplio de inteligencia técnica: direcciones IP y sistemas autónomos (ASN), registros DNS, certificados digitales emitidos, tecnologías del servidor y cabeceras de respuesta HTTP, servidores de correo, URLs históricas y **subdominios**. El descubrimiento de subdominios reviste especial criticidad porque suele revelar portales administrativos, APIs secundarias, pasarelas antiguas o **entornos de desarrollo y pruebas (QA/Staging)** que no figuran enlazados en la página corporativa principal y suelen carecer del mismo endurecimiento que producción.

Para esta tarea destacan cuatro herramientas complementarias: **OWASP Amass** (enumeración exhaustiva pasiva, activa y mapeo de red/ASN), **Subfinder** (descubrimiento rápido basado en fuentes pasivas sin generar tráfico directo ni escaneo agresivo contra el servidor objetivo), **Findomain** y **Assetfinder**. Dado que cada herramienta consulta APIs y repositorios públicos distintos, la práctica recomendada consiste en **combinar varias herramientas, consolidar sus salidas y eliminar duplicados**:

```bash
# 1. Enumeración pasiva de subdominios con Subfinder (sin contacto activo agresivo)
subfinder -d ejemplo-corporativo.com -o subdominios_subfinder.txt

# 2. Enumeración pasiva con OWASP Amass para ampliar fuentes de inteligencia abierta
amass enum -passive -d ejemplo-corporativo.com -o subdominios_amass.txt

# 3. Consulta rápida adicional mediante Findomain
findomain -t ejemplo-corporativo.com -u subdominios_findomain.txt

# 4. Consolidación y eliminación de duplicados para obtener el inventario único
cat subdominios_*.txt | sort -u > inventario_subdominios_unicos.txt
```

En la transición desde la infraestructura hacia las identidades digitales, la **dirección de correo electrónico** y los nombres de usuario operan como pivotes centrales de investigación:
- Herramientas como **theHarvester** recopilan correos corporativos y nombres públicos asociados a un dominio; **Sherlock** rastrea la presencia de un mismo alias a través de cientos de redes y portales; y servicios como **Have I Been Pwned (HIBP)** (junto a buscadores de exposición de brechas) permiten verificar si cuentas institucionales han aparecido en filtraciones históricas de credenciales o *hashes*. En el ámbito defensivo de desarrollo, utilidades como *Repo-supervisor* previenen que claves o credenciales lleguen por accidente a repositorios públicos.
- Rige siempre el criterio estricto de verificación: hallar un correo o nombre de usuario parecido en dos plataformas no prueba por sí solo que pertenezcan a la misma persona física; exige corroboración mediante metadatos o fuentes cruzadas independientes.

### 5. Análisis de relaciones mediante grafos con Maltego

**Maltego** es una plataforma de minería de datos y análisis visual de vínculos (*link analysis*) diseñada para estructurar investigaciones complejas mediante **grafos dirigidos**:
- **Entidades (*Entities*):** nodos tipificados dentro del lienzo de trabajo que representan objetos del mundo real o técnico, tales como *Person* (persona), *Email Address*, *Domain*, *DNS Name*, *IPv4 Address*, *Location* (país, ciudad, coordenadas), *Education Institution*, *Company*, perfiles sociales o identificadores *CVE*.
- **Transformaciones (*Transforms* / Transformadores):** conectores modulares instalables desde el *Transform Hub* que toman una entidad de entrada, consultan automáticamente fuentes abiertas o APIs externas y generan en el grafo las entidades derivadas junto a sus enlaces relacionales (por ejemplo, módulos gratuitos orientados a redes sociales o geolocalización como *Google Social Network* y *GeoCode*, frente a conectores empresariales que requieren licencia comercial o llaves API de pago).
- **Ediciones y despliegue multiplataforma:** disponible para Linux, Windows y macOS. En entornos de auditoría como **Kali Linux**, es fundamental distinguir entre **CaseFile** (orientado a diagramar y enlazar grafos de investigación manualmente sin ejecutar transformaciones automatizadas en línea), **Maltego CE (*Community Edition*)** (gratuita previo registro obligatorio de cuenta en el portal oficial, habilitada para transformaciones públicas con límite de nodos por consulta) y las ediciones comerciales profesionales para equipos SOC/CSIRT.

```bash
# Actualización de índices de paquetes e instalación de Maltego en entornos Debian / Kali Linux
sudo apt update
sudo apt install -y maltego

# Posterior al arranque gráfico de la aplicación:
# 1. Seleccionar la edición correspondiente (ej. Maltego CE con cuenta registrada para habilitar Transforms).
# 2. Instalar desde el Transform Hub únicamente los transformadores pertinentes al objetivo investigado.
```

## Criterios prácticos y controles defensivos

- **Autoevaluación periódica de superficie externa:** ejecutar de forma programada ejercicios internos de OSINT pasivo (con Subfinder, Amass, Shodan y Google Dorks) sobre los dominios de la propia organización para detectar y dar de baja subdominios huérfanos, paneles de prueba olvidados y servicios expuestos innecesariamente.
- **Control estricto de documentos e indexación web:** nunca alojar archivos sensibles, respaldos `.sql`, bitácoras `.log` o variables `.env` en directorios públicos del servidor web confiando en que no existen enlaces visibles; deshabilitar el listado automático de directorios (*Directory Listing*) y recordar que el archivo `robots.txt` orienta a buscadores pero no constituye un control de acceso, e incluso puede revelar rutas críticas a un investigador.
- **Higiene de metadatos y OPSEC corporativo:** limpiar metadatos (autores, rutas internas de red, versiones de software) de los documentos PDF y ofimáticos antes de publicarlos en portales institucionales, y capacitar al personal sobre el riesgo de publicar fotografías de credenciales, pases de abordar, pantallas de trabajo o correos corporativos en foros públicos.
- **Monitoreo preventivo de filtraciones y secretos:** supervisar los dominios de correo corporativo en servicios de notificación de brechas (como Have I Been Pwned) para forzar rotación inmediata de credenciales comprometidas, e integrar escaneo automático de secretos antes de cada publicación en repositorios públicos de código.
- **Respeto irrestricto al marco legal y ético:** circunscribir toda práctica de reconocimiento a fuentes estrictamente abiertas y objetivos legítimos; abstenerse de interactuar activamente con vulnerabilidades sin autorización escrita y jamás emplear técnicas OSINT para vulnerar la intimidad o acosar a terceros, conductas sancionables administrativa y penalmente.
