# Seguridad en Redes: Topologías, Segmentación, Firewalls, VPN y Arquitecturas Híbridas

- **Área temática:** Arquitectura de sistemas y redes
- **Fecha de referencia:** 2026-09-16
- **Conceptos y herramientas clave:** Topologías de red (estrella, malla, híbrida), segmentación física y lógica, VLAN (IEEE 802.1Q), listas de control de acceso (ACL), microsegmentación, Zero Trust, IP spoofing, ARP spoofing, RADIUS, defensa en profundidad, firewalls (filtrado de paquetes, stateful, NGFW), DMZ, VPN (IPsec, SSL/TLS, OpenVPN, WireGuard), AWS Landing Zone, VPC, Transit Gateway.

## Síntesis conceptual

La infraestructura de red representa uno de los principales vectores de exposición de cualquier organización: una arquitectura plana o carente de controles internos facilita accesos no autorizados, propagación rápida de código malicioso tipo gusano, exfiltración de propiedad intelectual e interrupción de servicios críticos. La seguridad en redes aborda este desafío desde el diseño físico y lógico de la topología, combinando la división de la red en dominios aislados (segmentación mediante subredes y VLAN forzadas a cruzar dispositivos de capa 3 con listas de control de acceso), zonas desmilitarizadas (DMZ), firewalls de nueva generación (NGFW) y canales cifrados mediante redes privadas virtuales (VPN) para garantizar la confidencialidad, integridad y disponibilidad de los datos en tránsito.

En entornos empresariales contemporáneos que integran centros de datos locales con plataformas en la nube (arquitecturas híbridas y multicuenta), la protección perimetral clásica resulta insuficiente por sí sola. La adopción conjunta de **defensa en profundidad** y del modelo **Zero Trust** (confianza cero), apoyada en microsegmentación por carga de trabajo, autenticación robusta de equipos en red (RADIUS) y aislamiento jerárquico de cuentas, redes virtuales (VPC) y registros inmutables, permite contener las vulnerabilidades inevitables, impedir el movimiento lateral del atacante y acotar el radio de impacto (*blast radius*) ante el compromiso de cualquier componente.

## Desarrollo técnico

### 1. Topologías de red, alta disponibilidad y defensa en profundidad

La topología de red define tanto la disposición física del hardware interconectado como el flujo lógico de los paquetes, condicionando directamente la disponibilidad, la escalabilidad, la facilidad administrativa y la postura de seguridad:

| Topología | Estructura operativa | Ventajas técnicas | Riesgos y consideraciones de seguridad |
|---|---|---|---|
| **Estrella** | Todos los nodos (estaciones, servidores, puntos de acceso) convergen hacia un conmutador o equipo central. | Administración sencilla, rápida identificación y aislamiento de fallos por puerto, aplicación centralizada de controles. | El dispositivo central constituye un **punto único de falla**: su caída o compromiso afecta simultáneamente a cientos de usuarios. |
| **Malla** | Interconexión múltiple y redundante entre nodos críticos de red. | Alta tolerancia a fallos de enlaces individuales sin pérdida de conectividad entre sistemas esenciales. | Mayor costo de implementación y complejidad en el diseño de reglas de filtrado. |
| **Híbrida** | Combinación deliberada de topologías según la criticidad de cada área (habitual en universidades y grandes empresas). | Estrella en oficinas administrativas para facilitar soporte, malla en el centro de datos y múltiples enlaces redundantes hacia internet. | Exige gobernanza coherente de rutas, redundancia y políticas de seguridad entre todos los dominios conectados. |

Para eliminar puntos únicos de falla y sostener la continuidad operativa se implementan esquemas de **alta disponibilidad** (firewalls redundantes en clúster, servidores replicados, balanceadores de carga, múltiples proveedores de internet y despliegue multirregión en nubes como Azure o AWS para minimizar latencia por geolocalización y replicar datos entre centros de datos, conservando además capacidades operativas locales de contingencia ante caídas del proveedor cloud). Sobre esta base se estructura la **defensa en profundidad**, donde la seguridad no recae en una sola barrera sino en capas sucesivas:

```text
Usuario -> Firewall -> IDS / IPS -> Segmentación de red -> Servidor -> SIEM (monitoreo y correlación)
```

En el plano físico cercano al usuario, esta mentalidad preventiva incluye incluso barreras contra lectura inalámbrica no autorizada, como el apantallamiento con bloqueo **RFID** para proteger tarjetas sin contacto frente a clonación o cobros furtivos en espacios públicos.

### 2. Segmentación de redes, VLAN, ACL y microsegmentación

En una **red plana**, todos los switches se interconectan en capa 2 compartiendo la misma VLAN predeterminada y el mismo direccionamiento IP, permitiendo que cualquier estación se comunique directamente con otra sin pasar por un punto de inspección. **Segmentar una red** consiste en dividirla en subredes más pequeñas de modo que la comunicación entre equipos de distintos grupos deba atravesar forzosamente un **dispositivo de capa 3** (router o firewall), dado que un router asigna una red IP distinta a cada interfaz y un switch puramente de capa 2 ni aísla tráfico dentro de una misma red IP ni puede enrutar entre redes separadas.

