# Virtualización de Kali Linux, Administración de Terminal y Permisos en Sistemas UNIX/Linux

- **Área temática:** Herramientas y entorno Linux
- **Fecha de referencia:** 2026-09-23
- **Conceptos y herramientas clave:** VirtualBox, VMware, virtualización por hardware (BIOS/UEFI), Kali Linux (archivos `.vbox` y `.vdi`), árbol de directorios Linux, códigos de salida (`$?`), redirecciones (`>`, `>>`, `&>`) y tuberías (`|`), inspección de red y procesos (`ss`, `ps`), elevación de privilegios (`sudo`, `root`), permisos octales y simbólicos (`chmod`).
- **Práctica relacionada:** [ExplotacionServicios](../../../ExplotacionServicios/)

## Síntesis conceptual

Kali Linux es una distribución especializada basada en Debian diseñada para auditoría de seguridad, análisis forense y pruebas de penetración (*pentesting*). Debido a su modelo de actualización continua (*rolling release*) y a la gran cantidad de herramientas y bibliotecas preinstaladas, su despliegue estándar en ingeniería de ciberseguridad se realiza sobre máquinas virtuales aisladas mediante hipervisores de tipo 2 (como Oracle VirtualBox o VMware Workstation) en lugar de instalarla como sistema operativo principal, lo que previene fallos de arranque en el equipo anfitrión, facilita la asignación acotada de recursos y permite aislar el laboratorio de red.

En el ejercicio técnico de la seguridad ofensiva y defensiva, la interfaz gráfica pasa a un plano secundario frente al control directo de la consola de comandos. Dominar el árbol jerárquico de archivos de Linux, la interpretación de códigos de salida del kernel, el encadenamiento de flujos estándar mediante redirecciones y tuberías, la auditoría local de sockets y procesos activos, la administración del superusuario (`root`) y el sistema discrecional de permisos en notación octal y simbólica constituye el cimiento operativo indispensable antes de abordar cualquier fase de reconocimiento o explotación.

## Desarrollo técnico

### 1. Arquitectura de virtualización y puesta en marcha de Kali Linux

El despliegue mediante imágenes preconstruidas (*Pre-built Virtual Machines*) agiliza la preparación del laboratorio evitando la instalación manual desde imagen ISO. Para garantizar una ejecución estable en el hipervisor (VirtualBox, VMware, Hyper-V o QEMU) se deben verificar cuatro aspectos técnicos:

1. **Prerrequisitos del sistema anfitrión:**
   - **Virtualización asistida por hardware (Intel VT-x / AMD-V):** debe encontrarse habilitada en el firmware BIOS/UEFI del computador; en sistemas Windows se comprueba desde el *Administrador de tareas* en la pestaña *Rendimiento -> CPU -> Virtualización: Habilitado* (si está desactivada, el hipervisor permite configurar la máquina pero impide su arranque).
   - **Bibliotecas y controladores en Windows:** versiones recientes de Oracle VirtualBox requieren las bibliotecas *Microsoft Visual C++ Redistributable* instaladas en el sistema anfitrión e instalan controladores virtuales de puente/NAT (lo que provoca una breve reconexión de la interfaz de red durante la instalación) y soporte USB.
2. **Estructura de la máquina virtual importada:** al descomprimir el paquete oficial `.7z` (mediante herramientas como 7-Zip) se obtienen dos archivos acoplados que deben conservarse en una carpeta definitiva sin moverse posteriormente:
   - **Archivo `.vbox`:** descriptor en formato XML que almacena la topología de hardware virtual y la ruta exacta hacia el disco.
   - **Archivo `.vdi` (*Virtual Disk Image*):** archivo contenedor del almacenamiento virtual del sistema invitado.
