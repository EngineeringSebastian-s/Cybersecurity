# Amenazas en la nube, gobierno de identidades (IAM y Zero Trust), protección de datos y DevSecOps

- **Área temática:** Nube, contenedores y blockchain
- **Fecha de referencia:** 2026-11-13
- **Conceptos y herramientas clave:** Credential Stuffing, OAuth, Session Hijacking, Cryptojacking, seguridad en Kubernetes, Amazon S3, IAM, mínimo privilegio, RBAC, ABAC, MFA, Zero Trust, Conditional Access, Passwordless, Security Groups, NSG, WAF, VPN, Bastion Host, microsegmentación, KMS, HSM, DLP, tokenización, Data Masking, CSPM, CASB, DRP, RPO, RTO, DevSecOps (SAST, DAST, Secret Scanning, IaC, CI/CD).
- **Práctica relacionada:** [SeguridadAlmacenamientoNube](../../../SeguridadAlmacenamientoNube/)

## Síntesis conceptual

En las arquitecturas modernas de computación en la nube, el vector determinante de compromiso rara vez proviene de vulnerabilidades en el hardware del centro de datos; por el contrario, cerca del 94 % de los ciberataques involucran el factor humano bajo la forma de configuraciones erróneas, reutilización de contraseñas, concesión imprudente de permisos delegados o exposición accidental de repositorios y credenciales. Esta evidencia operativa fundamenta la distinción crítica del modelo de responsabilidad compartida entre la **seguridad de la nube** (obligación del proveedor sobre las instalaciones físicas, redes troncales e hipervisores) y la **seguridad en la nube** (obligación indelegable del cliente sobre el gobierno de identidades, la configuración de buckets de almacenamiento como Amazon S3, la protección de sus datos y el aseguramiento de sus cargas de trabajo).

Para contrarrestar amenazas específicas del entorno distribuido como el *credential stuffing*, el abuso de autorizaciones OAuth, el secuestro de tokens de sesión, el *cryptojacking* y la explotación de clústeres de Kubernetes, la ingeniería defensiva debe desplegar una arquitectura multicapa regida por el paradigma **Zero Trust**. Dicha defensa articula el principio de mínimo privilegio en IAM (mediante RBAC, ABAC, acceso condicional y autenticación resistente al *phishing*), el aislamiento de red con microsegmentación y cortafuegos de aplicación (WAF), el gobierno criptográfico del dato (KMS, HSM, DLP, tokenización y enmascaramiento), la supervisión continua de postura (CSPM y CASB), métricas probadas de resiliencia (RPO y RTO) y la integración automatizada de seguridad desde el inicio del ciclo de desarrollo (**DevSecOps**).

## Desarrollo técnico y normativo

### 1. Taxonomía de amenazas en entornos Cloud y análisis de incidentes reales

A diferencia de las intrusiones tradicionales orientadas a romper perímetros de red, los atacantes en la nube explotan identidades válidas, tokens activos y errores de configuración:

1. **Credential Stuffing (relleno de credenciales):** inyección masiva y automatizada de pares usuario/contraseña provenientes de filtraciones previas en plataformas externas para autenticar accesos ilegítimos contra consolas críticas como Microsoft 365, AWS, Google Cloud Console o Google Workspace. Su efectividad radica en el hábito humano de reutilizar contraseñas entre cuentas personales y corporativas.
2. **Abuso de permisos OAuth (*Consent Phishing*):** el protocolo OAuth permite autorizar el acceso delegado entre aplicaciones sin compartir credenciales primarias. En este ataque, una aplicación maliciosa o falsa integración solicita alcances (*scopes*) excesivos sobre correo electrónico, calendario, OneDrive o Google Drive; si el usuario acepta el consentimiento, el atacante adquiere acceso persistente por API sin conocer la contraseña.
3. **Secuestro de sesiones (*Session Hijacking*) y robo de tokens:** sustracción de *cookies*, identificadores de sesión o tokens criptográficos de autenticación/autorización (como JWT o tokens OAuth). Mientras el robo de una contraseña aún puede ser detenido por un segundo factor en el inicio de sesión, el robo de un **token de sesión válido** permite suplantar una sesión ya autenticada durante su ventana de vigencia, habilitando acceso directo a paneles cloud, movimiento lateral y escalada de privilegios sin reintroducir credenciales.
4. **Cryptojacking:** secuestro silencioso de instancias virtuales o contenedores empresariales para ejecutar procesos intensivos de minería de criptomonedas, degradando el rendimiento operativo y trasladando un impacto financiero directo a la facturación por consumo del cliente.
5. **Ataques a clústeres de Kubernetes:** como plataforma de orquestación encargada de coordinar contenedores, un plano de control de Kubernetes expuesto o mal parametrizado permite a un adversario extraer secretos (*Secrets*), alterar cargas de trabajo o tomar el control completo del clúster.

