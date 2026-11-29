# Auditoría ofensiva de WordPress, acceso inicial y escalada de privilegios en Linux

- **Área temática:** Desarrollo seguro, auditoría y pentesting
- **Fecha de referencia:** 2026-09-30
- **Conceptos y herramientas clave:** Hacking ético, DockerLabs, Nmap, WPScan, CVE-2025-34077, secuestro de sesión por cookies, Reverse Shell en PHP, Netcat, exposición de secretos en Django, reutilización de credenciales, escalada a root
- **Práctica relacionada:** [IntrusionWebResiliencia](../../../IntrusionWebResiliencia/)

## Síntesis conceptual

La auditoría ofensiva de una aplicación web sigue una cadena metodológica estructurada que va desde el reconocimiento externo de red hasta la comprobación del impacto máximo sobre el sistema operativo subyacente. En un entorno controlado de laboratorio (contenedores aislados y desechables bajo principios estrictos de hacking ético y autorización legal), el proceso articula el descubrimiento de puertos abiertos, la identificación precisa de versiones de servicios y componentes de terceros, la investigación de vulnerabilidades públicas catalogadas mediante identificadores CVE y la validación controlada del acceso obtenido. Comprender la diferencia arquitectónica entre comprometer un servicio de aplicación (como el panel administrativo de un gestor de contenidos) y obtener ejecución de comandos en el sistema anfitrión resulta esencial para dimensionar el alcance real de una intrusión.

Más allá de la ejecución instrumental, una prueba de penetración completa evidencia cómo múltiples debilidades operativas independientes se encadenan hasta comprometer la totalidad de la infraestructura. Un complemento web desactualizado permite secuestrar la sesión administrativa; los permisos excesivos de escritura sobre archivos ejecutables del servidor facilitan desplegar una consola inversa; el almacenamiento de credenciales y llaves criptográficas en texto plano dentro de archivos de configuración expone servicios internos con datos críticos; y la reutilización de una misma contraseña en la cuenta `root` transforma el acceso limitado de un usuario de servicio (`www-data`) en control absoluto del sistema. De este modo, cada hallazgo ofensivo se traduce directamente en un requisito concreto de endurecimiento defensivo.

## Desarrollo técnico y normativo

### Preparación del entorno aislado y arquitectura de red en contenedores

Toda práctica de intrusión debe ejecutarse exclusivamente sobre infraestructuras autorizadas o contenedores locales efímeros (como imágenes de práctica empaquetadas en `.tar` de DockerLabs), nunca sobre activos productivos o de terceros. Para mantener trazabilidad técnica durante la auditoría, el espacio de trabajo se segmenta por máquina evaluada y por fases operativas (`enumeracion/` y `explotacion/`).

Cuando se transfieren imágenes pesadas desde repositorios remotos inestables, el uso de herramientas de consola con reanudación de transferencia evita pérdidas de progreso frente a cortes de red. Una vez extraído el paquete, el despliegue levanta el contenedor sobre el puente virtual interno de Docker (`docker0`), asignando direcciones dentro del segmento privado `172.17.0.0/16` (habitualmente `172.17.0.1` para la máquina auditora anfitriona y `172.17.0.2` para el contenedor objetivo). En estaciones con arquitectura ARM que ejecutan imágenes compiladas para `x86_64`, resulta necesario importar la imagen en Docker forzando la emulación de plataforma `linux/amd64` para que todos los servicios levanten correctamente.

```bash
# Crear estructura ordenada de trabajo por fases
mkdir -p auditoria_web/{enumeracion,explotacion}
cd auditoria_web

# Descargar la imagen reanudando bytes previos si la conexión se interrumpe (-c)
wget -c "https://ejemplo-laboratorio.local/maquina.zip"

# Extraer el archivo comprimido y verificar el peso real del paquete .tar
unzip maquina.zip
du -sh bigwear.tar

# Desplegar el contenedor vulnerable (mantener esta terminal activa; Ctrl+C destruye la instancia)
sudo ./auto_deploy.sh bigwear.tar

# Identificar en otra terminal la dirección IP propia en la interfaz virtual docker0
ip a
```

### Reconocimiento de puertos y enumeración de servicios con Nmap

