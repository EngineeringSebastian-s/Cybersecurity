# Marco normativo colombiano de protección de datos, delitos informáticos y estándares internacionales (ISO/IEC 27001 y NIST CSF)

- **Área temática:** Normativas, cumplimiento y auditoría
- **Fecha de referencia:** 2026-11-04
- **Conceptos y herramientas clave:** Ley 1581 de 2012, Decreto 1074 de 2015, Ley 1266 de 2008, Ley 1273 de 2009 (Art. 269A y ss.), Ley 1712 de 2014, Circular Externa 003 de la SIC, RNBD, CONPES (3701, 3854, 3995), derechos ARCO, ISO/IEC 27001, ISO/IEC 27002, ISO/IEC 27005, ISO/IEC 13335, NIST CSF 2.0, NIST SP 800-30, COBIT, ITIL, MAGERIT v3, MEHARI, MARISMA.
- **Práctica relacionada:** [GobiernoPoliticasSeguridad](../../../GobiernoPoliticasSeguridad/)

## Síntesis conceptual

La gobernanza de la ciberseguridad exige distinguir con rigor jurídico y técnico entre cuatro categorías de instrumentos que suelen confundirse en la práctica empresarial: la ley, la norma técnica, el marco de referencia y la buena práctica operativa. Mientras una ley emana del poder legislativo y resulta de cumplimiento obligatorio bajo amenaza de sanción administrativa o penal dentro de su jurisdicción, una norma como ISO/IEC 27001 establece requisitos auditables y certificables para un Sistema de Gestión de Seguridad de la Información (SGSI), un marco como NIST Cybersecurity Framework (CSF) aporta una estructura flexible para gestionar el riesgo cibernético, COBIT orienta el gobierno corporativo de información y tecnología, e ITIL ordena la gestión de servicios de TI. Las organizaciones maduras articulan estos instrumentos de manera simultánea reconociendo que la custodia técnica de una base de datos jamás transfiere la propiedad de la información personal a la empresa: en virtud del derecho fundamental a la autodeterminación informativa, el dato continúa perteneciendo a su titular.

En el ordenamiento colombiano, este ecosistema se articula sobre el régimen general de protección de datos personales (Ley 1581 de 2012 y Decreto 1074 de 2015), el habeas data financiero (Ley 1266 de 2008), la transparencia estatal (Ley 1712 de 2014), la tipificación penal de los atentados contra la confidencialidad, integridad y disponibilidad de los sistemas (Ley 1273 de 2009) y los lineamientos de política pública de seguridad digital (documentos CONPES). Cumplir este entramado regulatorio trasciende la redacción de avisos jurídicos y se convierte en un problema directo de arquitectura de seguridad y gestión sistemática de riesgos: cada exigencia legal de finalidad, consentimiento, acceso restringido, retención acotada y responsabilidad ante terceros debe traducirse en controles tecnológicos verificables y respaldados por evidencia de auditoría.

## Desarrollo técnico y normativo

### 1. Taxonomía regulatoria: ley, norma, marco de referencia y buena práctica

En arquitectura y auditoría de seguridad, cada instrumento cumple un rol específico y no intercambiable. Emplear un marco operativo no exime del cumplimiento legal, del mismo modo que cumplir mínimos legales no equivale a contar con un sistema de gestión certificable.