El estudio comparado de cinco incidentes de alto impacto demuestra cómo convergen estos vectores en organizaciones de primer nivel:

| Incidente de referencia | Año | Vector técnico y fallo de control explotado | Lección arquitectónica central |
|---|---|---|---|
| **Capital One** | 2019 | Vulnerabilidad *Server-Side Request Forgery* (SSRF) combinada con un rol **IAM con permisos excesivos** que permitió listar y extraer datos alojados en buckets de Amazon S3. | Un fallo en capa web escala a brecha masiva cuando los roles IAM incumplen el mínimo privilegio. |
| **Uber** | 2022 | Credenciales comprometidas más ingeniería social y bombardeo de notificaciones push (**fatiga de MFA**) hasta lograr que el colaborador aprobara el acceso. | El MFA basado en notificaciones simples es vulnerable al factor humano; requiere factores resistentes al *phishing*. |
| **Okta** | 2023 | Compromiso en el sistema de gestión de casos de soporte que contenía capturas HTTP (archivos HAR) con **tokens de sesión activos** de clientes. | Los tokens de sesión equivalen a llaves maestras temporales y deben sanitizarse y revocarse con rigor. |
| **Microsoft (Storm-0558)** | 2023 | Sustracción de una **clave criptográfica de firma** (*signing key*) empleada por el actor de amenazas para falsificar tokens de autenticación y acceder a cuentas de correo. | La custodia de llaves criptográficas en HSM/KMS con rotación estricta sostiene toda la confianza federada. |
| **Snowflake (entornos clientes)** | 2024 | Intrusión masiva en cuentas de clientes utilizando credenciales robadas por *infostealers* en instancias donde **no se había exigido MFA** ni restricción de red. | Las credenciales estáticas sin MFA obligatorio ni listas de control por ubicación constituyen un riesgo crítico inmediato. |

### 2. Modelo de responsabilidad compartida aplicado y seguridad en almacenamiento (Amazon S3)

La frontera operativa del modelo de responsabilidad compartida se resume en una distinción precisa:
- **Seguridad *de* la nube (Proveedor):** resguardo físico de centros de datos, suministro eléctrico, climatización, servidores físicos, red troncal e hipervisores, además de las capas de plataforma o aplicación que administre según el servicio contratado (IaaS, PaaS o SaaS).
- **Seguridad *en* la nube (Cliente):** configuración segura de servicios consumidos, administración de usuarios y roles IAM, políticas de acceso a datos, cifrado del lado del cliente o gestión de llaves propias, seguridad del código y monitoreo de actividad.