La segmentación se implementa por dos vías complementarias:

- **Segmentación física:** conexión de switches independientes a interfaces físicas distintas del router o firewall.
- **Segmentación lógica mediante VLAN (*Virtual LAN*):** partición virtual sobre la misma infraestructura de conmutación empleando etiquetado de tramas bajo el estándar **IEEE 802.1Q**, asociada a subredes IP diferenciadas (*subnetting*) para áreas como producción, desarrollo, ventas, servidores e invitados.

No obstante, dividir subredes donde el router simplemente reenvía paquetes como puerta de enlace (*default gateway*) no añade seguridad efectiva hasta que se configuran **Listas de Control de Acceso (ACL, *Access Control Lists*)**. Una ACL convierte al equipo de capa 3 en un punto de control que evalúa secuencialmente cada paquete contra reglas ordenadas de coincidencia (*match*):

```text
# Ejemplo de ACL inter-VLAN en equipo de capa 3:
# Red de estaciones (10.10.10.0/24) -> Red de servidores (10.30.30.0/24)
# Objetivo: permitir acceso únicamente al servidor web (10.30.30.5) y aislar el resto (ej. 10.30.30.22)

Entrada 1: PERMITIR  IP origen 10.10.10.0/24  ->  IP destino 10.30.30.5      (coincide: reenvía al servidor web)
Entrada 2: DENEGAR   IP origen 10.10.10.0/24  ->  IP destino 10.30.30.0/24   (coincide con 10.30.30.22: descarta paquete)
```

Llevando este principio al nivel más fino, la **microsegmentación** bajo el paradigma **Zero Trust** ("nunca confiar, siempre verificar") aplica políticas granulares directamente sobre cargas de trabajo individuales, contenedores o máquinas virtuales, validando cada petición e impidiendo el movimiento lateral incluso dentro de una misma subred.

### 3. Suplantación en red (IP Spoofing y ARP Spoofing) y autenticación RADIUS

La ausencia de segmentación y de validación fuerte de identidad en red expone a la organización a técnicas de suplantación de origen:

- **IP Spoofing:** técnica en la que el atacante falsifica la dirección IP de origen en los paquetes enviados (por ejemplo, desde una IP externa `45.65.89.10` inyecta paquetes con IP remitente falsificada `192.168.1.20` hacia un servidor `200.50.10.5`) para simular provenir de un host confiable o bombardear objetivos con millones de paquetes en ataques de denegación de servicio (**DoS / DDoS**), saturando el ancho de banda y agotando recursos mientras oculta su ubicación real. Cuando un atacante logra infiltrarse suplantando una dirección interna en un departamento (como el área de desarrollo), contar con segmentación departamental estricta contiene el ataque dentro de esa subred e impide que comprometa el resto de la empresa.
- **ARP Spoofing:** ataque en capa 2 que envenena las tablas de resolución de direcciones ARP dentro de un segmento local para vincular la dirección física MAC del atacante con una IP legítima (como la puerta de enlace), permitiendo interceptar o manipular el tráfico del segmento.

Para mitigar la clonación de direcciones IP y conexiones no autorizadas en entornos corporativos críticos, se despliega control de acceso a la red mediante servidores de autenticación **RADIUS**, complementado con reglas que verifican simultáneamente el puerto autorizado, la dirección IP asignada y el identificador único de hardware o serial matriculado del equipo en el dominio: si cualquiera de estos atributos no coincide, la red bloquea de inmediato el acceso o aísla preventivamente el segmento.

### 4. Firewalls, Zona Desmilitarizada (DMZ) y Redes Privadas Virtuales (VPN)

El **firewall** (en hardware dedicado o software) filtra el tráfico entre dominios de distinta confianza evaluando cabeceras y contexto (IP origen, IP destino, puerto, protocolo, aplicación y usuario) para permitir flujos legítimos (como HTTPS en el puerto `443`) y bloquear exposiciones riesgosas (como accesos externos a bases de datos en el puerto `3306` o protocolos sin cifrar como Telnet en el puerto `23`).

| Categoría de Firewall | Nivel de análisis | Capacidades técnicas |
|---|---|---|
| **Filtrado de paquetes (*Packet Filtering*)** | Cabeceras de red y transporte (capas 3 y 4). | Evalúa reglas estáticas por IP origen/destino, protocolo y número de puerto sin recordar paquetes previos. |
| **Inspección de estado (*Stateful Firewall*)** | Sesiones activas de transporte. | Mantiene una tabla de estado de conexiones; solo permite paquetes entrantes si corresponden a una sesión válida previamente iniciada o autorizada. |
| **Nueva Generación (NGFW, *Next-Generation Firewall*)** | Inspección profunda hasta capa de aplicación (capa 7) e identidad. | Integra inspección profunda de paquetes (DPI), control de aplicaciones, antivirus en línea, sistema de prevención de intrusiones (IPS), inteligencia de amenazas y envío de alertas al **SOC** (ejemplos: Palo Alto Networks, Fortinet, Check Point; estándar en corporaciones como IBM). |

