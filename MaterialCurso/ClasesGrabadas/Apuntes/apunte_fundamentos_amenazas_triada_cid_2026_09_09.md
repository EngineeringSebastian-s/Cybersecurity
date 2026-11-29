# Fundamentos de Ciberseguridad, Panorama de Amenazas y Tríada CID

- **Área temática:** Fundamentos, amenazas y riesgos
- **Fecha de referencia:** 2026-09-09
- **Conceptos y herramientas clave:** Ciberseguridad preventiva y reactiva, ciberdefensa, defensa en profundidad, ciberhigiene, APT, persistencia, ransomware, phishing, typosquatting, ciberterrorismo, ataques híbridos, tríada CID (confidencialidad, integridad y disponibilidad), funciones hash, DRP, infraestructuras críticas, SCADA, gestión de riesgos, ISO/IEC 27001, Ley 1581 de 2012.

## Síntesis conceptual

La ciberseguridad comprende el conjunto articulado de prácticas, procesos tecnológicos y estrategias organizacionales diseñados para proteger sistemas informáticos, redes, bases de datos y activos tanto digitales como físicos frente a daños, interrupciones o accesos no autorizados. Su propósito rector consiste en preservar de manera simultánea la confidencialidad, la integridad y la disponibilidad de la información (tríada CID), integrando controles preventivos desde la concepción y documentación del software con capacidades reactivas de gestión de incidentes y continuidad del negocio para alcanzar una verdadera resiliencia digital.

En el panorama contemporáneo, el ciberespacio constituye un dominio estratégico global con impacto directo sobre la economía, la estabilidad institucional y la seguridad nacional. La convergencia de actores estatales, grupos extremistas y organizaciones cibercriminales que despliegan amenazas persistentes avanzadas (APT), campañas de ingeniería social multicanal y ransomware contra sectores financieros e infraestructuras críticas exige pasar de una postura pasiva a esquemas permanentes de ciberdefensa, defensa en profundidad y gestión estructurada del riesgo.

## Desarrollo técnico

### 1. Alcance de la ciberseguridad, protección de la información y enfoques operativos

En la operación tecnológica moderna, la superficie que requiere protección trasciende el equipo terminal del usuario e involucra enrutadores, cortafuegos (*firewalls*), conmutadores, servidores de bases de datos, plataformas en la nube, enlaces de telecomunicaciones y dispositivos móviles. Dentro de este ecosistema, la **protección de la información** se define como el proceso continuo de resguardar los datos, ya sea en soporte digital o físico, contra cuatro riesgos primarios: acceso no autorizado, divulgación indebida, alteración no consentida y destrucción. En el ámbito jurídico y corporativo colombiano, este deber se vincula directamente con el régimen de protección de datos personales (Ley 1581 de 2012), los acuerdos contractuales de confidencialidad y el aseguramiento del código fuente y su documentación técnica desde la fase inicial de levantamiento de requerimientos.

La gestión operativa de la seguridad se divide según el momento de actuación respecto a la materialización de un incidente:

| Enfoque / Concepto | Propósito central | Momento de actuación | Mecanismos representativos e implicaciones |
|---|---|---|---|
| **Ciberseguridad preventiva** | Anticiparse al atacante reduciendo vulnerabilidades y cerrando vectores de exposición antes de un incidente. | Previo al incidente (diseño, despliegue y operación rutinaria). | Cifrado, controles de acceso, copias de seguridad aisladas, monitoreo de alertas tempranas, desarrollo seguro documentado y auditorías basadas en ISO/IEC 27001. |
| **Ciberseguridad reactiva** | Contener el daño, erradicar la intrusión, investigar causas y restaurar servicios cuando las barreras iniciales fueron superadas. | Posterior a la brecha (firewall vulnerado, base de datos comprometida o exfiltración). | Respuesta a incidentes, análisis forense digital, activación de planes de recuperación y contratación de especialistas de emergencia (mayor costo financiero y reputacional). |
| **Ciberhigiene** | Sostener hábitos seguros y mantenimiento disciplinado en usuarios, desarrolladores y administradores. | Transversal y diario (acompaña tanto la prevención como la reacción). | Respaldo fuera de la estación local, validación de enlaces, actualización de software y reporte oportuno de anomalías. |
| **Ciberdefensa** | Garantizar la continuidad ininterrumpida de las operaciones frente a ataques constantes (24/7, 365 días al año). | Continuo sobre activos de misión crítica y redes institucionales. | Defensa en profundidad (capas sucesivas de control), monitoreo activo y equipos internos entrenados periódicamente (cada tres a seis meses). |

