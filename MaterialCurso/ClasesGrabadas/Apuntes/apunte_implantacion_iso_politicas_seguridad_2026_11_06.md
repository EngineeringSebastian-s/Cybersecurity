# Implantación de ISO/IEC 27001:2022, Declaración de Aplicabilidad (SoA) y gobierno de políticas de seguridad

- **Área temática:** Normativas, cumplimiento y auditoría
- **Fecha de referencia:** 2026-11-06
- **Conceptos y herramientas clave:** ISO/IEC 27001:2022 (cláusulas 4 a 10 y Anexo A: A.5, A.6, A.7, A.8), ISO/IEC 27002:2022, SGSI, tríada CID, Declaración de Aplicabilidad (SoA), riesgo inherente y residual, Directiva NIS (UE 2016/1148), Directiva NIS 2, Real Decreto-ley 12/2018, Real Decreto 43/2021, CSIRT (CCN-CERT, INCIBE-CERT), indicadores de eficacia y evidencia de auditoría.
- **Práctica relacionada:** [GobiernoPoliticasSeguridad](../../../GobiernoPoliticasSeguridad/)

## Síntesis conceptual

La norma internacional ISO/IEC 27001:2022 no constituye una herramienta informática, un cortafuegos ni una lista de compras tecnológicas, sino el estándar de requisitos para establecer, implementar, mantener y mejorar continuamente un Sistema de Gestión de Seguridad de la Información (SGSI). Su tesis rectora sostiene que la preservación de la confidencialidad, integridad y disponibilidad (tríada CID) fracasa cuando se delega exclusivamente al área de sistemas o a soluciones aisladas: un firewall de última generación resulta ineficaz si un colaborador entrega sus credenciales ante un ataque de *phishing*, del mismo modo que el personal capacitado queda expuesto si carece de procedimientos formales de gestión del cambio o si la infraestructura opera con configuraciones inseguras. Por ello, el SGSI articula de manera indisoluble personas, procesos y tecnología a lo largo de una secuencia sistémica: comprensión del contexto, valoración del riesgo, selección justificada de controles, operación, medición mediante indicadores, auditoría objetiva y mejora continua.

Este enfoque de gestión converge de forma directa con las regulaciones modernas de protección de servicios esenciales e infraestructuras críticas, tales como el marco europeo de las Directivas NIS y NIS 2 y su desarrollo normativo (Real Decreto-ley 12/2018 y Real Decreto 43/2021), cuyos principios de supervisión estatal, notificación temprana a equipos CSIRT y exigencia formal de una Declaración de Aplicabilidad (*Statement of Applicability*, SoA) guardan equivalencia funcional con la vigilancia ejercida en Colombia por autoridades como la Superintendencia de Industria y Comercio (SIC) y los CSIRT sectoriales. Bajo esta lógica, auditar o diseñar políticas de seguridad implica demostrar con evidencia verificable por qué cada control del Anexo A resulta aplicable o excluido en función de los riesgos reales del negocio y comprobar que opera con eficacia sostenida en el tiempo.

## Desarrollo técnico y normativo

### 1. Normativa comparada de servicios esenciales e infraestructuras críticas (NIS, NIS 2 y marco iberoamericano)

La regulación contemporánea sobre resiliencia operativa de redes y sistemas de información establece obligaciones estrictas para las organizaciones cuya interrupción afectaría la economía, la seguridad nacional o el bienestar ciudadano (energía, centrales hidroeléctricas, transporte aéreo y marítimo, salud, banca e infraestructura digital):

