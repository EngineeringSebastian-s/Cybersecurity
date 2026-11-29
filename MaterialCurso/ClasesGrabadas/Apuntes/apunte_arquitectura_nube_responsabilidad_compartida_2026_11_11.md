# Arquitectura de computación en la nube, infraestructura física y modelo de responsabilidad compartida

- **Área temática:** Nube, contenedores y blockchain
- **Fecha de referencia:** 2026-11-11
- **Conceptos y herramientas clave:** Cloud Computing, On-Premise, virtualización (hipervisores), máquinas virtuales, contenedores, Kubernetes, Serverless, modelos de servicio (IaaS, PaaS, SaaS), nube pública, privada, híbrida y multicloud, modelo de responsabilidad compartida, zonas de disponibilidad, balanceadores de carga, latencia, Edge Computing, AWS, Microsoft Azure, Google Cloud.
- **Práctica relacionada:** [SeguridadAlmacenamientoNube](../../../SeguridadAlmacenamientoNube/)

## Síntesis conceptual

La computación en la nube transformó estructuralmente el consumo de tecnología al sustituir la adquisición rígida de cuartos de servidores propios (*on-premise*) por el aprovisionamiento elástico y bajo demanda de cómputo, almacenamiento, redes y software a través de internet. En este paradigma moderno, el perímetro físico tradicional pierde su condición de frontera única de defensa: la protección corporativa deja de centrarse exclusivamente en resguardar una red local interna y pasa a depender del gobierno riguroso de identidades, configuraciones, certificados digitales, interfaces de programación de aplicaciones (APIs) y arquitecturas distribuidas. En consecuencia, migrar cargas de trabajo hacia proveedores de hiperescala como Amazon Web Services (AWS), Microsoft Azure o Google Cloud no implica que la información quede protegida de forma automática; el proveedor garantiza la resiliencia y seguridad de la infraestructura base hasta el límite contractual pactado, mientras la organización usuaria retiene responsabilidades ineludibles de configuración, control de acceso y cumplimiento normativo.

Comprender los riesgos y capacidades de la nube exige desmontar la percepción de intangibilidad asociada al término: toda operación en la nube se ejecuta sobre una infraestructura física masiva compuesta por centros de datos industriales, miles de racks de servidores operando de forma ininterrumpida, redes globales gobernadas por el protocolo IP, balanceadores de carga, hipervisores, motores de contenedores, sistemas críticos de disipación térmica y redundancia geográfica distribuida en zonas de disponibilidad y nodos de borde (*Edge Computing*). Dominar la interacción entre esta capa física invisible, los modelos de servicio (IaaS, PaaS y SaaS) y las arquitecturas híbridas o *multicloud* permite diseñar plataformas resilientes sin incurrir en puntos únicos de fallo ni brechas por configuraciones inseguras.

## Desarrollo técnico y normativo

### 1. Evolución arquitectónica: del centro de cómputo local al paradigma Cloud Native

La transición hacia las plataformas distribuidas actuales responde tanto a una evolución de ingeniería de sistemas como a una transformación económica que convirtió la capacidad de cómputo en un servicio medible por consumo (OPEX), similar al suministro eléctrico:

1. **Infraestructura local tradicional (*On-Premise*):** las organizaciones adquirían servidores físicos, cabinas de almacenamiento, equipos de conmutación y cuartos fríos dedicados dentro de sus propias sedes. Este esquema exigía elevadas inversiones iniciales de capital (CAPEX), mantenimiento físico preventivo constante, personal dedicado en sitio, alto gasto en climatización y una escalabilidad severamente limitada por el espacio físico disponible, provocando sobrecapacidad ociosa o colapsos ante picos imprevistos de demanda.
2. **Virtualización de hardware:** mediante una capa de software denominada **hipervisor** (como VMware, Hyper-V o VirtualBox), un único servidor físico pasó a dividirse lógicamente en múltiples **máquinas virtuales (VM)** aisladas entre sí, cada una con su propio sistema operativo invitado (*Guest OS*), memoria y procesamiento asignados, elevando drásticamente la tasa de aprovechamiento del hardware y agilizando la recuperación ante fallos.
3. **Centros de datos modernos:** consolidaron granjas de servidores automatizadas incorporando balanceadores de carga, arreglos redundantes de almacenamiento y esquemas tempranos de alta disponibilidad, aunque manteniendo la dependencia financiera y operativa del hardware propio.
4. **Cloud Computing y arquitecturas Cloud Native:** impulsado a escala comercial global a partir de 2006 con el lanzamiento de AWS (surgido de la infraestructura interna construida por Amazon para soportar su comercio electrónico) y consolidado junto a Microsoft Azure y Google Cloud, habilitó el aprovisionamiento remoto en minutos. Su etapa moderna integra **contenedores**, orquestación mediante **Kubernetes**, microservicios, ejecución **Serverless**, integración nativa de servicios de datos e inteligencia artificial, despliegues **Multicloud** y modelos de seguridad **Zero Trust**.

