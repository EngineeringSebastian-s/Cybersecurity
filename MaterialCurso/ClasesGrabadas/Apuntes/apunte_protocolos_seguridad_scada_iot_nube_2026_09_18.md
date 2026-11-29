# Protocolos Criptográficos de Red, Infraestructuras Críticas (SCADA/TO, IoT) y Seguridad en la Nube con Machine Learning

- **Área temática:** Arquitectura de sistemas y redes
- **Fecha de referencia:** 2026-09-18
- **Conceptos y herramientas clave:** SSL/TLS (1.2, 1.3), TLS handshake, HTTPS, X.509, SNI, Forward Secrecy (Diffie-Hellman), IPsec (AH, ESP, modo transporte y modo túnel), HTTP/2, QUIC, HTTP/3, WAF, SCADA, TI frente a TO, PLC, RTU, HMI, Modbus, Stuxnet, IoT, AWS (S3, GuardDuty, Macie, Security Hub), Azure (Defender for Cloud, Sentinel), Google Cloud (Chronicle), IDS con Machine Learning.

## Síntesis conceptual

Internet opera como una red pública inherentemente insegura donde los paquetes en tránsito están expuestos a interceptación pasiva, alteración maliciosa, robo de credenciales y ataques de intermediario (*Man-in-the-Middle*). Para garantizar confidencialidad, integridad, autenticidad y no repudio en las transacciones digitales modernas, la arquitectura de comunicaciones articula protocolos criptográficos y de transporte en distintas capas del modelo OSI: IPsec en la capa de red para túneles corporativos, TLS (versiones 1.2 y 1.3) junto con HTTPS, certificados X.509 y *Forward Secrecy* en aplicaciones web y microservicios, y estándares modernos como HTTP/2 y QUIC (base de HTTP/3 sobre UDP) que conjugan cifrado nativo con mínima latencia.

De manera paralela, la interconexión de infraestructuras críticas operadas mediante sistemas SCADA y dispositivos IoT con redes públicas y plataformas hiperescalares en la nube (Amazon Web Services, Microsoft Azure y Google Cloud) ha expandido drásticamente tanto la criticidad física de los activos expuestos como el volumen de eventos de seguridad generados por segundo. Frente a flujos masivos de telemetría que ningún equipo humano podría inspeccionar manualmente en tiempo real, la ciberseguridad evoluciona desde defensas estáticas basadas en reglas fijas hacia sistemas predictivos y adaptativos apoyados en *machine learning* (SIEM/SOAR e IDS inteligentes), auditados bajo estándares como ISO/IEC 27001, ISO/IEC 27002 e ISO 31000.

## Desarrollo técnico

### 1. Evolución de la infraestructura hacia la nube y rol del Machine Learning

El despliegue tradicional de servicios digitales sobre *hosting* compartido (cientos de sitios de bajo tráfico en un mismo servidor), *hosting* dedicado o *colocation* (alojamiento de hardware propio en un centro de datos externo) presenta limitaciones severas ante picos elásticos de demanda, fallos físicos de discos o placas base y ataques volumétricos de denegación de servicio. Las plataformas de computación en la nube (**AWS**, **Microsoft Azure** y **Google Cloud Platform**), construidas sobre virtualización distribuida, contenedores, desacoplamiento entre CPU, RAM y almacenamiento, mantenimiento predictivo automatizado y fuerte integración con tecnologías *open source*, resuelven la elasticidad y proveen capacidades especializadas:

- **Almacenamiento de objetos y distribución:** servicios como **Amazon S3 (*Simple Storage Service*)** replican archivos continuamente entre múltiples dispositivos físicos para evitar pérdida de datos, incorporando capas nativas de cifrado, control granular de acceso, interfaces API (JSON/XML) e integración con redes de distribución de contenido (**CDN**).
- **Cómputo intensivo e inteligencia artificial:** motores como **Google Compute Engine** procesan cargas masivas de *Big Data* y simulaciones científicas, mientras **Microsoft Azure** expone servicios gestionados de analítica de texto, voz y visión por computador mediante API.

En este ecosistema hiperescalar se procesan **millones de eventos de seguridad por segundo** provenientes de inicios de sesión, llamadas API, consultas DNS y transferencias de red. Al resultar inviable su revisión manual completa, el **Machine Learning (ML)** aplicado a la ciberseguridad entrena modelos sobre datos históricos para aprender el patrón habitual de cada usuario y servicio (horarios de conexión, ubicación geográfica, volúmenes típicos de consulta) y detectar anomalías en fase preventiva: por ejemplo, alertar o contener automáticamente un acceso ocurrido a las 03:00 a. m. desde otro continente seguido de descargas masivas, o identificar intentos tempranos de inyección SQL.