- **Directiva (UE) 2016/1148 (NIS) y Directiva (UE) 2022/2555 (NIS 2):** fijan medidas jurídicas y técnicas para garantizar un nivel común elevado de ciberseguridad. Alcanzan tanto a **operadores de servicios esenciales** como a **proveedores de servicios digitales**, elevando en NIS 2 las exigencias sobre cadena de suministro, responsabilidad directa de la alta dirección, uso de autenticación robusta y plazos estrictos de reporte.
- **Real Decreto-ley 12/2018 y Real Decreto 43/2021:** transponen y desarrollan la seguridad de redes y sistemas de información en el ámbito hispanoamericano de referencia. Imponen la notificación inmediata de incidentes significativos (afecten redes propias o tercerizadas) a través de autoridades competentes y equipos de respuesta a incidentes de referencia (**CCN-CERT** para sector público, **INCIBE-CERT** para sector privado y ciudadanía, y **ESPDEF-CERT** en el ámbito de defensa).
- **Parámetros obligatorios del Real Decreto 43/2021 y paralelismo con Colombia:** exige formalizar políticas sobre análisis de riesgos propios y de proveedores, catálogo de medidas organizativas, operacionales y técnicas, gestión de personal, adquisición segura de productos, detección de incidentes, planes de continuidad, interconexión de sistemas y registro de actividad de usuarios. Obliga además a designar un **Responsable de Seguridad de la Información** como punto de contacto regulatorio (rol homologable en gobernanza corporativa colombiana a los oficiales de seguridad y protección de datos ante la SIC y el colCERT) y a suscribir formalmente una **Declaración de Aplicabilidad** de medidas de seguridad.
- **Articulación con marcos complementarios:** mientras ISO/IEC 27001 estructura el SGSI, **ISO/IEC 20000 e ITIL** aportan el inventario vivo de activos, pesos y dependencias desde el proceso de gestión de la configuración, y **COBIT** gobierna el control de proyectos tecnológicos y flujos de información.

### 2. Estructura normativa del SGSI en ISO/IEC 27001:2022 (Cláusulas 4 a 10)

El cuerpo obligatorio de ISO/IEC 27001 se organiza desde la cláusula 4 hasta la 10 siguiendo la estructura armonizada de alto nivel y el ciclo **PHVA (Planear, Hacer, Verificar, Actuar)**:

| Cláusula | Fase PHVA | Requisitos medulares y alcance dentro del SGSI |
|---|---|---|
| **4. Contexto de la organización** | Planear | Determinar cuestiones internas y externas (4.1), identificar partes interesadas junto a sus requisitos legales, regulatorios y contractuales (4.2), delimitar el alcance documentado e interfaces (4.3) y establecer el SGSI (4.4). |
| **5. Liderazgo** | Planear | Compromiso activo de la alta dirección (5.1), asignación de presupuesto y roles (5.3), y establecimiento de una **Política de Seguridad de la Información** (5.2) aprobada, comunicada y comprendida por todo el personal, evitando políticas inertes sin difusión real. |
| **6. Planificación** | Planear | El corazón de la norma: definir criterios de aceptación y valoración de riesgos (6.1.2), formular el plan de tratamiento, emitir la **Declaración de Aplicabilidad (SoA)** (6.1.3) y fijar objetivos medibles de seguridad (6.2). |
| **7. Soporte** | Hacer | Proveer recursos (7.1), asegurar competencia técnica (7.2), desarrollar programas continuos de concienciación frente a amenazas como *phishing* e ingeniería social (7.3), definir canales de comunicación (7.4) y controlar la información documentada (7.5). |
| **8. Operación** | Hacer | Ejecutar en la práctica los procesos planificados (8.1), realizar valoraciones periódicas de riesgos ante cambios relevantes (8.2) y materializar el plan de tratamiento del riesgo (8.3), incluyendo el control de procesos contratados externamente. |
| **9. Evaluación del desempeño** | Verificar | Medir la eficacia de los controles mediante métricas e indicadores (9.1), ejecutar **auditorías internas** planificadas con objetividad e imparcialidad antes de las auditorías externas de certificación (9.2) y realizar la revisión periódica por la dirección (9.3). |
| **10. Mejora** | Actuar | Gestionar las **no conformidades** detectadas (10.2) identificando la causa raíz, implementando acciones correctivas proporcionales, verificando su eficacia real y promoviendo la mejora continua del SGSI (10.1). |

Antes de redactar cualquier política o seleccionar controles técnicos, el levantamiento de contexto del numeral 4 exige responder siete interrogantes arquitectónicos que diferencian radicalmente, por ejemplo, las necesidades de un comercio minorista frente a las de una entidad financiera:
1. ¿Cuál es la actividad económica principal y el modelo operativo de la organización?
2. ¿Qué categorías de información maneja (datos personales, sensibles, financieros, propiedad intelectual)?
3. ¿Quiénes son sus clientes, usuarios y partes interesadas?
4. ¿Qué sistemas, aplicaciones e infraestructuras locales o en nube soportan sus procesos?
5. ¿Qué leyes nacionales, sectoriales o internacionales está obligada a cumplir?
6. ¿Con qué proveedores críticos o encargados externos interconecta datos y servicios?
7. ¿Qué panorama concreto de amenazas internas y externas enfrenta su sector?