| Dimensión técnica y financiera | Computación tradicional (*On-Premise*) | Computación en la nube (*Cloud Computing*) |
|---|---|---|
| **Infraestructura base** | Activos físicos propios alojados en cuarto frío local | Recursos virtualizados y servicios gestionados consumidos por internet |
| **Modelo de costos** | Alta inversión inicial en compra de hardware e instalaciones (CAPEX) | Pago por uso efectivo y contratos elásticos según alcance (OPEX) |
| **Escalabilidad** | Limitada y rígida; ampliar capacidad exige adquirir e instalar equipos | Elástica y automática hacia arriba o hacia abajo según demanda real |
| **Tiempo de implementación** | Semanas o meses de adquisición, montaje y cableado | Minutos o segundos mediante consola o automatización por API |
| **Mantenimiento base** | Manual y preventivo a cargo del equipo interno (hardware, energía, clima) | Automatizado y gestionado en la capa física por el proveedor cloud |
| **Disponibilidad y alcance** | Local, expuesta a cortes eléctricos o incidentes físicos de la sede | Global, respaldada por replicación multirregión y zonas de disponibilidad |
| **Foco de seguridad** | Protección del perímetro físico y de la red corporativa interna | Gobierno de identidades (IAM), configuraciones, APIs, cifrado y certificados |

### 2. Anatomía física y de red de la infraestructura en la nube

Detrás de cada operación cotidiana en la nube interviene una cadena determinista de componentes físicos y lógicos diseñados para operar sin interrupción (24/7):

- **Racks de servidores, enrutamiento IP y balanceo de carga:** los archivos y bases de datos residen en servidores sin periféricos gráficos (*headless*) apilados por miles en estructuras verticales (*racks*) dentro de edificaciones de alta seguridad distribuidas globalmente (como Virginia, Oregón, Escandinavia o Singapur). Cuando un cliente emite una solicitud, el **protocolo IP** fragmenta el mensaje en paquetes que navegan salto a salto entre routers seleccionando dinámicamente la ruta de menor congestión y latencia para reensamblarse en milisegundos. Al ingresar al centro de datos, un **balanceador de carga** (*Load Balancer*) evalúa la disponibilidad y tiempo de respuesta de las instancias activas y encamina cada petición hacia el nodo óptimo en ese preciso instante.
- **Máquinas virtuales frente a contenedores y Serverless:** mientras una máquina virtual empaqueta un sistema operativo completo junto a sus bibliotecas y la aplicación sobre el hipervisor (con tiempos de arranque del orden de minutos y mayor consumo de recursos), un **contenedor** comparte el kernel del sistema operativo anfitrión (*Host OS*) a través de un motor de contenedores, incluyendo únicamente la aplicación y sus dependencias inmediatas. Esto permite arranques en segundos o fracciones de segundo para absorber millones de peticiones concurrentes. En un nivel superior de abstracción, el modelo **Serverless** delega al proveedor la administración dinámica de los entornos de ejecución, sin eximir a la organización de asegurar el código, las entradas y los permisos asociados.

```text
Comparativa de pilas de ejecución en centros de datos de nube:

[ Máquina Virtual (VM) ]                [ Contenedor ]
+-----------------------------+         +--------------+--------------+
| App A       | App B         |         | App A        | App B        |
| Bin / Libs  | Bin / Libs    |         | Bin / Libs   | Bin / Libs   |
| Guest OS    | Guest OS      |         +--------------+--------------+
+-------------+---------------+         | Motor de Contenedores       |
| Hipervisor                  |         +-----------------------------+
+-----------------------------+         | Sistema Operativo Anfitrión |
| Hardware Físico (Rack)      |         | Hardware Físico (Rack)      |
+-----------------------------+         +-----------------------------+
  Arranque: minutos | Aislamiento completo  Arranque: segundos | Ligero y denso
```