| Categoría | Instrumento representativo | Naturaleza y obligatoriedad | Certificabilidad por tercera parte | Propósito técnico y organizacional |
|---|---|---|---|---|
| **Ley / Regulación** | Ley 1581 de 2012, Ley 1273 de 2009 | Obligatoria e inexcusable en su jurisdicción y ámbito material | No aplica (sujeta a inspección, vigilancia, multas o penas judiciales) | Garantizar derechos fundamentales, regular sectores críticos y tipificar conductas punibles |
| **Norma técnica de gestión** | ISO/IEC 27001 (apoyada en ISO/IEC 27002) | Voluntaria en origen; exigible por contrato, licitación o regulación sectorial | Sí, mediante organismo acreditado de auditoría externa | Establecer, implementar, mantener y mejorar continuamente un SGSI basado en riesgos |
| **Marco de ciberseguridad** | NIST CSF 2.0 / NIST SP 800-30 | Voluntario en el sector privado; gratuito y de adopción abierta | No certificable oficialmente por entidad acreditada (admite autoevaluación o atestación) | Estructurar la madurez de capacidades para gobernar, identificar, proteger, detectar, responder y recuperar |
| **Marco de gobierno TI** | COBIT | Voluntario, adoptado en gobierno corporativo y auditoría de sistemas | Certificaciones orientadas a profesionales; evaluación de capacidad de procesos | Alinear las inversiones, los flujos de información y el control de proyectos TI con los objetivos del negocio |
| **Buena práctica de servicios** | ITIL (articulable con ISO/IEC 20000) | Voluntaria (estándar ISO/IEC 20000 sí admite certificación del sistema de servicios) | No como biblioteca ITIL aislada (sí bajo ISO/IEC 20000) | Administrar el ciclo de vida del servicio TI, gestión de configuración (CMDB), incidentes y soporte |

### 2. Régimen colombiano de protección de datos, información pública y política digital

El marco jurídico nacional estructura la protección de la información alrededor de leyes estatutarias, sectoriales y directrices de política pública:

1. **Ley Estatutaria 1581 de 2012 y Decreto Único Reglamentario 1074 de 2015:** constituyen la piedra angular de la protección de datos personales en Colombia. Aplican de manera obligatoria a toda entidad pública o privada que recolecte, almacene, procese, circule o suprima datos personales registrados en cualquier base de datos. Su objeto es salvaguardar el derecho constitucional a conocer, actualizar y rectificar la información recolectada y garantizar la autodeterminación informativa sobre tres pilares:
   - **Consentimiento previo, expreso e informado:** queda proscrita la captación arbitraria o tácita de datos. El titular debe otorgar autorización verificable (escrita, oral grabada o mediante conductas inequívocas documentadas en canales digitales) conociendo antes las finalidades exactas del tratamiento.
   - **Derechos del titular (ARCO):** facultan al ciudadano para ejercer el **Acceso** gratuito a sus datos, la **Rectificación** de registros inexactos o incompletos, la **Cancelación** (supresión de la información o revocatoria de la autorización cuando no medie deber legal o contractual de permanencia) y la **Oposición** o reclamo frente a usos no autorizados.
   - **Principio de responsabilidad demostrada (*Accountability*):** obliga a las organizaciones a implementar medidas técnicas, humanas y administrativas comprobables para evitar adulteración, pérdida, consulta o acceso fraudulento.