### 2. Protocolos de seguridad y transporte moderno en redes

Los protocolos criptográficos protegen las comunicaciones sobre redes inseguras garantizando cuatro propiedades esenciales: **confidencialidad** (cifrado frente a lectura no autorizada), **integridad** (detección de cualquier modificación en tránsito), **autenticidad** (verificación criptográfica de la identidad de las partes) y **no repudio** (evidencia verificable de participación en una transacción).

#### De SSL a TLS, HTTPS y flujo de una transacción segura

El protocolo histórico **SSL (*Secure Sockets Layer*)** y las versiones iniciales de TLS (1.0 y 1.1) quedaron obsoletos debido a vulnerabilidades criptográficas conocidas, siendo reemplazados como estándar vigente por **TLS 1.2** y **TLS 1.3**. El establecimiento de una sesión segura ocurre mediante el **TLS Handshake**:

1. **Presentación de identidad y extensión SNI:** el cliente inicia la conexión hacia el puerto **TCP 443** (frente al puerto TCP 80 usado por HTTP sin cifrar) indicando mediante **SNI (*Server Name Indication*)** el nombre de dominio exacto que solicita, lo cual permite que una misma dirección IP aloje múltiples sitios con certificados distintos. El servidor responde entregando su certificado digital **X.509** firmado por una Autoridad Certificadora (CA), que vincula su clave pública con el dominio.
2. **Acuerdo de clave y *Forward Secrecy*:** cliente y servidor emplean criptografía asimétrica e intercambios efímeros **Diffie-Hellman** para acordar una clave secreta de sesión. Esta propiedad de **secreto perfecto hacia adelante (*Forward Secrecy*)** garantiza que, aunque la clave privada del servidor resulte comprometida en el futuro, el tráfico histórico capturado previamente no pueda ser descifrado.
3. **Transmisión simétrica cifrada:** una vez acordada la clave compartida, el volumen de datos de aplicación (peticiones **HTTPS**) se cifra con algoritmos simétricos de alta eficiencia como **AES-256**.

En una arquitectura real de banca en línea o comercio electrónico auditada bajo **ISO/IEC 27001**, **ISO/IEC 27002** e **ISO 31000**, una transferencia sigue una cadena de inspección multicapa:

```text
Cliente (HTTPS POST en TCP 443)
  -> Balanceador / borde cloud (AWS ALB, Cloudflare): ejecuta TLS Termination
  -> WAF (Web Application Firewall) + API Gateway: inspecciona carga útil descifrada
  -> Microservicios internos en red privada -> Base de datos cifrada
  -> SIEM + Machine Learning: correlación continua de fraude y anomalías
```

#### IPsec, HTTP/2 y QUIC (HTTP/3)

- **IPsec (*Internet Protocol Security*):** conjunto de protocolos que opera en la **capa 3 (Red)** del modelo OSI protegiendo paquetes IP de forma transparente, sin importar si la aplicación superior utiliza HTTP, FTP o conexiones a bases de datos. Constituye el pilar de las VPN empresariales y se compone de dos subprotocolos y dos modos de operación:
  - **AH (*Authentication Header*):** provee autenticidad de origen e integridad de los datos, pero no cifra el contenido.
  - **ESP (*Encapsulating Security Payload*):** el más utilizado en producción, ya que proporciona simultáneamente autenticación, integridad y **cifrado** del paquete.
  - **Modo transporte:** cifra únicamente la carga útil (*payload*) manteniendo la cabecera IP original; empleado en comunicaciones directas host a host.
  - **Modo túnel:** encapsula y protege la totalidad del paquete IP original dentro de un nuevo paquete IP; utilizado en VPN sitio a sitio entre sedes remotas (por ejemplo, interconectar oficinas en Medellín y centros de datos en Bogotá).
- **HTTP/2:** evolución de HTTP/1.1 que optimiza el rendimiento web mediante multiplexación de múltiples solicitudes y respuestas simultáneas sobre una única conexión TCP, compresión de encabezados y priorización de recursos críticos; aunque no es un protocolo criptográfico por sí mismo, en la práctica se despliega sobre TLS.
- **QUIC (*Quick UDP Internet Connections*):** protocolo de transporte moderno creado inicialmente por Google y estandarizado por la IETF para superar la lentitud de establecimiento y el bloqueo de paquetes propios de TCP. Opera sobre **UDP**, integra **TLS 1.3** de manera obligatoria desde su diseño, reduce drásticamente la latencia y habilita la **migración transparente de conexión** (cambiar de una red Wi-Fi a datos móviles sin interrumpir una videollamada o transacción activa). QUIC constituye la capa de transporte de **HTTP/3**.