- **Límites físicos: termodinámica y consumo energético:** la concentración de decenas de miles de procesadores, módulos de memoria e interfaces de red convierte al calor en un riesgo operativo crítico capaz de inducir degradación térmica (*thermal throttling*), apagados de protección o corrupción de datos en vuelo. Para mitigarlo, los centros de datos emplean arquitectura de **pasillos fríos y calientes**, **refrigeración líquida directa** dentro de los bastidores, emplazamiento geográfico en regiones de clima frío e investigación en módulos sumergidos. Paralelamente, un centro de datos mediano demanda tanta electricidad como una ciudad pequeña, impulsando compromisos hacia energías renovables pero abriendo debates sobre sostenibilidad ante el crecimiento exponencial de cargas digitales.
- **Redundancia, Zonas de Disponibilidad, latencia y Edge Computing:** la ingeniería cloud parte del axioma de asumir que los discos, tarjetas de red o suministros eléctricos fallarán inevitablemente, diseñando el sistema para absorber el fallo mediante **replicación automática** entre múltiples servidores y centros de datos. Proveedores como AWS agrupan instalaciones físicamente separadas dentro de una misma región metropolitana interconectadas por enlaces de muy baja latencia denominadas **Zonas de Disponibilidad (*Availability Zones*, AZ)**: si una zona sufre un incidente eléctrico o climático, las restantes asumen la carga de forma transparente (alta disponibilidad). Por otra parte, dado que la velocidad de propagación de la luz en fibra óptica ronda los 200.000 km/s, la distancia geográfica introduce **latencia** crítica para operaciones financieras de alta frecuencia, control industrial o aplicaciones interactivas en tiempo real. Esto motiva tanto la distribución mundial de regiones como el **Edge Computing** (computación en el borde), que procesa datos en nodos cercanos al usuario final.
- **Impacto en el ciclo de software y soberanía digital:** alojar el software de forma centralizada permitió sustituir ciclos lentos de instalación manual por despliegues continuos y actualizaciones simultáneas en minutos para millones de usuarios. Al mismo tiempo, la concentración global de infraestructura en pocos hiperescaladores plantea desafíos estratégicos de dependencia tecnológica y **soberanía digital** para Estados e infraestructuras críticas en Europa, Asia y América Latina.

### 3. Modelos de servicio (IaaS, PaaS, SaaS) y modelos de despliegue

La contratación de recursos en la nube se clasifica según el grado de abstracción técnica entregada por el proveedor y según la arquitectura de tenencia de la infraestructura:

| Modelo de servicio | Recursos provistos por el proveedor | Nivel de gestión del cliente | Ejemplos representativos |
|---|---|---|---|
| **IaaS** (*Infrastructure as a Service*) | Cómputo virtualizado, almacenamiento en bloques/objetos y redes definidas por software | Máximo control técnico: administra sistemas operativos, parches, tiempos de ejecución, middleware, aplicaciones, identidades y datos | Amazon EC2, Azure Virtual Machines, Google Compute Engine |
| **PaaS** (*Platform as a Service*) | Entorno administrado de ejecución, bases de datos gestionadas y herramientas de despliegue | Intermedio: se enfoca en el código de la aplicación, configuraciones del servicio, APIs, permisos de acceso y protección de datos | Google App Engine, Azure App Service |
| **SaaS** (*Software as a Service*) | Aplicación funcional completa accesible vía navegador o cliente ligero, actualizada por el proveedor | Enfoque en gobernanza: administra usuarios, roles, MFA, políticas de compartición, integraciones y clasificación de su información | Microsoft 365, Google Workspace |