Junto al firewall se articulan dos arquitecturas esenciales para el perímetro y la movilidad:

- **Zona Desmilitarizada (DMZ):** subred intermedia aislada, dispuesta habitualmente con esquema de doble firewall (uno frontal hacia internet/VPN y otro interno hacia la red privada), donde se alojan los servicios expuestos al exterior (servidores web, pasarelas o correo). Si un atacante vulnera un servidor público en la DMZ, el segundo firewall bloquea el avance lateral hacia las bases de datos y servidores críticos internos.
- **Redes Privadas Virtuales (VPN):** establecen un túnel seguro y cifrado sobre redes públicas inseguras como internet, neutralizando la interceptación masiva de tráfico frecuente en redes Wi-Fi abiertas de parques, centros comerciales o eventos masivos.
  - **VPN Sitio a Sitio (*Site-to-Site*):** interconecta de forma transparente sedes corporativas remotas mediante un túnel **IPsec** configurado directamente entre dos routers o firewalls de borde.
  - **VPN de Acceso Remoto (*Client-to-Site*):** conecta a empleados remotos con la intranet corporativa desde cualquier ubicación (modelo empleado por empresas como Cisco) utilizando protocolos como **IPsec** (capa de red: autenticación, integridad y cifrado), **SSL/TLS** (verificación de identidad del servidor mediante certificados digitales), **OpenVPN** o **WireGuard**. Técnicamente, las VPN combinan criptografía asimétrica para el intercambio seguro de claves y cifrado simétrico de alto rendimiento para transmitir grandes volúmenes de datos.

### 5. Segmentación multinivel en la nube (AWS) y arquitecturas híbridas

En organizaciones de gran escala que operan sobre nube pública (como Amazon Web Services), la segmentación trasciende la VLAN tradicional y aplica aislamiento multinivel bajo una estrategia **Landing Zone** gobernada con **AWS Organizations** y Unidades Organizacionales (**OU**) para minimizar el *blast radius*:

1. **Aislamiento a nivel de cuentas (*Multi-Account Strategy*):** la cuenta constituye la frontera primaria de seguridad. Se separan cuentas de infraestructura central:
   - *Networking Account:* concentra el enrutamiento con **AWS Transit Gateway (TGW)**, enlaces dedicados **Direct Connect** y firewalls de borde.
   - *Shared Services Account:* aloja servicios transversales como directorios de identidad (Active Directory / LDAP) y plataformas CI/CD.
   - *Log Archive / Security Governance Account:* centraliza registros de auditoría (**AWS CloudTrail**, **VPC Flow Logs**) con permisos estrictos de solo lectura e **inmutabilidad**, impidiendo que un atacante borre sus huellas aunque comprometa una cuenta operativa.
2. **Aislamiento a nivel de red virtual (VPC) y subredes:** cada entorno (producción, pruebas, desarrollo) y unidad de negocio despliega su propia **VPC (*Virtual Private Cloud*)** con rangos IP no superpuestos, subdividida internamente en subredes por capa funcional (*web*, *aplicación*, *base de datos*). En lugar de otorgar salida libre a internet desde cada VPC, todo el tráfico saliente se canaliza hacia una **VPC de inspección centralizada** equipada con AWS Network Firewall o NGFW empresariales.
3. **Arquitecturas híbridas:** integran infraestructura local (*on-premises*) con nubes públicas o privadas empleando concentradores de enrutamiento como Transit Gateway para conectar cientos de VPC con el centro de datos físico, combinando optimización de costos, escalabilidad bajo demanda y control granular sobre activos regulados.

## Criterios prácticos y controles defensivos

- **Segmentación acompañada siempre de filtrado explícito:** no asumir que separar subredes o crear VLAN IEEE 802.1Q protege la red por sí solo; implementar ACL de denegación por defecto entre segmentos y restringir puertos sensibles (`23`, `3306`, administración remota).
- **Aislamiento de servicios públicos en DMZ:** ubicar todo servidor accesible desde internet dentro de una zona desmilitarizada custodiada por NGFW con inspección profunda de aplicaciones e IPS activo conectado al SOC.
- **Uso obligatorio de VPN sobre redes no confiables:** prohibir el acceso directo a recursos corporativos o transacciones críticas desde redes Wi-Fi públicas sin un túnel cifrado IPsec, WireGuard o TLS VPN.
- **Control de admisión de red contra suplantación:** implementar autenticación RADIUS y validación de identidad de hardware/certificados para impedir que el *IP spoofing* o la conexión de equipos ajenos eluda los controles perimetrales.
- **Contención del radio de impacto en nube e híbridos:** separar cuentas de producción, pruebas y auditoría inmutable (CloudTrail/Flow Logs), centralizar el tráfico de salida en una VPC de inspección y mantener procedimientos locales de contingencia ante caídas del proveedor cloud.