Un caso paradigmático ocurre en el almacenamiento de objetos con **Amazon S3**: el proveedor garantiza que el servicio S3 opere con alta durabilidad y aislamiento subyacente, pero si un ingeniero del cliente desactiva los bloqueos públicos o redacta una política permisiva que expone documentos confidenciales a cualquier consulta anónima en internet, **la responsabilidad jurídica y técnica recae íntegramente sobre la empresa cliente**. Para gobernar este riesgo a escala se emplean soluciones de **CSPM (*Cloud Security Posture Management*)**, que auditan de forma continua las cuentas cloud para detectar desvíos de configuración (como buckets S3 públicos o puertos administrativos expuestos), y **CASB (*Cloud Access Security Broker*)**, que actúan como punto de control entre usuarios y servicios SaaS para vigilar aplicaciones OAuth no autorizadas (*Shadow IT*) e impedir fugas de información.

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "DenegarTransporteSinTLS",
      "Effect": "Deny",
      "Principal": "*",
      "Action": "s3:*",
      "Resource": [
        "arn:aws:s3:::corp-datos-confidenciales",
        "arn:aws:s3:::corp-datos-confidenciales/*"
      ],
      "Condition": {
        "Bool": {
          "aws:SecureTransport": "false"
        }
      }
    },
    {
      "Sid": "PermitirLecturaExclusivaRolAplicacion",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::123456789012:role/rol-backend-facturacion"
      },
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn:aws:s3:::corp-datos-confidenciales/reportes/*"
    }
  ]
}
```
*Política ilustrativa de bucket en Amazon S3 alineada con seguridad en la nube: fuerza cifrado en tránsito (HTTPS/TLS) mediante una denegación explícita y acota el acceso bajo mínimo privilegio a un único rol IAM específico y un prefijo determinado, complementando el bloqueo global `BlockPublicAccess`.*

### 3. Gestión de Identidades y Accesos (IAM) y arquitectura Zero Trust

En ausencia de un perímetro físico único, la identidad constituye el plano primario de control:
- **IAM y principio de mínimo privilegio:** administra quién ingresa, qué recursos consulta y qué acciones ejecuta, otorgando únicamente los permisos indispensables para el rol (por ejemplo, permitir al área contable consultar registros financieros sin facultarla jamás para alterar grupos de seguridad de servidores). Queda proscrito el uso de **cuentas administrativas compartidas**, dado que destruye la trazabilidad forense, impide atribuir responsabilidades individuales en auditoría y maximiza el impacto en caso de filtración.
- **RBAC frente a ABAC:** el modelo **RBAC (*Role-Based Access Control*)** asigna permisos estáticos agrupados según el cargo organizacional, mientras que **ABAC (*Attribute-Based Access Control*)** evalúa dinámicamente cada solicitud combinando atributos del sujeto, del recurso y del entorno (ubicación geográfica, cumplimiento del dispositivo, franja horaria y nivel de riesgo).
- **Zero Trust y tecnologías convergentes:** parte de la premisa de **no confiar automáticamente en ningún usuario, dispositivo o red** (sea externa o interna), verificando continuamente cada transacción según su contexto. Se materializa mediante:
  - **Conditional Access (Acceso Condicional):** políticas automatizadas que permiten el ingreso solo desde endpoints corporativos administrados o exigen validación reforzada/bloqueo ante inicios de sesión desde países u horarios inusuales.
  - **Federación de identidades (*Identity Federation* / SSO):** permite emplear una única identidad gobernada centralmente por la organización para autenticarse en múltiples aplicaciones empresariales sin dispersar contraseñas independientes.
  - **MFA y autenticación Passwordless:** reemplazo progresivo de contraseñas vulnerables por biometría local, llaves físicas de seguridad (FIDO2/WebAuthn) y credenciales criptográficas vinculadas al dispositivo.

### 4. Seguridad de red en la nube y microsegmentación

La defensa de las comunicaciones en entornos cloud combina filtrado por capas y aislamiento interno para neutralizar el **movimiento lateral** (desplazamiento de un atacante hacia otros servidores internos tras obtener un acceso inicial):
- **Security Groups y NSG (*Network Security Groups*):** operan como firewalls virtuales en capas de red y transporte (direcciones IP, puertos y protocolos) asociados directamente a instancias de máquinas virtuales (Security Groups) o a interfaces y subredes virtuales (NSG).
- **WAF (*Web Application Firewall*):** a diferencia del firewall tradicional de red, inspecciona el tráfico en capa de aplicación (HTTP/HTTPS) dirigido a portales web y APIs para detectar y bloquear patrones de **inyección SQL (SQLi)**, **Cross-Site Scripting (XSS)** y automatización maliciosa (*bots*).
- **VPN (*Virtual Private Network*):** establece túneles cifrados para conectar de manera segura a colaboradores remotos o sedes físicas con la red privada virtual en la nube.
- **Bastion Host:** servidor intermedio endurecido y estrictamente auditado que actúa como único punto controlado de salto para tareas administrativas (SSH/RDP), evitando exponer puertos de gestión directamente a internet en los servidores productivos.
- **Microsegmentación:** división de la arquitectura en zonas lógicas granulares y aisladas (por ejemplo, separando frontal web, capa de aplicación, motor de base de datos y sistema de nómina), de modo que el compromiso eventual de un servidor público impida al intruso comunicarse con las bases de datos críticas.

### 5. Protección del dato, criptografía (KMS/HSM), resiliencia (RPO/RTO) y DevSecOps

La protección del activo informativo y del ciclo de software cierra la arquitectura defensiva en cinco frentes:

1. **Clasificación de la información:** categorización previa en niveles **Pública** (folletos comerciales), **Interna** (procedimientos operativos), **Confidencial** (nómina o datos de clientes) y **Restringida** (credenciales maestras o llaves criptográficas) para aplicar salvaguardas proporcionales.
2. **Cifrado y custodia de llaves (KMS y HSM):** el cifrado en tránsito y en reposo resulta inútil si las llaves criptográficas se almacenan en directorios accesibles o junto a los datos cifrados. Su ciclo de vida debe gobernarse con **KMS (*Key Management Service*)** para administración, políticas de uso y rotación de claves, y **HSM (*Hardware Security Module*)** cuando se requiere custodia y procesamiento criptográfico dentro de hardware dedicado resistente a intrusión física o lógica.
3. **Prevención de exposición de datos sensibles (DLP, Tokenización y Data Masking):**

| Mecanismo | Operación técnica sobre el dato | Escenario principal de aplicación |
|---|---|---|
| **DLP** (*Data Loss Prevention*) | Inspecciona flujos en endpoints, red y correo para detectar y bloquear la salida no autorizada de información clasificada | Impedir que un colaborador envíe una base de clientes a un correo personal o la suba a repositorios externos |
| **Tokenización** | Sustituye el dato sensible original por un identificador aleatorio (*token*) sin valor matemático intrínseco, resguardando la correspondencia en una bóveda controlada | Procesamiento de números de tarjetas de pago (PAN) o identificadores críticos sin almacenar el valor real en las aplicaciones |
| **Data Masking** (Enmascaramiento) | Oculta total o parcialmente la representación visible de los caracteres (de forma dinámica según rol o estática en copias) | Mostrar solo caracteres parciales de un correo/documento a soporte nivel 1 o poblar entornos de pruebas y analítica sin exponer datos reales |

4. **Resiliencia, recuperación y métricas RPO / RTO:** frente al *ransomware* o desastres operativos, la continuidad del negocio (BCP) y el **DRP (*Disaster Recovery Plan*)** se apoyan en *snapshots* (capturas puntuales de estado) y *backups* aislados, inmutables y **verificados mediante simulacros periódicos de restauración**. Dos métricas gobiernan el diseño técnico:
   - **RPO (*Recovery Point Objective*):** pérdida máxima de datos tolerable medida en tiempo hacia atrás desde el incidente (por ejemplo, un RPO de 4 horas exige respaldos o replicación que garanticen no perder más de las últimas 4 horas de transacciones).
   - **RTO (*Recovery Time Objective*):** tiempo máximo admisible que puede tardar la organización en restablecer el servicio operativo tras la interrupción.
5. **DevSecOps (*Shift-Left Security*):** desplaza la seguridad desde una revisión tardía previa a producción hacia una práctica automatizada y continua a lo largo de todo el *pipeline* de integración y despliegue continuo (**CI/CD**):
   - **SAST (*Static Application Security Testing*) y análisis de dependencias:** inspección temprana del código fuente, librerías de terceros e imágenes de contenedores antes de compilar o desplegar.
   - **DAST (*Dynamic Application Security Testing*):** pruebas automatizadas contra la aplicación en ejecución para identificar fallos explotables en tiempo real.
   - **Secret Scanning y gestión de secretos:** bloqueo automático en repositorios Git ante intentos de introducir contraseñas, certificados o claves API directamente en el código fuente (*hardcoded secrets*), exigiendo el consumo dinámico desde gestores de secretos.
   - **Seguridad en IaC (*Infrastructure as Code*):** validación estática de plantillas declarativas de infraestructura cloud para corregir permisos abiertos o recursos sin cifrado antes del despliegue real.

## Criterios prácticos y controles defensivos

- **Adopción de MFA resistente a fatiga y protección de sesiones:** sustituir notificaciones push simples por coincidencia numérica o llaves FIDO2/*Passwordless*, acotar el tiempo de vida de los tokens de sesión y restringir la aprobación de aplicaciones OAuth de terceros por parte de usuarios finales (apoyándose en políticas IAM y CASB).
- **Erradicación de cuentas compartidas y auditoría con CSPM:** asignar identidades nominales individuales con privilegios temporales (*Just-in-Time*) para tareas administrativas y ejecutar controles automatizados de postura (CSPM) que bloqueen de raíz cualquier bucket S3 público o clúster de Kubernetes expuesto.
- **Separación estricta entre datos cifrados y llaves criptográficas:** administrar todas las claves de cifrado mediante servicios KMS/HSM con políticas de acceso independientes de los administradores de almacenamiento, y eliminar cualquier credencial embebida en código fuente mediante *Secret Scanning* en CI/CD.
- **Contención del movimiento lateral en red:** prohibir la exposición directa de puertos de administración (SSH/RDP) a internet empleando Bastion Hosts o túneles seguros con MFA, proteger APIs y aplicaciones web tras un WAF y aislar bases de datos críticas con microsegmentación.
- **Validación empírica de RPO y RTO:** no asumir que la mera existencia de copias de seguridad garantiza la recuperación; ejecutar pruebas programadas de restauración completa desde respaldos aislados para comprobar que los tiempos reales cumplen el RTO y RPO comprometidos con el negocio.