En cuanto a los **modelos de despliegue**, la selección arquitectónica responde al alcance funcional, el presupuesto plurianual y la criticidad regulatoria de los datos:
- **Nube pública:** infraestructura operada por un proveedor externo y compartida lógicamente entre múltiples organizaciones (*multi-tenant*), maximizando economía de escala y elasticidad.
- **Nube privada:** infraestructura dedicada exclusivamente a una sola organización (en sitio o alojada), preferida cuando se exige control estricto sobre cargas altamente reguladas.
- **Nube híbrida:** combina infraestructura local (*on-premise*) y nube pública de manera coordinada. Resulta estratégica en sectores como banca, transporte y logística porque permite conservar servicios locales de contingencia para operación inmediata cuando una caída regional del proveedor cloud o una interrupción eléctrica/de enlace afecta la conectividad externa, exigiendo a cambio una sincronización rigurosa de políticas de seguridad, reglas de red y certificados digitales entre ambos entornos.
- **Multicloud:** utilización deliberada de servicios pertenecientes a dos o más proveedores de nube pública para incrementar la resiliencia operativa, aprovechar capacidades especializadas y reducir la dependencia de un único fabricante.

### 4. El desvanecimiento del perímetro, responsabilidad contractual y superficie de ataque

Aunque los grandes proveedores de nube operan capas de seguridad física (controles biométricos, vigilancia perimetral, guardias, aislamiento anónimo de bastidores) y lógica (cifrado, detección de intrusiones, equipos dedicados 24/7) que superan con creces la capacidad presupuestaria de una empresa mediana en instalaciones propias, la adopción de la nube **amplía la superficie de ataque** al exponer consolas de administración, APIs e identidades accesibles desde internet.

Bajo el **modelo de responsabilidad compartida**, el contrato y las certificaciones del proveedor acotan con exactitud hasta qué capa técnica responde el operador cloud y desde qué punto asume la responsabilidad exclusiva la organización cliente:
- Ante una caída regional del proveedor o tras un corte severo de suministro, la restitución de ciertos módulos o integraciones puede presentar demoras que obligan a activar planes de contingencia híbridos y canales de soporte técnico directo.
- Una desalineación en la renovación o configuración de **certificados digitales** y reglas de seguridad entre el entorno corporativo y AWS, Azure o Google Cloud provoca interrupciones operativas inmediatas o brechas de validación criptográfica.
- Las métricas de incidentes en entornos cloud evidencian dónde se concentra el riesgo real del lado del cliente: aproximadamente el **82 % de las brechas de datos en la nube involucran configuraciones erróneas de identidad y acceso (IAM)**, cerca del **90 % de las organizaciones presentan configuraciones deficientes de postura cloud** según análisis especializados del sector (como Wiz), y alrededor del **43 % de los incidentes se vinculan con vulnerabilidades en APIs** destinadas por los atacantes a exfiltrar información personal (PII) o de salud (PHI).

## Criterios prácticos y controles defensivos

- **Definición previa de alcance técnico y financiero:** antes de aprovisionar almacenamiento o cómputo adicional en la nube, evaluar el alcance real de negocio, el ciclo contractual (generalmente plurianual para optimizar tarifas) y las políticas de retención, evitando costos inoficiosos por sobreaprovisionamiento sin gobierno.
- **Delimitación contractual de la responsabilidad compartida:** documentar en la matriz de riesgos y contratos con proveedores cloud dónde termina la cobertura y certificación del proveedor y qué controles quedan bajo administración directa del equipo interno (IAM, cifrado, respaldos independientes, reglas de red y APIs).
- **Contingencia híbrida para operaciones críticas:** evaluar esquemas híbridos o multirregión para procesos cuya detención total resulte inaceptable ante caídas masivas de un proveedor cloud o fallos de conectividad local, probando periódicamente los procedimientos de conmutación y restablecimiento.
- **Sincronización continua de certificados y reglas de seguridad:** automatizar el inventario, monitoreo de vencimiento y alineación de certificados TLS/mTLS y políticas de seguridad entre la infraestructura local y los servicios cloud para prevenir caídas de integración o exposición de canales.
- **Priorización de identidad, configuración y seguridad de APIs:** concentrar los esfuerzos de arquitectura y auditoría cloud en los tres vectores de mayor siniestralidad demostrada: endurecimiento de IAM con mínimo privilegio, revisión automatizada de configuraciones de servicios y aseguramiento integral de todas las APIs expuestas.
