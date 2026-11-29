# Control de Acceso, Criptografía Aplicada, MFA y Gestión de Riesgos

- **Área temática:** Fundamentos, amenazas y riesgos
- **Fecha de referencia:** 2026-09-11
- **Conceptos y herramientas clave:** Tríada CID, control de acceso, principio de mínimo privilegio, RBAC, ABAC, cifrado en reposo y en tránsito, AES, criptografía simétrica y asimétrica, TLS, certificados y firmas digitales, MFA, TOTP, biometría, hashing, control de versiones, redundancia, DRP, NIST, ISO/IEC 27001, ISO/IEC 27002, COBIT.

## Síntesis conceptual

La materialización técnica de la tríada de confidencialidad, integridad y disponibilidad (CID) exige traducir los principios generales de seguridad en controles verificables sobre identidades, datos e infraestructura. La confidencialidad se instrumenta mediante esquemas formales de control de acceso regidos por el principio de mínimo privilegio (modelos RBAC y ABAC), algoritmos criptográficos simétricos y asimétricos que resguardan la información tanto en reposo como en tránsito, y mecanismos de autenticación multifactor (MFA) que eliminan la dependencia exclusiva de contraseñas; en paralelo, la integridad y la disponibilidad se sostienen con funciones de *hashing*, control estricto de versiones, redundancia geográfica, copias de seguridad y planes de recuperación ante desastres (DRP).

En el plano estratégico, la ausencia temporal de incidentes en una organización no implica ausencia de riesgo: los actores maliciosos contemporáneos automatizan el reconocimiento mediante múltiples agentes y seleccionan sus objetivos según las brechas defensivas detectadas, el valor de los datos almacenados y la capacidad financiera de la víctima. Por ello, la gestión de riesgos cibernéticos no pretende extinguir las amenazas, sino identificarlas, evaluarlas y mitigarlas de manera continua bajo marcos normativos internacionales como NIST, ISO/IEC 27001, ISO/IEC 27002 y COBIT.

## Desarrollo técnico

### 1. Confidencialidad y arquitectura del control de acceso

La **confidencialidad** establece que la información sensible (datos personales de terceros, registros financieros y propiedad intelectual) solo puede ser consultada o procesada por individuos o sistemas con autorización explícita, independientemente del tamaño de la organización (desde microempresas de hasta 15 empleados y pymes de hasta cientos de trabajadores, hasta corporaciones multinacionales). Reflejando la segregación funcional del organigrama institucional, el **control de acceso** parametriza las restricciones respondiendo tres preguntas obligatorias en cada solicitud:

1. **¿Quién? (Sujeto e identidad):** quién es el usuario o servicio solicitante, qué credenciales presenta y qué rol contractual ocupa.
2. **¿A qué? (Objeto o recurso):** sobre qué activo específico (cuenta, base de datos, código fuente, servidor) intenta interactuar.
3. **¿Qué puede hacer? (Acción o permiso):** qué operaciones concretas (lectura, registro, modificación, administración) le están autorizadas sobre dicho recurso.

En una entidad bancaria, esta segregación se traduce en permisos estrictamente acotados:

| Usuario (¿Quién?) | Recurso asignado (¿A qué?) | Permiso otorgado (¿Qué puede hacer?) | Restricción de seguridad asociada |
|---|---|---|---|
| **Cliente** | Cuenta propia (ahorros, corriente, nómina o crédito) | Consultar saldos y extractos; ejecutar operaciones autenticadas | Sin visibilidad sobre cuentas de terceros ni parámetros internos. |
| **Cajero** | Sistema transaccional de ventanilla | Registrar operaciones solicitadas (con validación de clave dinámica del cliente en montos altos) | Sin acceso masivo a bases de datos históricas ni administración de servidores. |
| **Analista** | Cartera e información financiera asignada | Consultar registros para seguimiento y análisis operativo | Estación corporativa restringida por red/IP sin navegación abierta ni modificación de infraestructura. |
| **Administrador** | Infraestructura tecnológica y servidores | Administrar plataformas, disponibilidad y configuraciones técnicas | No posee acceso automático a la información financiera confidencial de los clientes. |

Esta separación obedece al **principio de mínimo privilegio (*Least Privilege*)**, según el cual todo usuario, proceso o visitante temporal (cuyo acceso físico y lógico expira al cumplirse la ventana horaria autorizada y permanece sujeto a supervisión y monitoreo) debe disponer únicamente de los permisos indispensables para cumplir su función. Limitar privilegios contiene drásticamente el daño derivado del robo de credenciales, infecciones de malware, amenazas internas o errores humanos. Para escalar esta gestión en las organizaciones se emplean dos modelos principales:

| Modelo | Criterio de decisión | Funcionamiento y casos de aplicación |
|---|---|---|
| **RBAC (*Role-Based Access Control*)** | Rol organizacional | Los permisos se agrupan por cargo o función (por ejemplo, *analista de crédito* con acceso a solicitudes y soportes documentales). Simplifica la administración en organizaciones grandes con alta rotación o múltiples dependencias. |
| **ABAC (*Attribute-Based Access Control*)** | Atributos dinámicos y contextuales | Evalúa múltiples variables en tiempo real: identidad del usuario, ubicación geográfica, tipo e identificador del dispositivo corporativo, horario laboral y nivel de riesgo. Permite exigir validaciones adicionales o denegar el acceso cuando un empleado intenta conectarse desde un equipo desconocido o fuera de su red autorizada. |

### 2. Cifrado de datos: estados de la información y esquemas criptográficos

El **cifrado de datos** es el mecanismo criptográfico que transforma información legible (*texto claro*) en información codificada (*texto cifrado*) mediante un algoritmo matemático y una clave, garantizando que los datos resulten incomprensibles para cualquier tercero no autorizado incluso si logra interceptar el canal o sustraer el medio de almacenamiento. Su aplicación se clasifica primero según el estado operativo del dato:

- **Cifrado de datos en reposo (*Data at Rest*):** protege la información almacenada de forma persistente en bases de datos locales o en la nube, discos duros magnéticos y de estado sólido, volúmenes virtuales, servidores de primer y segundo nivel, copias de seguridad digitales y cintas magnéticas empresariales de respaldo masivo.
- **Cifrado de datos en tránsito (*Data in Transit*):** protege los paquetes mientras circulan por redes internas o públicas mediante protocolos criptográficos de red, siendo **TLS (*Transport Layer Security*)** el estándar fundamental, complementado en escenarios de alta sensibilidad con plataformas de correo cifrado de extremo a extremo que exigen códigos específicos de descifrado en el receptor.

Desde el punto de vista algorítmico, la criptografía moderna combina dos esquemas complementarios:

| Esquema criptográfico | Gestión de claves | Rendimiento y fortaleza operativa | Algoritmos y usos principales |
|---|---|---|---|
| **Cifrado simétrico** | Emplea una **misma clave secreta** tanto para cifrar en el origen como para descifrar en el destino. | Muy alta velocidad y eficiencia computacional; idóneo para cifrar grandes volúmenes de datos. Exige un canal seguro previo para compartir la clave. | **AES (*Advanced Encryption Standard*)**; cifrado de discos, bases de datos, respaldos y flujo de datos de sesión en TLS. |
| **Cifrado asimétrico** | Emplea un **par de claves matemáticamente vinculadas**: una **clave pública** distribuible y una **clave privada** bajo custodia exclusiva del propietario. | Mayor costo computacional; resuelve la distribución segura de secretos y la verificación de identidad sin exponer la clave privada. | Establecimiento e intercambio de claves en **TLS**, **certificados digitales**, **firmas digitales** y mensajería segura. |

### 3. Autenticación Multifactor (MFA)

La **autenticación multifactor (MFA)** parte de la premisa de que una contraseña aislada es insuficiente para resguardar sistemas críticos frente a filtraciones, fuerza bruta o ingeniería social. Por ello exige verificar la identidad del usuario combinando **dos o más factores independientes** pertenecientes a categorías distintas:

1. **Algo que el usuario sabe (factor de conocimiento):** contraseñas, códigos PIN o respuestas secretas.
2. **Algo que el usuario tiene (factor de posesión):** teléfono móvil que recibe confirmaciones interactivas en aplicaciones oficiales, *tokens* físicos dedicados, llaves físicas de seguridad o aplicaciones autenticadoras como *Google Authenticator* que generan códigos temporales de seis dígitos (**TOTP**) con rotación cada 30 o 60 segundos (estándar indispensable en billeteras de criptoactivos y plataformas financieras).
3. **Algo que el usuario es (factor de inherencia o biométrico):** rasgos físicos únicos como el reconocimiento facial dinámico o la lectura secuencial y aleatoria de múltiples huellas dactilares específicas (índice, anular, pulgar de ambas manos), utilizada en la firma remota de actos administrativos jurídicos de alto impacto y en sistemas regulatorios de validación presencial contra suplantación.

### 4. Integridad y disponibilidad operativa