2. **Responsable frente a Encargado del tratamiento:** de conformidad con la Ley 1581 de 2012, el Decreto 1074 de 2015 y la doctrina vinculante de la **Superintendencia de Industria y Comercio (SIC)**, el **Responsable** es quien decide sobre la base de datos y define las finalidades y condiciones del tratamiento, mientras que el **Encargado** realiza el tratamiento por cuenta del responsable (por ejemplo, un proveedor de almacenamiento o cómputo en la nube). La tercerización tecnológica no traslada la responsabilidad jurídica primaria: la empresa contratante sigue respondiendo ante el titular y ante la SIC. Asimismo, el encargado tiene estrictamente prohibido ampliar finalidades o ejecutar estudios analíticos o estadísticos por iniciativa propia sobre los datos recibidos, salvo que medie instrucción expresa del responsable dentro de la autorización del titular o que la información haya sido sometida previamente a un proceso irreversible de anonimización o disociación que elimine todo vínculo directo o indirecto con personas identificables.
3. **Vigilancia, datos sensibles y RNBD:** la **SIC** ejerce como autoridad nacional de protección de datos con potestad investigativa y sancionatoria. Mediante instrumentos como la **Circular Externa 003** y las instrucciones del Título V de su Circular Única, regula el **Registro Nacional de Bases de Datos (RNBD)**, donde los sujetos obligados inscriben sus bases de datos, políticas de tratamiento y reportes de incidentes de seguridad, e impone estándares reforzados sobre **datos sensibles** (estado de salud, diagnósticos clínicos, biometría, orientación política o religiosa, e información de alta criticidad).
4. **Ley Estatutaria 1266 de 2008 (Habeas Data financiero):** antecedente sectorial enfocado en datos financieros, crediticios, comerciales y de servicios administrados por operadores de bancos de datos (centrales de riesgo) y fuentes de información. Establece reglas estrictas para consultar el comportamiento crediticio, deber de comunicación previa al titular antes de efectuar reportes negativos y prohibición absoluta de divulgar públicamente historiales financieros.
5. **Ley Estatutaria 1712 de 2014 (Transparencia y Acceso a la Información Pública):** regula el principio de máxima publicidad en entidades estatales, órganos de control y particulares que ejercen funciones públicas o prestan servicios públicos (como EPS o instituciones educativas), armonizándolo con las excepciones legales de información clasificada (datos personales privados o sensibles) y reservada (seguridad nacional o defensa).
6. **Política pública nacional de seguridad digital (Documentos CONPES):** la estrategia estatal colombiana evolucionó desde el **CONPES 3701 de 2011** (lineamientos de ciberseguridad y ciberdefensa e institucionalización del colCERT y CSIRT sectoriales), pasando por el **CONPES 3854 de 2016** (Política Nacional de Seguridad Digital orientada a la gestión de riesgos en el entorno socioeconómico), hasta el **CONPES 3995 de 2020** (Política Nacional de Confianza y Seguridad Digital, enfocada en fortalecer capacidades ciudadanas, gobernanza institucional y protección de infraestructuras críticas frente a amenazas emergentes).

Cada vez que una organización diseña un formulario o flujo de captura (por ejemplo, en comercio electrónico), las exigencias legales deben resolverse como decisiones de arquitectura de seguridad:

```yaml
# Lista de verificación arquitectónica por atributo recolectado (Ley 1581 de 2012)
evaluacion_arquitectura_dato:
  finalidad_y_minimizacion:
    pregunta: "¿Para qué proceso exacto se recolecta este campo y es estrictamente necesario?"
    control: "Eliminación de campos superfluos y vinculación explícita con aviso de privacidad"
  proteccion_criptografica:
    pregunta: "¿Cómo se resguarda la confidencialidad e integridad en tránsito y en reposo?"
    control: "TLS 1.2/1.3 en transporte y cifrado simétrico robusto (ej. AES-256) en almacenamiento"
  gobierno_de_acceso:
    pregunta: "¿Qué identidades humanas o de servicio pueden consultar o modificar el registro?"
    control: "IAM centralizado, control de acceso basado en roles (RBAC) y MFA obligatorio"
  ciclo_de_retencion:
    pregunta: "¿Durante cuánto tiempo subsiste la finalidad legal o contractual de conservación?"
    control: "Políticas automatizadas de purga, anonimización irreversible o borrado seguro"
  transferencia_y_encargados:
    pregunta: "¿Con qué terceros o proveedores cloud se transmite el dato y bajo qué límites?"
    control: "Contratos de transmisión de datos con prohibición de uso analítico no autorizado"
```

La trazabilidad entre la obligación jurídica y la capa tecnológica se sintetiza en la siguiente matriz de correspondencia auditable:

| Exigencia normativa (Ley 1581 de 2012 y conexas) | Control técnico de TI asociado | Función dentro de la arquitectura defensiva |
|---|---|---|
| Protección de la información confidencial y sensible | **Cifrado** (en tránsito y en reposo) | Impedir la legibilidad del dato ante interceptación o sustracción del medio físico |
| Acceso exclusivamente autorizado | **IAM** (*Identity and Access Management*) | Gestionar el ciclo de vida de identidades y autenticar sujetos antes de conceder acceso |
| Restricción funcional de usuarios | **RBAC** (*Role-Based Access Control*) | Acotar permisos estrictamente a las funciones del cargo bajo mínimo privilegio |
| Prevención de intrusiones por robo de credenciales | **MFA** (*Multi-Factor Authentication*) | Exigir dos o más factores independientes de verificación de identidad |
| Protección perimetral y de comunicaciones | **Firewall** (red / aplicación) | Filtrar tráfico no autorizado entre segmentos internos y redes externas |
| Trazabilidad de consultas, cambios y eventos | **Logs** (registros de auditoría inmutables) | Reconstruir quién accedió a qué registro, desde dónde y en qué instante exacto |
| Detección temprana de anomalías e intrusiones | **SIEM** o **EDR** | Correlacionar eventos de seguridad en tiempo real y contener amenazas en endpoints |
| Continuidad y restablecimiento ante incidentes | **Backups** (copias de respaldo probadas) | Restaurar la disponibilidad e integridad tras fallos operativos o ataques de *ransomware* |
| Estructura sistemática de gestión del riesgo | **ISO/IEC 27001** o **NIST CSF** | Identificar activos, valorar riesgos y mantener el ciclo de tratamiento continuo |
| Demostración de cumplimiento (*Accountability*) | **Auditoría** interna y externa | Verificar objetivamente la aplicabilidad, el uso legítimo y la eficacia del control |

### 3. Tipificación penal de delitos informáticos: Ley 1273 de 2009

La **Ley 1273 de 2009** adicionó al Código Penal colombiano (Ley 599 de 2000) el **Título VII BIS**, denominado *"De la protección de la información y de los datos"*, erigiendo un bien jurídico tutelado autónomo destinado a preservar integralmente los sistemas que empleen tecnologías de la información y las comunicaciones. Bajo el principio general del derecho según el cual el desconocimiento de la ley no sirve de excusa (*ignorantia juris non excusat*), cualquier prueba técnica, intrusión, suplantación o extracción no autorizada encuadra en tipos penales específicos:

| Artículo (Código Penal) | Tipo penal | Conducta sancionada y alcance técnico |
|---|---|---|
| **Art. 269A** | Acceso abusivo a un sistema informático | Acceder en todo o en parte a un sistema informático sin autorización o por fuera de lo acordado, **esté o no protegido con una medida de seguridad**, o mantenerse dentro de él contra la voluntad de quien tiene legítimo derecho a excluirlo. Pena base: **48 a 96 meses de prisión** (4 a 8 años) y multa de **100 a 1.000 SMLMV**. |
| **Art. 269B** | Obstaculización ilegítima de sistema informático o red | Impedir u obstaculizar sin estar facultado el funcionamiento o el acceso normal a un sistema informático, a los datos allí contenidos o a una red de telecomunicación (incluye ataques DoS/DDoS o bloqueo por sabotaje). |
| **Art. 269C** | Interceptación de datos informáticos | Interceptar sin orden judicial previa datos informáticos en su origen, destino o en el interior de un sistema, o las emisiones electromagnéticas que los transportan (*sniffing* o captura ilícita de tráfico). |
| **Art. 269D** | Daño informático | Destruir, dañar, borrar, deteriorar, alterar o suprimir datos informáticos o un sistema de tratamiento de información sin estar facultado para ello. |
| **Art. 269E** | Uso de software malicioso | Producir, traficar, adquirir, distribuir, vender, enviar, introducir o extraer del territorio nacional software malicioso u otros programas de efectos dañinos (*malware*, *ransomware*, troyanos). |
| **Art. 269F** | Violación de datos personales | Obtener, compilar, sustraer, ofrecer, vender, intercambiar, enviar, comprar, interceptar, divulgar o modificar sin autorización códigos personales o datos contenidos en ficheros o bases de datos con provecho propio o de un tercero. |
| **Art. 269G** | Suplantación de sitios web para capturar datos | Diseñar, desarrollar, traficar, vender, ejecutar, programar o enviar páginas electrónicas, enlaces o ventanas emergentes falsas con el fin de capturar datos personales (aplicable de forma directa a infraestructuras de *phishing*). |
| **Art. 269I / 269J** | Hurto por medios informáticos y transferencia no consentida de activos | Superar medidas de seguridad o manipular sistemas informáticos o mecanismos telemáticos para apoderarse de bienes o lograr transferencias ilícitas de activos patrimoniales en perjuicio de un tercero o entidad financiera. |