El reconocimiento activo de red con Nmap se divide en dos etapas diferenciadas para optimizar tiempos y reducir tráfico innecesario. La primera fase consiste en un barrido rápido de los 65 535 puertos TCP para localizar únicamente aquellos que responden como abiertos. La segunda fase aplica sondas de detección de versiones y scripts de reconocimiento por defecto (NSE) exclusivamente sobre los puertos descubiertos en el barrido inicial.

```bash
cd enumeracion

# Fase 1: barrido completo de puertos TCP abiertos con alta tasa de envío (requiere privilegios root)
sudo nmap -sS -Pn -n -vvv -p- --open --min-rate=5000 -oN primer_escaneo 172.17.0.2

# Fase 2: enumeración profunda de versiones y scripts NSE solo sobre los puertos detectados
sudo nmap -sCV -p80,3000,8000 -vvv -Pn -n --min-rate=5000 -oN segundo_escaneo 172.17.0.2
```

El significado técnico de los parámetros empleados en ambas fases se resume a continuación:

| Parámetro | Función técnica en la auditoría |
|---|---|
| `-sS` | Escaneo sigiloso TCP SYN (*half-open*): envía `SYN` y corta la negociación tras recibir `SYN/ACK`, sin completar el saludo de tres vías. |
| `-Pn` | Omite el descubrimiento previo por ICMP (*ping*), tratando al objetivo como activo y evitando bloqueos de firewall sobre paquetes echo. |
| `-n` | Desactiva la resolución inversa de DNS para acelerar la ejecución del barrido. |
| `-vvv` | Incrementa al máximo el nivel de verbosidad en consola para observar los hallazgos en tiempo real. |
| `-p-` / `-p80,3000,8000` | Evalúa el rango completo de puertos (`1-65535`) en la primera pasada, o acota el análisis a una lista separada por comas en la segunda. |
| `--open` | Filtra la salida para mostrar únicamente puertos en estado `open`, descartando cerrados o filtrados. |
| `--min-rate=5000` | Fuerza el envío de al menos 5000 paquetes por segundo para agilizar el barrido en redes locales de laboratorio. |
| `-sCV` | Combina la ejecución de scripts por defecto de Nmap (`-sC`) con la detección activa de versiones de servicios (`-sV`). |
| `-oN <archivo>` | Persiste el reporte legible en texto plano para documentación y trazabilidad. |

En el escenario auditado, la segunda fase expone una arquitectura multicapa distribuida en tres puertos:

- **Puerto 80/TCP:** servidor `Apache httpd 2.4.52 (Ubuntu)` ejecutando `WordPress 6.9.4` (con `/wp-admin/` listado en `robots.txt`).
- **Puerto 3000/TCP:** aplicación web de interfaz (*frontend*) construida con React (`create-react-app`).
- **Puerto 8000/TCP:** servicio `WSGIServer/0.2` sobre `CPython 3.10.12`, correspondiente a una API de *backend* en Python.

### Enumeración de WordPress y secuestro de sesión (CVE-2025-34077)

La inspección preliminar del puerto 80 mediante las herramientas de desarrollo del navegador (`F12`, pestaña `Network` y visualización del código fuente con `Ctrl+U`) confirma la versión exacta del gestor en la etiqueta `<meta name="generator" content="WordPress 6.9.4">` y permite observar las peticiones `POST` de autenticación. A continuación, la herramienta especializada **WPScan** automatiza la enumeración de cuentas de usuario registradas y de complementos (*plugins*) instalados:

```bash
# Enumerar usuarios válidos expuestos por el CMS (identifica el usuario 'admin')
wpscan --url http://172.17.0.2 --enumerate u

# Enumerar plugins instalados y contrastar sus versiones frente al catálogo público
wpscan --url http://172.17.0.2 --enumerate p
```

El reporte señala que el complemento **Pie Register** se ejecuta en la versión `3.7.1.4`, marcada como desactualizada. La correlación de esta versión en bases públicas de vulnerabilidades revela el identificador **CVE-2025-34077**, un fallo crítico de evasión de autenticación y secuestro de sesión (*Authentication Bypass / Session Hijacking*) en versiones iguales o inferiores a `3.7.1.4`. Mediante una petición `POST` especialmente construida hacia el punto de autenticación, un atacante no autenticado puede extraer encabezados `Set-Cookie` válidos pertenecientes al usuario con `user_id: 1` (`admin`).