| Protocolo | Capa de referencia | Función principal | Uso empresarial representativo |
|---|---|---|---|
| **TLS (1.2 / 1.3)** | Transporte / Aplicación | Cifrado, integridad y autenticación de sesiones | HTTPS, comunicación entre microservicios y APIs (ej. clientes hacia EC2/S3). |
| **IPsec (AH / ESP)** | Red (Capa 3) | Protección criptográfica de paquetes IP | VPN corporativas sitio a sitio y acceso remoto. |
| **HTTP** | Aplicación (Capa 7) | Transferencia de hipertexto en texto claro (TCP 80) | Contenido estático legado sin datos sensibles (no recomendado). |
| **HTTPS** | Aplicación sobre TLS | Navegación y transacciones web seguras (TCP 443) | Banca digital, pasarelas de pago y comercio electrónico. |
| **HTTP/2** | Aplicación (Capa 7) | Multiplexación, priorización y compresión de cabeceras | Plataformas web modernas y motores de búsqueda de alto tráfico. |
| **QUIC** | Transporte moderno (sobre UDP) | Baja latencia, TLS 1.3 integrado y migración de red | Base de **HTTP/3**, streaming, aplicaciones móviles y videollamadas. |

### 3. Infraestructuras críticas, sistemas SCADA/TO e Internet de las Cosas (IoT)

Las **infraestructuras críticas** agrupan los sistemas, activos y redes cuya interrupción compromete la estabilidad económica, la salud pública o el funcionamiento esencial de la sociedad: generación eléctrica, redes de transmisión y subestaciones, plantas de tratamiento y bombeo de agua potable, distribución de gas, transporte aéreo, ferroviario y movilidad autónoma, hospitales y sistemas financieros. Muchos entornos industriales fueron concebidos para operar aislados durante décadas, pero su reciente interconexión con redes corporativas e internet los expone a amenazas avanzadas.

En este ámbito es fundamental distinguir entre **Tecnologías de la Información (TI)** y **Tecnología Operacional (TO / OT)**:

| Criterio | TI (Tecnología de la Información) | TO / OT (Tecnología Operacional) |
|---|---|---|
| **Activo principal protegido** | Datos digitales, bases de datos y transacciones. | Procesos físicos, maquinaria industrial, válvulas y turbinas. |
| **Prioridad de seguridad** | Confidencialidad e integridad de la información. | **Disponibilidad continua** y seguridad física/operacional. |
| **Gestión de actualizaciones** | Ciclos frecuentes de parches y reinicios programados. | Ventanas de cambio estrictamente controladas tras validación exhaustiva. |
| **Ciclo de vida tecnológico** | Sistemas modernos renovados cada pocos años. | Equipos industriales diseñados para operar durante décadas. |

Los sistemas **SCADA (*Supervisory Control and Data Acquisition*)** supervisan y controlan procesos físicos industriales de manera local y remota integrando:

- **Sensores y actuadores de campo:** miden variables físicas (presión, temperatura, caudal, velocidad, nivel de embalse) y accionan motores o compuertas.
- **PLC (*Programmable Logic Controller*) y RTU (*Remote Terminal Unit*):** controladores lógicos programables que automatizan procesos locales y unidades terminales remotas que recolectan telemetría y la transmiten al centro de control.
- **HMI (*Human-Machine Interface*) y servidores centrales SCADA:** consolas gráficas donde los operadores visualizan el estado de la planta, gestionan alarmas e interactúan mediante protocolos industriales especializados como **Modbus**.

Un hito histórico en la seguridad industrial fue **Stuxnet**, un ataque altamente sofisticado precedido de inteligencia exhaustiva que logró infiltrarse en redes industriales aisladas para reprogramar controladores PLC y sabotear físicamente centrifugadoras en una planta nuclear. Por ello, la protección de redes SCADA exige defensa en profundidad con segmentación estricta entre la red corporativa TI, la red industrial TO y las zonas críticas de control. De igual forma, el despliegue de **IoT (*Internet of Things*)** en cámaras, sensores ambientales, domótica y automatización logística de almacenes (como los centros de inventario de Amazon) obliga a endurecer credenciales, cifrado y segmentación para evitar que dispositivos ligeros actúen como puerta de entrada a la red principal.