En un escenario práctico donde un atacante despliega una campaña de *phishing* suplantando a una entidad bancaria y compromete credenciales de clientes, convergen simultáneamente varios tipos penales de la Ley 1273 de 2009 (como los artículos 269G, 269A, 269F y 269I/269J), además de las obligaciones regulatorias de reporte e investigación de incidentes que recaen sobre la entidad vigilada.

### 4. Comparativa entre ISO/IEC 27001 y NIST Cybersecurity Framework (CSF)

Tanto **ISO/IEC 27001** como **NIST CSF** comparten tres fundamentos metodológicos esenciales:
1. **Orientación al ciberriesgo:** ambos exigen comprender el contexto de negocio mediante análisis de impacto (*Business Impact Analysis*, BIA) y valorar activos combinando probabilidad de ocurrencia y magnitud del impacto, evolucionando gradualmente desde estimaciones cualitativas hacia modelos cuantitativos.
2. **Mitigación basada en controles:** vinculan cada riesgo identificado con salvaguardas organizativas, físicas y técnicas destinadas a llevar la exposición a niveles aceptables.
3. **Monitoreo continuo mediante indicadores (KRI):** reconocen que el perfil de riesgo es dinámico (por ejemplo, al migrar de ventas presenciales a un canal transaccional en línea) y requieren *Key Risk Indicators* (KRI) para vigilar desviaciones en tiempo real.

Sin embargo, presentan diferencias determinantes al momento de definir la estrategia corporativa:

| Criterio de comparación | ISO/IEC 27001 (edición vigente 2022) | NIST Cybersecurity Framework (CSF 1.1 / 2.0) |
|---|---|---|
| **Origen y alcance primario** | Estándar internacional publicado por ISO e IEC para organizaciones de cualquier sector y tamaño | Creado por el NIST (EE. UU.) inicialmente para agencias federales e infraestructuras críticas, adoptado globalmente |
| **Estructura organizativa** | Cláusulas de gestión 4 a 10 (ciclo PHVA: Planear, Hacer, Verificar, Actuar) y Anexo A con **93 controles** en 4 dominios (reestructurando los antiguos 14 dominios y 114 controles de 2013) | Cinco funciones operativas clásicas (**Identificar, Proteger, Detectar, Responder y Recuperar**), ampliadas en **NIST CSF 2.0** con una sexta función transversal: **Gobernar** |
| **Certificación oficial** | **Sí.** Permite auditoría externa acreditada y emisión de certificado formal exigible por clientes, licitaciones y socios | **No.** Carece de esquema oficial de certificación de tercera parte; opera como marco de madurez y referencia técnica |
| **Costo de acceso y adopción** | Norma comercial de pago, más costos asociados a consultoría de implantación y auditorías de certificación y seguimiento | Publicación completamente abierta y gratuita; la inversión se concentra exclusivamente en controles e ingeniería interna |
| **Caso de uso óptimo** | Demostrar conformidad verificable ante terceros, competir en mercados regulados y formalizar un SGSI integral | Elevar con agilidad la madurez operativa de ciberseguridad, estructurar detección/respuesta (DRP/BCP) o preparar el camino hacia ISO/IEC 27001 |

Ambos estándares son altamente compatibles y coexistentes: una organización que estructura sus capacidades operativas sobre las funciones de NIST CSF avanza de forma sustancial en los requisitos técnicos que posteriormente formaliza y audita bajo un SGSI certificado en ISO/IEC 27001.

### 5. Metodologías de análisis y tratamiento de riesgos en infraestructuras críticas