```bash
cd ../explotacion

# Mover la prueba de concepto (PoC) desde el directorio del usuario no privilegiado (si la shell actual es root, ~ apunta a /root)
mv /home/kali/Downloads/CVE-2025-34077.py .

# Ejecutar el script contra la URL raíz del servicio para obtener las cookies de sesión del administrador
python3 CVE-2025-34077.py http://172.17.0.2
```

Una vez obtenidas las cookies de sesión de WordPress devueltas por la prueba de concepto, estas se inyectan manualmente en el navegador abriendo las herramientas de desarrollo (`Storage` -> `Cookies` -> `http://172.17.0.2`), creando los registros con su nombre exacto y valor asociado. Al recargar la ruta `/login/`, la aplicación valida las cookies activas y concede acceso directo al panel administrativo (`/wp-admin/`).

Adicionalmente, en instalaciones de WordPress resulta relevante evaluar el archivo nativo `wp-cron.php`, encargado de disparar tareas programadas (publicaciones diferidas, notificaciones y comprobaciones de actualización) en cada visita HTTP. Cuando no se desacopla hacia una tarea programada del sistema operativo ni se limita su tasa de peticiones, múltiples invocaciones concurrentes sobre `wp-cron.php` pueden agotar la CPU y la memoria del servidor, degradando la disponibilidad del portal.

### Transición del servicio web al sistema operativo mediante Reverse Shell

Obtener privilegios de administrador dentro de WordPress otorga control sobre la aplicación web, pero no equivale todavía a controlar el sistema operativo Linux donde reside el contenedor. Para cruzar esa frontera, se aprovecha la capacidad del panel administrativo de instalar complementos con acceso al sistema de archivos del servidor (por ejemplo, **WP File Manager**), lo que habilita la lectura y escritura directa sobre scripts ejecutables por el motor PHP, tales como `index.php`.

En la obtención de acceso remoto por consola existen dos arquitecturas de conexión con implicaciones opuestas frente a controles de red:

| Mecanismo | Dirección del flujo TCP | Comportamiento frente a controles perimetrales |
|---|---|---|
| **Bind Shell** | El objetivo abre un puerto local a la escucha y el auditor inicia la conexión entrante hacia él. | Altamente visible y propenso a ser bloqueado por reglas de firewall que restringen puertos de entrada desconocidos. |
| **Reverse Shell** | El auditor abre un puerto local de escucha y es el servidor objetivo quien inicia la conexión saliente hacia el auditor. | Genera menor fricción perimetral, dado que las políticas de salida suelen ser más permisivas que las de entrada. |

Empleando una plantilla estándar de *reverse shell* en PHP (como `php-reverse-shell` de PentestMonkey), se configuran las variables `$ip` (apuntando a la dirección `172.17.0.1` de la interfaz `docker0` del equipo auditor) y `$port` (por ejemplo, `5555`), sustituyendo o inyectando el código en un archivo PHP accesible por HTTP. Previamente se prepara **Netcat** en modo escucha y luego se invoca la URL del archivo modificado desde el navegador:

```bash
# Poner Netcat a la escucha (-l), en modo verboso (-v), sin resolución DNS (-n) sobre el puerto TCP especificado (-p)
nc -lvnp 5555
```

Al ejecutarse el script PHP en el servidor, la petición web queda en espera continua mientras Netcat recibe la conexión entrante desde `172.17.0.2` y entrega una sesión de consola bajo el contexto del servidor web:

```bash
# Verificar identidad y privilegios iniciales dentro del contenedor comprometido
whoami
# Salida esperada: www-data
id
# Salida esperada: uid=33(www-data) gid=33(www-data) groups=33(www-data)
```

### Post-explotación, exposición de secretos en el backend y escalada a root

El usuario `www-data` posee privilegios restringidos de servicio, por lo que la fase de post-explotación consiste en enumerar el sistema de archivos en busca de vectores de movimiento interno o elevación de privilegios (tarea que puede apoyarse en scripts automatizados como LinPEAS o realizarse de forma manual). La inspección de `/etc/passwd` y `/home` confirma la ausencia de usuarios interactivos estándar, mientras que la revisión del directorio `/opt` (destinado en Linux a paquetes y despliegues opcionales instalados manualmente) revela la ruta `/opt/bigwear/`, donde conviven los directorios `frontend/`, `backend/` y `media/`.