3. **Dimensionamiento de recursos:** para un entorno fluido con escritorio ligero XFCE se recomiendan **4 GB de memoria RAM** (`4096 MB`), **4 núcleos de CPU** (sin exceder el umbral seguro del procesador físico) y un disco virtual de **80 GB con asignación dinámica**, el cual crece bajo demanda ocupando en el disco físico únicamente el espacio realmente utilizado por el sistema invitado (aproximadamente 15 GB iniciales).
4. **Acceso inicial y configuración de entorno:** tras el cargador de arranque **GRUB**, las imágenes oficiales emplean por defecto el usuario `kali` y la contraseña `kali`, ajustando automáticamente la resolución de pantalla gracias a los controladores de invitado preinstalados. Para evitar discrepancias de símbolos en consola (`|`, `>`, `~`, `-`), se configura la disposición de teclado en *Settings -> Keyboard -> Layout*, añadiendo *Spanish (Latin American)* y eliminando el perfil predeterminado en inglés. La terminal se invoca con `Ctrl+Alt+T` y permite dividir paneles en una misma ventana mediante `Ctrl+Shift+R` (división horizontal) o `Ctrl+Shift+D` (división vertical).

### 2. Árbol de directorios, navegación e inspección de archivos

A diferencia de los sistemas Windows organizados por letras de unidad (`C:\`), Linux estructura todo el almacenamiento montado bajo un único directorio raíz (`/`). Las carpetas personales de los usuarios sin privilegios residen dentro de `/home/<usuario>` (por ejemplo, `/home/kali`, equivalente funcional de `C:\Users\<usuario>`), representadas también por la variable de entorno `$HOME` o su abreviatura mediante virgulilla (`~`).

```bash
pwd                      # Imprimir la ruta absoluta del directorio de trabajo actual (Print Working Directory)
ls                       # Listar archivos y carpetas visibles en el directorio actual
cd .                     # Permanecer en el directorio actual ('.' referencia al directorio presente)
cd ..                    # Subir un nivel hacia el directorio padre ('..' referencia al nivel superior)
cd /                     # Desplazarse a la raíz absoluta del sistema de archivos
cd ~                     # Retornar directamente al directorio personal del usuario (/home/kali)
cd -                     # Alternar de inmediato al directorio de trabajo inmediatamente anterior
echo ~                   # Imprimir en pantalla la ruta expandida de la virgulilla
echo $HOME               # Consultar el valor almacenado en la variable de entorno HOME
mkdir --help             # Mostrar la documentación rápida de opciones de un comando (-h o --help)
mkdir -p prueba/prueba_2 # Crear directorios anidados creando automáticamente los padres inexistentes (-p)
clear                    # Limpiar visualmente la pantalla de la terminal sin borrar el historial
```

Para acelerar el trabajo en consola y manipular archivos con precisión se emplean expansiones de historial y utilidades de verificación de contenido:

```bash
history                  # Listar el registro numerado de todos los comandos ejecutados en la sesión
!!                       # Repetir exactamente el último comando completo ejecutado
file !$                  # Reutilizar solo el último argumento del comando previo ('!$') y evaluar su tipo
mv reporte reporte.pdf   # Mover un archivo de ruta o renombrarlo en el mismo directorio
file reporte.pdf         # Detectar el formato real por cabeceras internas (ej. sigue reportando 'ASCII text')
rm archivo_temporal      # Eliminar de forma definitiva un archivo (Remove)
```

Un principio esencial en sistemas UNIX/Linux es que **la extensión del nombre no define la naturaleza del archivo**: renombrar un documento de texto plano a `.pdf` mediante `mv` no altera su estructura binaria; el comando `file` analiza su contenido interno (*magic numbers*) y revela su tipo real independientemente del nombre asignado.

### 3. Códigos de salida, flujos estándar, redirecciones y tuberías

Dado que el kernel de Linux y sus utilidades base siguen las convenciones del lenguaje C (donde la función principal `int main()` retorna un entero al finalizar), cada comando ejecutado devuelve un **código de estado de salida (*exit status*)** almacenable y consultable en la variable especial `$?`:

- **`0`:** indica ejecución exitosa sin errores (por ejemplo, ejecutar `ls` sobre un directorio existente pero vacío no muestra texto en pantalla, mas finaliza correctamente y retorna `0`).
- **Distinto de `0` (`1` a `255`):** indica una condición específica de fallo; por ejemplo, `127` señala que el comando escrito no fue encontrado, mientras valores como `1` o `2` reflejan errores generales, denegación de permisos o sintaxis inválida.

El intérprete de comandos separa la **salida estándar exitosa (`stdout`)** de la **salida estándar de error (`stderr`)**, permitiendo redirigirlas hacia archivos de reporte o encadenarlas hacia paginadores (`cat`, `more`, `less`):

| Operador / Comando | Función técnica | Comportamiento sobre datos y errores |
|---|---|---|
| `comando > archivo` | Redirección simple de `stdout` | Crea el archivo o **sobrescribe** por completo su contenido previo con la salida exitosa; no captura errores (`stderr`). |
| `comando >> archivo` | Redirección acumulativa (*append*) | Agrega la nueva salida exitosa al final del archivo conservando intacto el contenido existente. |
| `comando &> archivo` | Redirección combinada (`stdout` + `stderr`) | Captura en el archivo tanto los resultados exitosos como los mensajes de error generados por comandos fallidos. |
| `comando1 \| comando2` | Tubería (*pipe*) | Conecta la salida estándar de `comando1` directamente como entrada estándar de `comando2` sin crear archivos intermedios. |
| `cat` / `more` / `less` | Visualizadores de texto en consola | `cat` vuelca todo el archivo de golpe; `more` avanza con `Enter`; `less` permite desplazamiento bidireccional (`j` baja, `k` sube), búsqueda con `/` y cierre con `q`. |

```bash
hostname > mi_nombre              # Guardar el nombre de red del equipo sobrescribiendo 'mi_nombre'
echo $?                           # Verificar éxito de la operación anterior (imprime 0)
ifconfig >> mi_nombre             # Anexar configuración de interfaces al mismo archivo sin borrar lo previo
comando_inexistente &> errores    # Registrar el mensaje de fallo (código 127) dentro del archivo 'errores'
ls /etc | less                    # Enviar listado extenso por tubería al paginador interactivo 'less'
```

### 4. Auditoría local de conexiones de red, procesos y privilegios

En distribuciones Linux modernas, herramientas clásicas sin mantenimiento activo como `netstat` e `ifconfig` han sido relevadas por la suite `iproute2` (`ss` e `ip a`). Para auditar servicios locales expuestos y procesos en ejecución, así como gestionar sesiones administrativas, se emplean los siguientes comandos:

```bash
# Inspección de conexiones y sockets con 'ss' (Socket Statistics):
# -t: TCP | -u: UDP | -l: puertos en escucha (listening) | -p: mostrar proceso/PID | -n: numérico sin resolver DNS
ss -tulpn
ss -tulpn > reporte_conexiones    # Exportar puertos abiertos y procesos asociados a un archivo de evidencia

# Inspección global de procesos activos en el sistema (usuario, PID, %CPU, %MEM, TTY y ruta del binario):
ps aux
ps aux > procesos_abiertos

# Identidad actual y escalamiento administrativo al superusuario 'root':
whoami                            # Consultar el usuario efectivo de la sesión actual (ej. 'kali')
sudo su                           # Elevar la terminal interactiva a superusuario (el prompt cambia de '$' a '#')
whoami                            # Confirmar privilegios máximos ('root')
exit                              # Cerrar la sesión de root y regresar al usuario estándar (atajo equivalente: Ctrl+D)
```

### 5. Modelo discrecional de permisos en Linux y comando `chmod`

Al ejecutar `ls -l`, la primera columna muestra una cadena de **10 caracteres** que describe el tipo de elemento y su matriz de control de acceso discrecional:

```text
- rwx r-x r--
|  |   |   |
|  |   |   +-- Otros (o - others): resto de cuentas del sistema (lectura)
|  |   +------ Grupo (g - group): miembros del grupo asignado al archivo (lectura y ejecución)
|  +---------- Propietario (u - user): dueño creador/asignado del archivo (lectura, escritura y ejecución)
+------------- Tipo de elemento: '-' archivo regular | 'd' directorio
```

El comando `chmod` (*change mode*) modifica estos atributos mediante dos sintaxis:

1. **Notación octal (absoluta):** cada permiso posee un peso binario fijo que se suma dentro de cada trío (`lectura r = 4`, `escritura w = 2`, `ejecución x = 1`, `sin permiso - = 0`), reescribiendo simultáneamente los permisos de propietario, grupo y otros:

| Valor octal | Representación simbólica | Permisos efectivos resultantes |
|---|---|---|
| `0` | `---` | Ningún permiso (si se aplica `000`, ni siquiera el propietario no-root puede leer el archivo). |
| `1` | `--x` | Únicamente ejecución (ejecutable como binario/script, pero sin lectura de código). |
| `2` | `-w-` | Únicamente escritura. |
| `3` (`2+1`) | `-wx` | Escritura y ejecución combinadas. |
| `4` | `r--` | Únicamente lectura (impide sobrescribir con `>`). |
| `5` (`4+1`) | `r-x` | Lectura y ejecución (habitual para grupos/otros en scripts y directorios). |
| `6` (`4+2`) | `rw-` | Lectura y escritura sin ejecución (estándar en archivos de datos o texto). |
| `7` (`4+2+1`) | `rwx` | Control total: lectura, escritura y ejecución. |

2. **Notación simbólica (relativa):** añade (`+`) o retira (`-`) permisos puntuales sobre una categoría específica (`u`, `g`, `o` o general) sin alterar el resto de bits existentes:

```bash
ls -l procesos_abiertos           # Revisar permisos vigentes, propietario y grupo
chmod 000 procesos_abiertos       # Revocar todo acceso (cat devuelve 'Permission denied' al usuario normal)
chmod 400 procesos_abiertos       # Conceder exclusivamente lectura al propietario (r--------)
chmod 754 script_auditoria.sh     # Asignar rwx al dueño (7), r-x al grupo (5) y r-- a otros (4)
chmod g+x procesos_abiertos       # Agregar permiso de ejecución únicamente al grupo sin tocar lo demás
chmod +x herramienta.sh           # Habilitar ejecución para todas las categorías (propietario, grupo y otros)
```

El superusuario `root` posee autoridad jerárquica sobre el kernel para alterar permisos o acceder a recursos incluso cuando el propietario regular ha perdido todo acceso sobre su propio archivo.

## Criterios prácticos y controles defensivos

- **Endurecimiento inmediato de máquinas virtuales de auditoría:** sustituir la contraseña predeterminada (`kali`) en entornos conectados a redes compartidas, conservar inmóviles los archivos `.vbox`/`.vdi` en almacenamiento seguro y operar preferentemente bajo red virtual NAT.
- **Uso acotado de privilegios de superusuario:** evitar trabajar de forma permanente en consolas `root` (`#`) para prevenir borrados o cambios destructivos accidentales con `rm` o `chmod`; elevar privilegios únicamente cuando la tarea lo requiera y cerrar la sesión con `exit` o `Ctrl+D`.
- **Rechazo a permisos abiertos indiscriminados (`777`):** aplicar el principio de mínimo privilegio a nivel de sistema de archivos (`600` o `640` para reportes y configuraciones sensibles; `750` o `755` únicamente cuando se requiera ejecución legítima).
- **Verificación de tipo de archivo por cabeceras:** inspeccionar todo archivo descargado o sospechoso con `file` antes de procesarlo, sin asumir jamás su formato a partir de la extensión del nombre.
- **Monitoreo base mediante utilidades nativas:** auditar periódicamente servidores Linux ejecutando `ss -tulpn` y `ps aux` para detectar puertos en escucha no autorizados o procesos anómalos asociados a compromisos activos.