La gestión sistemática del riesgo comprende dos fases secuenciales: el **análisis de riesgos** (estimación estructurada de la magnitud de exposición a partir del inventario de activos valorados según **Confidencialidad, Integridad y Disponibilidad**, amenazas y vulnerabilidades) y el **tratamiento de riesgos** (selección e implantación de salvaguardas). En la fase analítica destacan tres enfoques metodológicos:
- **Enfoque cuantitativo:** emplea modelos matemáticos, series históricas y algoritmos probabilísticos para estimar la frecuencia anualizada de ocurrencia de amenazas y el impacto económico esperado.
- **Enfoque cualitativo:** valora escenarios mediante escalas ordinales (bajo, medio, alto, crítico) incorporando el juicio experto del personal técnico y de negocio; reduce la parálisis por falta de datos actuariales exactos y capta con eficacia requerimientos complejos de sistemas.
- **Enfoque basado en conocimiento (*Baseline*):** aplica catálogos estándar o perfiles probados en sistemas análogos; fue predominante en entornos informáticos iniciales de baja complejidad y hoy subsiste únicamente como línea base mínima.

Concluido el análisis, el tratamiento aplica una de cuatro decisiones estratégicas sobre cada riesgo: **reducir/mitigar** mediante controles, **transferir/compartir** con terceros (seguros o contratos), **eliminar/evitar** suprimiendo la actividad o vector generador, o **aceptar** formalmente el riesgo residual dentro del apetito definido por la dirección, fortaleciendo la resiliencia organizacional. Entre los estándares y metodologías de referencia destacan:
- **Familia ISO/IEC:** **ISO/IEC 13335** (conceptos y modelos fundamentales de gestión de seguridad TI), **ISO/IEC 27001 e ISO/IEC 27002** (requisitos del SGSI y guía de buenas prácticas para los 93 controles) e **ISO/IEC 27005** (directrices específicas para gestión de riesgos de seguridad de la información, heredera de los informes TR 13335-3/4 y BS 7799-3).
- **Estándares gubernamentales e internacionales:** **NIST SP 800-30** (guía estadounidense para evaluación de riesgos en sistemas TI), **AS/NZS 4360** (estándar australiano-neozelandés precursor de ISO 31000), **MAGERIT v3** (metodología abierta española de obligado cumplimiento en administración pública orientada a sistematizar activos, salvaguardas y preparación para auditoría), **MEHARI** (método armonizado francés desarrollado por CLUSIF basado en puntos de control de vulnerabilidades y monitorización continua), **OCTAVE** (enfoque en tres fases centrado en activos críticos y prácticas operativas), **CRAMM** (metodología gubernamental británica en tres etapas) y **MARISMA** (metodología y plataforma especializada mediante metapatrones adaptables para infraestructuras críticas e industriales OT/ICS).

## Criterios prácticos y controles defensivos

- **Rigor normativo en informes y auditorías:** sustentar siempre políticas, matrices de cumplimiento y reclamaciones citando la norma, ley y artículo exactos aplicables al sector (por ejemplo, Art. 269A de la Ley 1273 de 2009 para accesos no autorizados o Ley 1581 de 2012 junto al Decreto 1074 de 2015 para tratamiento de datos), evitando referencias genéricas o ambiguas.
- **Gobernanza sobre encargados en la nube:** incluir en todo contrato con proveedores cloud o de desarrollo cláusulas explícitas de transmisión de datos que delimiten las instrucciones del responsable, prohíban el entrenamiento de modelos o análisis estadísticos no autorizados sobre datos personales y exijan medidas equivalentes de seguridad y notificación inmediata de brechas.
- **Enfoque de auditoría basado en evidencia triple:** preparar cada control de protección de datos para responder ante una inspección interna o de la SIC desde tres dimensiones verificables: *aplicabilidad normativa*, *legitimidad de uso conforme a la finalidad autorizada* y *eficacia demostrada de la medida técnica de seguridad*.
- **Principio de minimización y limitación temporal:** auditar periódicamente formularios web, bases relacionales y repositorios históricos para suprimir campos innecesarios y purgar o anonimizar irreversiblemente aquellos registros cuya finalidad contractual o legal haya expirado.
- **Actualización dinámica de indicadores de riesgo (KRI):** recalibrar el análisis de riesgos y el monitoreo (SIEM/EDR, controles de acceso y pruebas de respaldo) cada vez que la organización incorpore nuevos canales digitales, integraciones con terceros o cambios en el volumen transaccional.
