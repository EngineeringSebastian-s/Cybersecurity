# Protección de datos personales, marco regulatorio europeo (RGPD) y Esquema Nacional de Seguridad

- **Área temática:** Protección de datos, RGPD y ciberdelitos
- **Fecha de referencia:** 2026-10-14
- **Conceptos y herramientas clave:** Dato personal, autodeterminación informativa, ciclo de vida del dato, amenaza interna, RGPD, LOPDGDD, Directiva NIS, principios del tratamiento, derechos ARCO-POL, responsable y encargado, ENS, ISO/IEC 27001
- **Práctica relacionada:** [ProteccionDatosPersonales](../../../ProteccionDatosPersonales/)

## Síntesis conceptual

La ciberseguridad contemporánea trasciende la operación puramente instrumental de redes y servidores para articular simultáneamente tres dimensiones inseparables: técnica, organizacional y jurídica. Cuando una organización sufre un incidente, la problemática no concluye con la restauración operativa de la infraestructura, sino que abre un frente de responsabilidad legal y ética determinado por la naturaleza de los datos comprometidos, la legitimidad para tratarlos, la eficacia real de las salvaguardas implementadas y las obligaciones contractuales adquiridas frente a los titulares. En consecuencia, el desconocimiento de la norma no exime de responsabilidad sancionatoria ni patrimonial, y una documentación deficiente de procesos, riesgos e incidentes constituye en sí misma una vulnerabilidad organizacional.

Bajo este paradigma, la protección de datos personales deja de concebirse como la mera custodia informática de bases de datos para entenderse como la tutela de derechos fundamentales de las personas físicas: intimidad, privacidad, *habeas data*, autodeterminación informativa y dignidad humana. Mientras el ámbito jurídico establece los límites, deberes y bases de legitimación sobre el uso de la información, la ingeniería de seguridad tiene la función crítica de traducir dichas obligaciones abstractas en controles tecnológicos verificables (gestión de identidades, autenticación multifactor, cifrado, integridad criptográfica, trazabilidad de auditoría y monitoreo continuo) a lo largo de todo el ciclo de vida del dato.

## Desarrollo técnico y normativo

### Naturaleza técnico-jurídica del dato personal y su ciclo de vida

En términos técnico-jurídicos, un **dato personal** es cualquier información capaz de identificar de manera directa o indirecta a una persona física determinada o determinable. Esta definición abarca tanto atributos identificativos explícitos (nombre, documento de identidad, correo electrónico, teléfono o dirección postal) como metadatos técnicos y registros conductuales o fisiológicos (dirección IP, identificador IMEI de un terminal móvil, cookies de sesión, coordenadas de geolocalización GPS, patrones biométricos, historial clínico y movimientos financieros). En investigaciones periciales e ingeniería forense, trazas técnicas aparentemente neutras como una dirección IP o un IMEI vinculan de forma inequívoca acciones digitales con un individuo concreto.

El fundamento constitucional de este derecho evolucionó desde la necesidad histórica de limitar el poder del Estado y de las corporaciones sobre la esfera privada de los ciudadanos. Doctrinalmente (como recoge la Sentencia `STC 292/2000` del Tribunal Constitucional español), se transitó desde una noción de **privacidad reactiva** (entendida únicamente como el derecho a no ser molestado) hacia una **privacidad proactiva** o poder de disposición y control sobre quién recolecta los datos personales, bajo qué condiciones los procesa y con qué finalidad los utiliza.

La protección efectiva exige aplicar salvaguardas desde el diseño en las seis etapas del **ciclo de vida del dato**, superando el error común de asumir que la seguridad inicia recién cuando el registro ingresa en un motor de base de datos:

1. **Recolección:** captura legítima, informada y acotada estrictamente a los atributos indispensables.
2. **Almacenamiento:** resguardo cifrado, control de acceso basado en roles y endurecimiento de repositorios.
3. **Procesamiento:** uso interno ajustado exclusivamente a la finalidad autorizada por el titular.
4. **Transferencia:** transmisión protegida hacia terceros o sistemas externos únicamente bajo cobertura legal y contractual.
5. **Conservación:** retención limitada al periodo necesario para cumplir el propósito que motivó su captura.
6. **Eliminación o destrucción:** supresión efectiva, verificable e irreversible en bases de datos y soportes físicos, fase habitualmente incumplida en listas comerciales y sistemas heredados.