### 3. Cadena del riesgo, opciones de tratamiento, riesgo residual y Declaración de Aplicabilidad (SoA)

El SGSI protege la **tríada CID**: **Confidencialidad** (acceso exclusivo a personal autorizado, como restringir las nóminas al área de talento humano), **Integridad** (exactitud y completitud frente a alteraciones no autorizadas, como impedir la modificación ilícita de salarios en una base de datos) y **Disponibilidad** (acceso oportuno a sistemas e información cuando el proceso lo demanda, propiedad críticamente vulnerada cuando un ataque de *ransomware* cifra los servidores operativos o interrumpe la atención clínica en un hospital, sin perjuicio de la afectación secundaria a la confidencialidad si existe exfiltración previa).

Para modelar un escenario de riesgo de forma auditable en la cláusula 6, se construye la cadena causal completa desde el activo hasta las salvaguardas:

```yaml
# Modelado estructurado de escenario de riesgo e identificación de tratamiento (Cláusula 6)
escenario_riesgo_sgsi:
  activo: "Base de datos transaccional con registros personales de clientes"
  amenaza: "Infección y cifrado masivo mediante ataque de ransomware"
  vulnerabilidad: "Copias de seguridad conectadas permanentemente en línea a la misma red plana"
  propiedad_cid_primaria: "Disponibilidad (con exposición colateral de Confidencialidad e Integridad)"
  consecuencia_operativa: "Parálisis de servicios críticos e imposibilidad de restauración limpia"
  riesgo_inherente: "Crítico (interrupción prolongada del negocio, pérdida de datos y sanción legal)"
  estrategia_tratamiento: "Mitigar"
  controles_seleccionados:
    - "A.8.13: Copias de seguridad cifradas, inmutables y aisladas fuera de banda + pruebas de restauración"
    - "A.8.5 / A.8.2: MFA obligatorio y restricción estricta de privilegios administrativos"
    - "A.8.22: Segregación de redes para aislar el entorno de bases de datos y respaldos"
    - "A.8.7: Despliegue centralizado de EDR en servidores y estaciones de trabajo"
  riesgo_residual: "Bajo / Medio (formalmente aprobado y aceptado por el dueño del riesgo)"
```

En la planificación del tratamiento existen cuatro opciones formales:
1. **Evitar:** suspender o rediseñar la actividad de negocio que origina la exposición.
2. **Mitigar:** implementar controles organizacionales, humanos, físicos o tecnológicos para reducir la probabilidad o el impacto.
3. **Transferir (compartir):** trasladar parte del impacto financiero u operativo a un tercero mediante pólizas de ciberseguro o cláusulas contractuales con proveedores especializados.
4. **Aceptar:** asumir de manera consciente e informada un riesgo que se encuentra dentro de los criterios de aceptación aprobados por la dirección.

Incluso tras implementar controles robustos sobre el **riesgo inherente** (aquel existente antes de aplicar salvaguardas), el riesgo nunca llega a cero: subsiste un **riesgo residual** latente que debe ser documentado y aceptado formalmente por los propietarios del riesgo. A partir de esta evaluación nace la **Declaración de Aplicabilidad (SoA, *Statement of Applicability*)**, documento vertebral de toda auditoría ISO/IEC 27001 donde la organización registra qué controles del Anexo A se incluyen, por qué son necesarios según sus riesgos, su estado real de implementación y la justificación técnica o de negocio para cualquier exclusión (por ejemplo, excluir controles de ciclo de vida de desarrollo cuando la entidad no desarrolla ni subcontrata software a medida). Implementar controles innecesarios o desconectados del contexto genera incumplimientos de indicadores durante la auditoría de certificación.

### 4. Arquitectura del Anexo A de ISO/IEC 27001:2022 y desglose de los 34 controles tecnológicos (A.8)