Un aspecto crítico de la operación preventiva radica en la gestión rigurosa de eventos aparentemente menores en el perímetro. En entornos corporativos donde el intercambio de paquetes ocurre habitualmente con un conjunto conocido de direcciones IP de proveedores y sedes, la recepción de tráfico o intentos de conexión desde una IP no reconocida genera alertas tempranas en el firewall o en el enrutador. Descartar o cerrar dichas alertas sin escalamiento técnico permite que el atacante consolide el acceso a través del equipo expuesto; cuando el incidente escala y se ejecuta una auditoría de informática forense, la trazabilidad de red vincula el punto de entrada y las alertas omitidas directamente con la estación y el responsable que las ignoró.

### 2. Taxonomía de amenazas emergentes y actores maliciosos

Los actores de amenaza operan de forma permanente buscando la ruta de menor resistencia en las capas defensivas de las organizaciones. Las principales categorías de ataque analizadas comprenden:

| Amenaza | Actor típico | Mecanismo técnico de operación | Impacto principal |
|---|---|---|---|
| **APT (Amenaza Persistente Avanzada)** | Grupos patrocinados por Estados o crimen organizado transnacional con alta financiación. | Intrusión dirigida y sigilosa que establece **persistencia** prolongada sin interrumpir el servicio, estudiando la arquitectura interna y los mecanismos de defensa. | Robo de secretos de Estado o propiedad industrial, y posicionamiento previo para inhabilitar infraestructuras críticas en el momento elegido. |
| **Ransomware** | Grupos cibercriminales orientados a la extorsión financiera. | Malware que cifra masivamente archivos operativos y ofimáticos (`.txt`, `.doc`, `.xls`, `.ppt`), renombra sus extensiones a formatos ilegibles y despliega temporizadores de cobro en pantalla. | Parálisis operativa total y exigencia de rescate en criptomonedas (Bitcoin, Ethereum) fragmentado en múltiples billeteras (*wallets*) sobre blockchain para impedir el rastreo del flujo monetario. |
| **Phishing e ingeniería social** | Ciberdelincuentes oportunistas y campañas dirigidas contra usuarios y personal técnico. | Engaño multicanal (correo electrónico, SMS, mensajería instantánea y redes sociales) mediante falsas deudas, premios o trámites PQR, enlaces ocultos tras imágenes y clonación de portales con *typosquatting*. | Captura de credenciales bancarias y corporativas, robo de datos de tarjetas y toma de control de dispositivos. |
| **Ciberterrorismo y ataques híbridos** | Actores estatales, paraestatales o grupos extremistas. | Ofensivas orientadas a causar conmoción o colapsar servicios esenciales (energía, salud, transporte, telecomunicaciones), combinando sabotaje físico con ataques cibernéticos simultáneos. | Desestabilización económica y social a escala municipal, regional o nacional (incluyendo escenarios de desconexión masiva de red). |

En el caso del **phishing**, incluso perfiles con formación informática resultan vulnerables cuando media distracción o urgencia operativa. Una técnica recurrente es la alteración mínima de un solo carácter visualmente similar en el nombre de dominio (*typosquatting*, como sustituir una `m` por una `n` en la URL de una entidad bancaria) acompañada de una interfaz idéntica a la legítima, o el envío de galerías multimedia donde uno de los archivos encadena la carga maliciosa al interactuar con él. Por su parte, frente a un incidente severo de **ransomware** sin respaldos íntegros y desconectados, las organizaciones públicas y privadas quedan expuestas a la disyuntiva entre asumir pérdidas millonarias reconstruyendo sistemas e históricos desde cero o enfrentar la extorsión sin garantía real de restitución.

### 3. Principios fundamentales: la tríada CID y casos de referencia

Toda arquitectura de seguridad de la información evalúa la eficacia de sus controles frente a tres propiedades interdependientes conocidas como la **tríada CID**:

1. **Confidencialidad:** garantiza que la información sensible (datos financieros, historias clínicas, registros académicos, código propietario) sea accesible exclusivamente para personas, procesos o sistemas que cuenten con autorización explícita.
   - *Implementación de referencia:* plataformas tecnológicas como Google protegen el correo electrónico combinando cifrado de las comunicaciones con **autenticación multifactor (MFA)**. Ante un intento de inicio de sesión desde un entorno no habitual, aunque un tercero posea la contraseña, el sistema bloquea el acceso hasta validar la identidad mediante un segundo factor en el dispositivo móvil registrado (confirmación interactiva o ingreso de código numérico dinámico).