### Amenaza interna, corresponsabilidad y puente jurídico-tecnológico

Un incidente de ciberseguridad y protección de datos no requiere necesariamente un actor externo que vulnere el perímetro. El **riesgo interno** (*insider threat*) se materializa cuando personal con acceso legítimo dentro de la organización extrae, copia o desvía información fuera de los controles institucionales establecidos:

- **Desviación de finalidad y fuga comercial:** la descarga de una base de datos institucional (por ejemplo, registros académicos o de clientes) por parte de un funcionario para cederla o comercializarla con fines publicitarios quebranta los acuerdos de confidencialidad (NDA) y expone tanto al infractor directo como a la entidad custodia a procesos legales, fácilmente rastreables mediante técnicas como el uso de alias o subdirecciones de correo electrónico.
- **Extracción hacia equipos y nubes personales:** trasladar bases de datos financieras o corporativas hacia computadores domésticos o sincronizarlas con cuentas personales de almacenamiento en la nube (como instancias particulares de OneDrive) anula los controles físicos y lógicos del activo corporativo (bloqueo de puertos USB, contraseñas de BIOS/UEFI, agentes EDR y políticas DLP). Además, impide garantizar el borrado efectivo tras la desvinculación laboral del empleado y compromete por omisión de supervisión al responsable del área.

Para cerrar estas brechas, la organización debe articular el binomio jurídico-técnico: el marco legal define quién puede acceder a un conjunto de datos y para qué fines, mientras que el ingeniero materializa esa política mediante controles de gestión de identidades y accesos (IAM), control de acceso basado en roles (RBAC), autenticación multifactor (MFA), cifrado en tránsito y en reposo, funciones *hash* para control de integridad y registros inmutables de auditoría.

### Marco europeo y español: Constitución, RGPD, LOPDGDD y Directiva NIS

El ecosistema regulatorio europeo constituye el estándar internacional de referencia que ha inspirado la modernización legislativa en América Latina. Su arquitectura normativa se apoya en cuatro pilares complementarios:

- **Antecedentes y mandato constitucional:** el Convenio Europeo de Derechos Humanos (1950) consagró la protección de la vida privada, familiar y la correspondencia; por su parte, el **artículo 18.4 de la Constitución Española** ordena que la ley limite el uso de la informática para garantizar el honor, la intimidad personal y familiar de los ciudadanos y el pleno ejercicio de sus derechos.
- **RGPD (Reglamento (UE) 2016/679):** adoptado en 2016 y de aplicación obligatoria en toda la Unión Europea desde el **25 de mayo de 2018** (compuesto por 99 artículos), unifica la protección de las personas físicas frente al tratamiento de sus datos personales ante fenómenos de recolección masiva en tiempo real, perfilamiento algorítmico y manipulación conductual a gran escala (como evidenció el caso Cambridge Analytica).
- **LOPDGDD (Ley Orgánica 3/2018):** legislación nacional española de Protección de Datos Personales y garantía de los derechos digitales que adapta, desarrolla y complementa las disposiciones del RGPD en el ordenamiento interno, bajo la supervisión sancionadora de la Agencia Española de Protección de Datos (**AEPD**).
- **Directiva NIS (Seguridad de las Redes y Sistemas de Información):** extiende las obligaciones regulatorias desde el dato hacia la infraestructura tecnológica que lo soporta. Cumplir formalmente con cláusulas documentales de privacidad sobre una red vulnerable carece de eficacia real; la conformidad jurídica exige resiliencia técnica en los sistemas subyacentes.

### Roles, principios rectores y bases de licitud en el RGPD

Para estructurar responsabilidades técnicas y contractuales, el RGPD distingue tres figuras esenciales:

| Figura del RGPD | Definición técnico-jurídica | Implicación operativa y contractual |
|---|---|---|
| **Interesado (Titular)** | Persona física identificada o identificable a quien pertenecen los datos personales. | Conserva la titularidad y el control sobre su información; la entrega de datos a una plataforma nunca transfiere su propiedad. |
| **Responsable del tratamiento** | Persona física o jurídica, autoridad o entidad que decide **qué** datos recolectar, **para qué** finalidad y **cómo** tratarlos. | Asume la responsabilidad principal frente a la autoridad de control y los titulares, incluso cuando delega la infraestructura tecnológica. |
| **Encargado del tratamiento** | Tercero (por ejemplo, un proveedor SaaS o de nube pública) que trata datos personales **por cuenta y siguiendo instrucciones** del responsable. | No es dueño de los datos ni puede usarlos para fines propios; su relación exige un contrato formal de encargo de tratamiento con garantías técnicas verificadas. |