La edición 2022 de ISO/IEC 27001 e ISO/IEC 27002 consolidó el catálogo de referencia en **93 controles** agrupados en cuatro dominios temáticos (sin prescribir marcas ni productos comerciales específicos, permitiendo evidenciar cada objetivo de acuerdo con el tamaño y madurez de la organización):
- **A.5 Controles organizacionales (37 controles):** políticas de seguridad, segregación de funciones, contacto con autoridades, inteligencia de amenazas, seguridad en la gestión de proyectos, inventario y devolución de activos, gestión de proveedores, respuesta a incidentes, continuidad del negocio y cumplimiento legal/contractual.
- **A.6 Controles orientados a las personas (8 controles):** verificación de antecedentes en selección, acuerdos de confidencialidad y términos laborales, concienciación y formación continua, proceso disciplinario y trabajo remoto.
- **A.7 Controles físicos (14 controles):** frecuentemente subestimados en entornos TI; abarcan perímetros físicos, controles de ingreso a instalaciones, seguridad en oficinas y cuartos técnicos, vigilancia física, cableado, mantenimiento de equipos, borrado físico al retirar activos y suministro eléctrico continuo (UPS/SAI y grupos electrógenos).
- **A.8 Controles tecnológicos (34 controles):** articulan una arquitectura de defensa en profundidad sobre identidades, endpoints, datos, redes, monitoreo y desarrollo:

| Subgrupo funcional | Controles del Anexo A.8 (ISO/IEC 27001:2022) | Criterios técnicos de implementación y evidencia |
|---|---|---|
| **Identidad y control de acceso** | **8.2** Derechos de acceso privilegiado; **8.3** Restricción de acceso a la información; **8.4** Acceso al código fuente; **8.5** Autenticación segura | Eliminar permisos de administrador local en usuarios estándar; aplicar principio *need-to-know* en directorios compartidos/Active Directory; restringir repositorios Git solo a desarrolladores autorizados; exigir MFA (combinación de conocimiento, posesión o biometría). |
| **Endpoints, capacidad e higiene operativa** | **8.1** Dispositivos finales de usuario; **8.6** Gestión de capacidades; **8.7** Protección contra código malicioso; **8.8** Gestión de vulnerabilidades técnicas; **8.9** Gestión de la configuración; **8.18** Programas de utilidad con privilegios; **8.19** Instalación de software en sistemas operativos | Políticas MDM (bloqueo de pantalla, borrado remoto y cifrado de disco tipo BitLocker); alertas de capacidad de disco/red; EDR/antivirus centralizado; escaneo periódico y parcheo **proactivo**; líneas base (*golden images*) documentadas en tickets; bloqueo de utilidades críticas del sistema. |
| **Ciclo de vida y protección del dato** | **8.10** Eliminación de la información; **8.11** Enmascaramiento de datos; **8.12** Prevención de fuga de datos (DLP); **8.13** Copias de seguridad; **8.14** Redundancia; **8.24** Uso de la criptografía | Calendarios de retención alineados con el área legal y borrado seguro (*wiping*) de datos cuya finalidad expiró; ofuscación de campos sensibles; bloqueo de puertos USB, impresión con PIN e inspección DLP de correo saliente; respaldos periódicos, cifrados, fuera de sede/nube y probados; política formal de algoritmos, llaves y certificados. |
| **Monitoreo, trazabilidad y redes** | **8.15** Registros de eventos (*logs*); **8.16** Seguimiento de actividades; **8.17** Sincronización de relojes; **8.20** Seguridad de redes; **8.21** Seguridad de servicios de red; **8.22** Segregación de redes; **8.23** Filtrado web | Generación y custodia inmutable de *logs* de actividad, fallos y anomalías correlacionados idealmente en SIEM; sincronización NTP contra fuentes oficiales de tiempo para validez forense; firewalls perimetrales e internos; separación estricta entre red corporativa, servidores y Wi-Fi de invitados; listas blancas/negras y WAF/proxy web. |
| **Desarrollo seguro, cambio y auditoría** | **8.25** Ciclo de vida de desarrollo seguro (SDLC); **8.26** Requisitos de seguridad de aplicaciones; **8.27** Arquitectura e ingeniería seguras; **8.28** Codificación segura; **8.29** Pruebas de seguridad en desarrollo y aceptación; **8.30** Desarrollo externalizado; **8.31** Separación de entornos; **8.32** Gestión del cambio; **8.33** Información de prueba; **8.34** Protección durante pruebas de auditoría | *Security & Privacy by Design* (mapeable con RGPD e ISO/IEC 27701); prevención de OWASP Top 10 y escaneos en pipeline; aislamiento lógico y físico entre desarrollo, pruebas y producción; flujo formal de cambios con aprobación y plan de *rollback*; **prohibición absoluta de usar datos personales reales en pruebas** (uso exclusivo de datos sintéticos); planificación acordada de auditorías. |

### 5. Metodología de auditoría, indicadores de eficacia y análisis post-incidente