Los dos pilares restantes de la tríada CID aseguran que la información protegida conserve su exactitud y permanezca alcanzable para la operación del negocio:

- **Mecanismos de integridad:** garantizan precisión, consistencia y ausencia de manipulación no autorizada durante todo el ciclo de vida del dato.
  - **Funciones de *hashing*:** algoritmos unidireccionales empleados para verificar contraseñas almacenadas, comprobar que un archivo no fue modificado y asegurar la **inmutabilidad** de transferencias electrónicas (como aplica JPMorgan Chase en cada transacción internacional para detectar cualquier alteración de paquetes en tránsito).
  - **Control de versiones:** asegura que en flujos de trabajo colaborativos e interdepartamentales únicamente se consuman y desplieguen versiones íntegras, trazables y formalmente aprobadas de documentos o artefactos de software.
- **Mecanismos de disponibilidad:** aseguran acceso continuo, oportuno y sin degradación para los usuarios autorizados.
  - **Redundancia:** duplicación de recursos críticos (servidores, sistemas de almacenamiento, enlaces de red y centros de datos globales como los de AWS, capaces de conmutar automáticamente el tráfico hacia la región activa más cercana ante la caída de una sede o ciudad).
  - **Copias de seguridad periódicas (*backups*):** respaldos programados y verificados para restaurar datos ante corrupción lógica, ransomware o daño físico.
  - **Plan de Recuperación ante Desastres (DRP, *Disaster Recovery Plan*):** estrategias técnicas y organizacionales para sostener o restituir la continuidad de servicios esenciales (banca, salud, telecomunicaciones) frente a catástrofes naturales o fallas regionales severas que inhabilitan la infraestructura primaria.

### 5. Dominio estratégico del ciberespacio y marcos de gestión de riesgos

La interconexión tecnológica global convierte al ciberespacio en escenario permanente de **guerra cibernética** (ataques contra redes eléctricas, logística marítima o activos militares para desestabilizar naciones), **ciberespionaje** (recolección encubierta de información estratégica gubernamental o corporativa, acentuada en regiones con alta dependencia tecnológica externa) y **protección de infraestructuras críticas** operadas mediante sistemas **SCADA** (como las plataformas de control energético de Siemens).

Para enfrentar este entorno, la **gestión de riesgos en ciberseguridad** ejecuta un ciclo continuo orientado a mitigar el riesgo (dado que el riesgo tecnológico se reduce y controla, pero nunca desaparece por completo):

- **Análisis de riesgos:** evaluación sistemática de los activos de la organización, las amenazas aplicables, las vulnerabilidades existentes y la magnitud del impacto potencial.
- **Marcos normativos de referencia (*frameworks*):** adopción de estándares internacionales que estructuran controles y auditorías, destacando el marco de ciberseguridad de **NIST**, la familia **ISO/IEC 27001** (requisitos del Sistema de Gestión de Seguridad de la Información) e **ISO/IEC 27002** (catálogo de controles de seguridad), y **COBIT** para el gobierno y la gestión de TI empresarial.
- **Planes de mitigación y gobernanza sectorial:** combinación de controles técnicos y procedimientos organizacionales alineados con la regulación vigente. En Colombia, la Comisión Nacional de Ciberseguridad coordina los lineamientos estratégicos en banca, energía y telecomunicaciones, mientras el Banco de la República resguarda la estabilidad y seguridad de la infraestructura transaccional del sistema financiero.

## Criterios prácticos y controles defensivos

- **Aplicación estricta del mínimo privilegio:** asignar permisos exclusivamente por rol contractual (RBAC) y contexto operativo (ABAC), asegurando que incluso cuentas administrativas de infraestructura carezcan de acceso directo e injustificado a datos sensibles del negocio.
- **Eliminación de la autenticación de factor único en activos críticos:** exigir MFA basado en aplicaciones autenticadoras, llaves de seguridad o biometría para correo corporativo, paneles cloud, repositorios y sistemas transaccionales.
- **Cifrado integral por estado del dato:** combinar cifrado simétrico robusto (AES) en bases de datos, discos y cintas o repositorios de respaldo con cifrado en tránsito mediante TLS vigente.
- **Verificación de integridad en flujos críticos:** implementar validación criptográfica por *hash* en transacciones y descargas de software, junto con control formal de versiones entre áreas técnicas.
- **Resiliencia probada ante contingencias mayores:** diseñar arquitecturas redundantes multirregión y auditar periódicamente los respaldos y el DRP bajo estándares NIST, COBIT e ISO/IEC 27001/27002 antes de que ocurra una interrupción real.