Todo tratamiento regulado por el RGPD debe regirse por seis principios de observancia obligatoria, cuya correspondencia directa con controles de ingeniería define la arquitectura de software seguro:

| Principio del RGPD | Exigencia normativa | Traducción en arquitectura e ingeniería |
|---|---|---|
| **Licitud, lealtad y transparencia** | Contar con base jurídica válida y comunicar de forma clara e inteligible el destino real de los datos sin engaños. | Avisos de privacidad granulares, trazabilidad de autorizaciones y prohibición de captura oculta de telemetría identificable. |
| **Limitación de la finalidad** | Tratar los datos exclusivamente para los propósitos determinados, explícitos y legítimos informados en la recolección. | Segregación lógica de bases de datos por dominio funcional y bloqueo de reutilización comercial no consentida. |
| **Minimización de datos** | Solicitar y almacenar únicamente los atributos estrictamente necesarios para ejecutar la operación (evitar pedir género o fecha de nacimiento para despachar una compra básica). | Diseño austero de esquemas de bases de datos y formularios, reduciendo la superficie de impacto ante una eventual filtración. |
| **Exactitud y limitación de conservación** | Mantener la información actualizada y suprimirla o anonimizarla cuando deje de ser necesaria para su fin inicial. | Políticas automatizadas de retención (*TTL*), purga programada de registros históricos y flujos de actualización de datos. |
| **Integridad y confidencialidad** | Garantizar seguridad adecuada contra el tratamiento no autorizado o ilícito y contra su pérdida, destrucción o daño accidental. | Controles IAM, MFA, cifrado robusto, verificación de integridad mediante *hashing*, control de cambios y monitoreo continuo. |
| **Responsabilidad proactiva (*Accountability*)** | No basta con cumplir la norma; la organización debe estar en capacidad permanente de **demostrar** dicho cumplimiento. | Políticas documentadas, bitácoras de auditoría, análisis formales de riesgos, evaluaciones periódicas y evidencias verificables. |

La **licitud del tratamiento** requiere ampararse en una base legal válida: la ejecución de un contrato, el cumplimiento de una obligación legal, la satisfacción de un interés legítimo debidamente ponderado frente a los derechos del individuo o el **consentimiento del interesado**, el cual debe ser una manifestación de voluntad **libre, específica, informada e inequívoca**.

Asimismo, el reglamento prohíbe por regla general almacenar **categorías especiales de datos** (datos especialmente protegidos) por su alto potencial discriminatorio: origen étnico o racial, opiniones políticas, convicciones religiosas o filosóficas, afiliación sindical, datos genéticos (ADN), datos biométricos dirigidos a identificar de manera unívoca y datos relativos a la salud. Su tratamiento solo es admisible bajo excepciones tasadas y estrictamente justificadas (como la gestión de historias clínicas por parte de una institución hospitalaria, nunca por un comercio minorista).

### Derechos del interesado y deberes del responsable y del encargado

El marco normativo otorga al titular mecanismos exigibles de forma ágil, gratuita y sin dilaciones indebidas para controlar su información personal:

- **Derecho de acceso:** conocer si sus datos están siendo tratados, con qué finalidad y obtener copia de la información almacenada junto con el canal claro para ejercer sus garantías.
- **Derecho de rectificación:** exigir la corrección inmediata de datos inexactos, desactualizados o incompletos.
- **Derecho de supresión (derecho al olvido):** solicitar el borrado definitivo de sus datos cuando ya no sean necesarios para la finalidad original, se retire el consentimiento o resulten inadecuados, excesivos o ilícitos.
- **Derecho a la portabilidad:** recibir los datos proporcionados en un formato estructurado y transferirlos directamente de un prestador de servicios a otro (por ejemplo, entre entidades financieras o centros de salud) sin pérdida de continuidad histórica.

De forma correlativa, sobre el responsable y el encargado recaen cuatro deberes operativos centrales:

1. **Deber de confidencialidad y secreto:** impedir el acceso visual o lógico de terceros no autorizados (evitar exposición en pantallas abiertas, restringir bases de datos y ejecutar destrucción permanente o borrado seguro de soportes ópticos, memorias y discos antes de desechar equipos).
2. **Deber de diligencia (Considerando 81 del RGPD):** seleccionar únicamente encargados del tratamiento que ofrezcan garantías suficientes de conocimientos especializados, fiabilidad y recursos para aplicar medidas técnicas y organizativas conformes al reglamento. En caso de que un proveedor SaaS de nómina o recursos humanos sufra un ataque de *ransomware* que filtre datos de empleados, la sanción administrativa recae sobre la empresa **responsable** si omitió suscribir el contrato de encargo de tratamiento y verificar previamente la postura de seguridad del proveedor.
3. **Seguridad del tratamiento:** implementar controles técnicos acordes al riesgo, respaldados mediante adhesión a códigos de conducta y esquemas de certificación reconocidos.
4. **Deber de notificación de brechas:** ante una violación de seguridad de los datos personales, notificar en primer término a la autoridad de control competente y, cuando entrañe alto riesgo, comunicar a los titulares afectados tanto las medidas correctivas adoptadas por la entidad como las acciones preventivas que el propio usuario debe ejecutar (cambio inmediato de credenciales, monitoreo de cuentas o revocación de accesos).

### Esquema Nacional de Seguridad (ENS) frente a ISO/IEC 27001

En el tránsito desde la privacidad del dato hacia la seguridad integral de los sistemas administrativos, el **Esquema Nacional de Seguridad (ENS)** establece el marco regulatorio de obligado cumplimiento para las administraciones del sector público español y para toda empresa privada proveedora de soluciones tecnológicas al Estado. Aunque comparte fundamentos con el estándar internacional **ISO/IEC 27001**, ambos instrumentos poseen naturaleza y alcance distintos:

| Criterio de comparación | ISO/IEC 27001 | Esquema Nacional de Seguridad (ENS) |
|---|---|---|
| **Naturaleza del marco** | Norma internacional para implantar un Sistema de Gestión de Seguridad de la Información (SGSI). | Marco regulatorio legal con requisitos y medidas concretas de seguridad. |
| **Ámbito de obligatoriedad** | Adopción voluntaria o por exigencia comercial en organizaciones públicas y privadas de cualquier sector. | Obligatorio por ley para el sector público y los proveedores privados que le prestan servicios. |
| **Enfoque metodológico** | Basado en la evaluación de riesgos definida por el contexto de negocio de cada organización. | Basado en la **categorización de los sistemas** (Básica, Media o Alta) y la aplicación tasada de medidas proporcionales. |
| **Mecanismo de validación** | Auditoría externa conducente a una certificación formal del SGSI. | Auditoría de conformidad obligatoria según la categoría asignada al sistema dentro del esquema regulatorio. |

La operación del ENS se articula como un ciclo continuo de seis fases: **categorización del sistema**, **análisis de riesgos**, **selección de medidas de seguridad**, **implementación técnica y organizativa**, **auditoría y evaluación de conformidad**, y **mejora continua**.

## Criterios prácticos y controles defensivos

- **Privacidad desde el diseño y minimización en formularios:** auditar cada campo de captura en aplicaciones web, comercios electrónicos y APIs para eliminar atributos superfluos que incrementen innecesariamente el impacto regulatorio y reputacional ante una brecha.
- **Separación estricta de entornos corporativos y personales:** prohibir contractual y técnicamente la descarga de datos institucionales en estaciones domésticas y bloquear la sincronización de cuentas personales de almacenamiento en la nube dentro de equipos corporativos endurecidos.
- **Formalización y auditoría de encargados del tratamiento (Cloud/SaaS):** suscribir contratos de encargo de tratamiento antes de alojar datos personales en infraestructuras de terceros, exigiendo evidencias de controles de seguridad, cifrado y planes de respuesta frente a *ransomware*.
- **Gobernanza del borrado y retención:** automatizar políticas de depuración y destrucción segura de soportes al finalizar la finalidad del tratamiento o la relación laboral, verificando que las bajas de usuarios y las solicitudes de supresión se propaguen efectivamente a todos los repositorios.
- **Evidencia continua para responsabilidad proactiva (*Accountability*):** mantener actualizados los inventarios de activos de información, registros de actividades de tratamiento, matrices de riesgo, bitácoras de acceso (IAM/MFA) e informes de auditoría interna y externa para demostrar diligencia efectiva ante cualquier requerimiento regulatorio.