```bash
# Enumeración manual de usuarios del sistema y paquetes desplegados en /opt
cat /etc/passwd
ls -la /home
ls -la /opt/bigwear/backend

# Lectura del archivo de configuración principal del proyecto Django
cat /opt/bigwear/backend/settings.py
```

El análisis de `/opt/bigwear/backend/settings.py` expone múltiples fallas críticas de configuración de seguridad en el servicio Python/Django que opera sobre el puerto `8000`:

1. **Modo de depuración activo en ejecución (`DEBUG = True`):** al consultar una ruta inexistente en `http://172.17.0.2:8000/`, Django devuelve trazas detalladas con el mapa completo de rutas internas de la API (`api/auth/login/`, `api/auth/datos-bancarios/`, entre otras).
2. **Orígenes CORS permisivos y cifrado deshabilitado:** configuración abierta de orígenes cruzados y parámetro `DB_ENCRYPTION_ENABLED = False` junto a la clave `DB_ENCRYPTION_KEY` escrita en texto claro sobre una base `db.sqlite3`.
3. **Secretos y credenciales administrativas quemadas en código (*hardcoded*):** presencia literal de `SECRET_KEY`, `ADMIN_USERNAME` y `ADMIN_PASSWORD` legibles por cualquier proceso local con acceso de lectura, incluido `www-data`.

Al probar las credenciales descubiertas sobre la ruta administrativa `http://172.17.0.2:3000/admin` (que redirige hacia la consola de administración de Django en el puerto `8000`), se obtiene acceso total al panel de gestión de datos, dejando expuestos perfiles de clientes y registros bancarios almacenados.

Finalmente, para escalar privilegios en el sistema operativo, debe distinguirse entre `sudo` (que permite a usuarios incluidos en el grupo `sudoers` ejecutar comandos elevados validando su propia clave, ausente o no autorizado para `www-data`) y `su` (que cambia directamente hacia la cuenta `root` solicitando la contraseña del superusuario). Al comprobar la reutilización de la contraseña filtrada en `settings.py` mediante `su`, se logra la elevación completa a `root` y se estabiliza una terminal interactiva completa (PTY):

```bash
# Elevar privilegios autenticándose directamente contra la cuenta root con la credencial reutilizada
su root

# Confirmar el control total del sistema e IP del contenedor
whoami
id
hostname -I

# Estabilizar la consola interactiva asignando una pseudo-terminal Bash completa
script /dev/null -c /bin/bash
```

## Criterios prácticos y controles defensivos

- **Gestión estricta de actualizaciones en componentes de terceros:** mantener el núcleo del CMS, temas y complementos actualizados, eliminando extensiones sin uso o abandonadas para erradicar vectores con CVE públicos y pruebas de concepto disponibles.
- **Restricción de modificación de archivos desde la capa web:** deshabilitar la instalación y edición de plugins o código desde el panel administrativo en entornos productivos (por ejemplo, definiendo `DISALLOW_FILE_MODS` en `wp-config.php` y aplicando permisos de sistema de archivos donde `www-data` no pueda sobrescribir scripts PHP ejecutables).
- **Eliminación de secretos en código fuente y archivos de configuración:** nunca almacenar contraseñas administrativas, `SECRET_KEY` ni llaves de cifrado en texto plano dentro de `settings.py` o repositorios; inyectarlas mediante gestores de secretos o variables de entorno con permisos de lectura restringidos exclusivamente al propietario del servicio.
- **Endurecimiento de marcos de desarrollo en producción:** desactivar de forma obligatoria `DEBUG = False` en despliegues expuestos, restringir el acceso de red al panel administrativo de Django (`/admin/`) y habilitar el cifrado efectivo de datos financieros o sensibles en reposo.
- **Prohibición de reutilización de credenciales entre capas:** aislar estrictamente las contraseñas de aplicación respecto de las cuentas de administración del sistema operativo (`root`), impidiendo que la filtración de un archivo de configuración derive en el compromiso total del servidor.
- **Control de recursos sobre tareas programadas web y filtrado de salida:** sustituir la ejecución por visita de `wp-cron.php` (`DISABLE_WP_CRON`) por tareas controladas desde el `cron` del sistema operativo, y restringir mediante reglas de firewall de salida (*egress filtering*) las conexiones TCP arbitrarias iniciadas por el servidor web hacia puertos no autorizados.