2. **Integridad:** asegura la precisión, consistencia y confiabilidad de los datos a lo largo de todo su ciclo de vida, impidiendo que sean alterados, manipulados o destruidos sin autorización.
   - *Implementación de referencia:* instituciones financieras globales como JPMorgan Chase, al igual que las arquitecturas de cadena de bloques (*blockchain*), aplican algoritmos criptográficos de **hash** sobre cada operación transaccional. La función hash genera una cadena alfanumérica única de verificación; cualquier alteración mínima en los datos de origen produce un resumen completamente distinto, garantizando la detección de manipulaciones y respaldando la inmutabilidad del registro.
3. **Disponibilidad:** garantiza que los sistemas, aplicaciones y bases de datos permanezcan operativos y accesibles sin interrupciones ni demoras para los usuarios autorizados en el momento en que los requieran.
   - *Implementación de referencia:* proveedores de nube como Amazon Web Services (AWS) sostienen alta disponibilidad mediante centros de datos redundantes distribuidos geográficamente. Si una instalación sufre una caída física o un ataque focalizado, el enrutamiento automatizado redirige de inmediato el tráfico hacia otro centro de datos activo sin interrumpir el servicio al usuario final, complementándose con **planes de recuperación ante desastres (DRP)** y **copias de seguridad (*backups*)** periódicas.

### 4. El ciberespacio como dominio estratégico e infraestructuras críticas

El ciberespacio opera como un entorno virtual global formado por la interconexión de redes digitales y sistemas de control cuya afectación repercute directamente en el mundo físico. En este plano convergen tres dimensiones de seguridad de Estado:

- **Guerra cibernética:** empleo de ciberataques por parte de un Estado o grupo financiado para desestabilizar la capacidad operativa, económica o militar de otro país.
- **Ciberespionaje:** operaciones encubiertas de inteligencia orientadas a recopilar información clasificada gubernamental, militar, diplomática o industrial.
- **Ciberseguridad nacional y protección de infraestructuras críticas:** defensa de aquellos sistemas que suministran bienes y servicios vitales para la población, tales como centrales hidroeléctricas y embalses (donde el recurso hídrico abastece el consumo humano e impulsa las turbinas de generación eléctrica), subestaciones de energía, oleoductos, redes de salud, transporte y telecomunicaciones.

En el sector industrial y energético, fabricantes como Siemens proveen sistemas de control y adquisición de datos (**SCADA**, *Supervisory Control and Data Acquisition*) encargados de supervisar y operar procesos físicos críticos. La vulneración de un entorno SCADA puede interrumpir el suministro eléctrico o hídrico de regiones enteras y paralizar el aparato productivo y financiero dependiente de la conectividad.

En el contexto global y colombiano, la **gestión de riesgos cibernéticos** constituye el proceso sistemático mediante el cual las organizaciones identifican activos, evalúan amenazas y vulnerabilidades y despliegan planes de mitigación sobre un marco formal de riesgos. En Colombia, la Comisión Nacional de Ciberseguridad orienta las políticas de protección prioritaria hacia los tres sectores que sostienen la operación económica nacional: **banca, energía y telecomunicaciones**, mientras que entidades rectoras como el Banco de la República implementan controles estrictos de ciberseguridad para resguardar la infraestructura financiera y las transacciones electrónicas del país.

## Criterios prácticos y controles defensivos

- **Escalamiento inmediato de alertas perimetrales:** nunca descartar avisos de firewall o enrutadores sobre tráfico proveniente de direcciones IP desconocidas; reportar y documentar toda anomalía evita convertirse en vector de intrusión y objeto de investigación forense.
- **Seguridad y documentación desde el diseño:** integrar controles de confidencialidad y documentar la arquitectura del software desde el levantamiento de requerimientos, alineándose con estándares de auditoría como ISO/IEC 27001.
- **Política de cero datos críticos exclusivos en terminales:** prohibir el resguardo único de activos corporativos en portátiles o estaciones de uso diario; automatizar copias de seguridad externas y mantener planes DRP verificables frente a ransomware o fallas físicas.
- **Defensa activa frente a ingeniería social:** inspeccionar carácter por carácter los dominios web antes de ingresar credenciales para detectar *typosquatting*, desconfiar de enlaces recibidos por SMS o mensajería instantánea y activar MFA en todas las cuentas institucionales y financieras.
- **Capacitación periódica e inversión preventiva:** entrenar a los equipos técnicos y operativos en ciclos regulares de tres a seis meses y priorizar el presupuesto en prevención por encima del costo exponencial de una recuperación reactiva.