### 4. Servicios de seguridad en la nube e IDS basados en Machine Learning

Los tres principales proveedores cloud integran motores nativos de inteligencia artificial y aprendizaje automático para correlacionar amenazas sobre su infraestructura:

- **Amazon Web Services (AWS):**
  - **Amazon GuardDuty:** detección inteligente de amenazas mediante análisis continuo de registros de AWS CloudTrail, VPC Flow Logs y eventos DNS (por ejemplo, detecta si una instancia EC2 de servidor web es comprometida y comienza a escanear cientos de direcciones IP o a comunicarse con centros de mando externos).
  - **Amazon Macie:** emplea ML para descubrir, clasificar y proteger automáticamente datos sensibles (información personal, propiedad confidencial o registros financieros) almacenados en la nube.
  - **AWS Security Hub:** centraliza alertas, estado de cumplimiento normativo y hallazgos provenientes de GuardDuty, Macie y Amazon Inspector.
- **Microsoft Azure:**
  - **Microsoft Defender for Cloud:** evalúa de forma continua la postura de seguridad multicloud, identifica riesgos de configuración y recomienda acciones correctivas.
  - **Microsoft Sentinel:** plataforma **SIEM** y **SOAR** nativa en la nube que aplica analítica de comportamiento sobre usuarios, dispositivos y aplicaciones para correlacionar cadenas sutiles de ataque (como inicio de sesión en correo, cambio de contraseña y exfiltración de archivos que individualmente parecerían legítimos).
- **Google Cloud Platform:**
  - **Google Chronicle:** plataforma de telemetría masiva que procesa petabytes de registros y eventos para cazar amenazas avanzadas, detectar campañas agresivas de phishing e identificar movimientos laterales.

La incorporación de aprendizaje automático transforma igualmente los **Sistemas de Detección de Intrusiones (IDS)**:

| Característica | IDS tradicional (basado en firmas) | IDS basado en Machine Learning |
|---|---|---|
| **Mecanismo de detección** | Reglas estáticas y firmas predefinidas. | Aprendizaje continuo de patrones de tráfico y comportamiento. |
| **Cobertura frente a amenazas** | Detecta únicamente ataques previamente conocidos y catalogados. | Identifica ataques conocidos y **anomalías desconocidas (día cero)**. |
| **Tasa de error y anticipación** | Mayor volumen de **falsos negativos** ante variantes nuevas. | Mayor capacidad predictiva y adaptativa en tiempo real. |
| **Mantenimiento operativo** | Requiere actualización manual constante de bases de firmas. | Se retroalimenta y ajusta continuamente con nuevos eventos. |

Pese a sus ventajas, la adopción de ML en ciberseguridad conlleva desafíos técnicos que deben gestionarse: calibración de **falsos positivos** (evitar bloquear a usuarios legítimos por cambios puntuales de rutina), defensa frente a **ataques adversarios (*adversarial ML*)** que inyectan patrones manipulados para engañar al modelo, y aseguramiento de la **privacidad, anonimización y cumplimiento normativo** sobre los grandes volúmenes de datos empleados en el entrenamiento.

## Criterios prácticos y controles defensivos

- **Erradicación de protocolos criptográficos obsoletos:** desactivar SSL y TLS 1.0/1.1 en todos los servidores, balanceadores y APIs, exigiendo TLS 1.2 o TLS 1.3 con certificados X.509 válidos y *Forward Secrecy* (Diffie-Hellman efímero).
- **Inspección en puntos de terminación TLS:** acoplar siempre un WAF y controles de API Gateway detrás del balanceador que realiza *TLS Termination* antes de entregar tráfico a microservicios privados.
- **Separación estricta entre entornos TI, TO/SCADA e IoT:** aislar controladores PLC, RTU, interfaces HMI y sensores IoT en zonas industriales segmentadas sin exposición directa a internet, monitoreando continuamente protocolos como Modbus.
- **Habilitación de telemetría inteligente en la nube:** activar servicios nativos de detección de anomalías y clasificación de datos (GuardDuty, Macie, Security Hub, Sentinel o Chronicle) integrados a flujos automatizados de respuesta (SOAR).
- **Gobernanza sobre modelos de seguridad con IA:** auditar periódicamente los umbrales de detección para equilibrar falsos positivos y negativos, anonimizar datos sensibles de entrenamiento y alinear la operación con ISO/IEC 27001, ISO/IEC 27002 e ISO 31000.