En una auditoría del SGSI no basta afirmar que existe una política de contraseñas o una herramienta instalada: el auditor verifica que el control **existe documentalmente, está implementado técnicamente y opera de manera eficaz**. Para medir dicha eficacia (cláusula 9.1), cada control crítico debe vincularse a indicadores cuantificables; por ejemplo, para el control de autenticación multifactor (A.8.5) y privilegios (A.8.2):
- Porcentaje de cuentas corporativas y remotas con MFA activo sobre el total de identidades habilitadas.
- Número mensual de intentos de inicio de sesión anómalos bloqueados automáticamente.
- Tasa de incidentes de seguridad originados por compromiso de credenciales.
- Recuento de cuentas con privilegios administrativos activos y porcentaje revisado en el último trimestre.
- Tiempo medio de detección y revocación ante alerta de compromiso de identidad.

Del mismo modo, ante la materialización de un incidente (por ejemplo, una intrusión vía correo de *phishing* seguida de acceso a red interna y exfiltración de una base de datos de clientes), la evaluación bajo enfoque de auditoría ISO/IEC 27001 estructura la respuesta y mejora continua resolviendo ocho interrogantes:

| N.° | Dimensión de auditoría post-incidente | Elementos de verificación y evidencia exigible en el SGSI |
|---|---|---|
| **1** | **Activo comprometido** | Inventario de activos (A.5.9), propietario asignado y nivel de clasificación de la base de datos afectada. |
| **2** | **Amenaza materializada** | Vector de ingeniería social (*phishing*), intrusión con credenciales válidas y extracción no autorizada. |
| **3** | **Vulnerabilidad explotada** | Ausencia de MFA, falta de concienciación del usuario, red plana sin segmentación o permisos excesivos sobre el servidor de BD. |
| **4** | **Propiedad CID afectada** | Confidencialidad de forma directa por exfiltración, más evaluación de Integridad y Disponibilidad de los registros. |
| **5** | **Controles preventivos/detectivos requeridos** | A.6.3 (concienciación), A.8.5 (MFA), A.8.22 (segregación de red), A.8.15/8.16 (*logs* y monitoreo SIEM), A.8.12 (DLP). |
| **6** | **Actuación obligatoria del SGSI** | Activar procedimiento de respuesta a incidentes (A.5.24 a A.5.28), contener credenciales, evaluar notificación legal (SIC / CSIRT / titulares). |
| **7** | **Evidencias por conservar** | Trazas forenses de autenticación y red sincronizadas por NTP (A.8.17), correo malicioso original, bitácora de contención y capturas de configuración. |
| **8** | **Revisión y acción correctiva (Cláusula 10)** | Abrir no conformidad, analizar causa raíz, actualizar matriz de riesgos y SoA, reforzar controles y verificar eficacia en auditoría interna. |

## Criterios prácticos y controles defensivos

- **Alineación estricta entre contexto, riesgos y SoA:** evitar copiar plantillas genéricas de políticas; todo control declarado en la SoA debe derivarse de un riesgo identificado en el contexto real de la organización, y toda exclusión del Anexo A debe contar con justificación documental sólida.
- **Evidencia operativa lista para inspección:** respaldar cada política aprobada con registros objetivos de cumplimiento: exportaciones de políticas de Active Directory o IAM, bitácoras de tickets de gestión del cambio con plan de marcha atrás, informes de pruebas de restauración de *backups*, actas de capacitación firmadas y tableros de indicadores.
- **Erradicación de datos reales en entornos no productivos (A.8.33):** prohibir por política y control técnico el volcado de bases de producción con datos personales hacia entornos de desarrollo o pruebas; emplear generadores de datos sintéticos o rutinas irreversibles de enmascaramiento para evitar vulnerar el principio legal de finalidad.
- **Gobernanza de retención y supresión efectiva (A.8.10):** coordinar a los equipos jurídico y de TI para erradicar la práctica de conservar indefinidamente bases históricas de exclientes en sistemas CRM o archivos compartidos; aplicar calendarios automatizados de borrado seguro (*wiping*) al extinguirse la finalidad contractual o legal.
- **Atención integral a controles físicos y sincronización horaria:** incluir en las revisiones internas los controles físicos del bloque A.7 (acceso a racks, respaldo eléctrico UPS/grupo electrógeno, bloqueo de estaciones) y la sincronización NTP (A.8.17), cuya omisión invalida la correlación forense de eventos y genera hallazgos frecuentes en auditorías de certificación.
