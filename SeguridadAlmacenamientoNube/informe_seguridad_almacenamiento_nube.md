---
lang: es
---

```{=openxml}
<w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="1800" w:after="0" w:line="360" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:b/><w:sz w:val="36"/><w:szCs w:val="36"/></w:rPr><w:t xml:space="preserve">Bucket S3 público en AWS</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="360" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:b/><w:sz w:val="32"/><w:szCs w:val="32"/></w:rPr><w:t xml:space="preserve">Exposición de datos por una configuración incorrecta y su corrección</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="200" w:after="0" w:line="320" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="26"/><w:szCs w:val="26"/></w:rPr><w:t xml:space="preserve">Informe del Laboratorio N.° 7 (Práctica N.° 4: Bucket)</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="1400" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:b/><w:sz w:val="26"/><w:szCs w:val="26"/></w:rPr><w:t xml:space="preserve">Sebastián López Osorno</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Politécnico Colombiano Jaime Isaza Cadavid</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Facultad de Ingenierías, Departamento de Informática</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Diplomado en Ciberseguridad Informática y Resiliencia Digital</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Asignatura: Práctica Bucket (seguridad en la nube)</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="0" w:after="0" w:line="480" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">Docente: Edwin Andrés Ochoa Agudelo. Grupo 02</w:t></w:r></w:p><w:p><w:pPr><w:jc w:val="center"/><w:spacing w:before="1000" w:after="0" w:line="320" w:lineRule="auto"/></w:pPr><w:r><w:rPr><w:sz w:val="24"/><w:szCs w:val="24"/></w:rPr><w:t xml:space="preserve">2 de diciembre de 2026</w:t></w:r></w:p>
```

# Resumen

Esta práctica muestra cómo un archivo guardado en un bucket de Amazon S3 puede quedar al alcance de cualquier persona en Internet con dos cambios de configuración, qué lo impide y cómo se corrige. Se ejecutó el 2 de diciembre de 2026 en una cuenta de AWS de un entorno laboral, con la herramienta oficial de línea de comandos y un script que guarda la salida de cada paso como evidencia.

Se creó un bucket, se subió un archivo de prueba y se comprobó que una petición sin credenciales recibía 403. Como la cuenta pertenece a una organización y aloja servicios en uso, la práctica se hizo sin dejar nada abierto a Internet: el bloqueo de acceso público se mantuvo activo de principio a fin. Con él puesto, AWS rechazó la política de lectura pública que propone la guía. La misma política, limitada a la dirección IP pública del equipo, sí se aceptó: la petición anónima recibió el contenido del archivo desde esa dirección y 403 cuando la condición apuntaba a otra. Al borrar la política volvió el 403.

El informe añade lo que la guía pide en sus observaciones: el análisis de los riesgos de una exposición así en una organización y las medidas preventivas, con la evidencia que demostraría cada una. Va además más allá de los ocho pasos con cuatro prácticas adicionales ejecutadas en la misma cuenta: una auditoría que revisa los buckets y falla cuando encuentra uno abierto o a medio proteger, una política que publica solo una carpeta, una dirección prefirmada para compartir un archivo privado, que deja de funcionar al vencer, y el cifrado y el versionado, con los que se recuperó un archivo sobrescrito y borrado. Cierra con dos casos documentados de buckets expuestos y con un procedimiento de respuesta para cuando el bucket abierto es de la organización y no de un laboratorio.

# 1. Introducción

## 1.1 Objetivo

La guía se propone que el estudiante comprenda "cómo una configuración incorrecta de un bucket S3 en AWS puede exponer información sensible" sin necesidad de explotar ninguna vulnerabilidad compleja, y que aprenda a mitigarlo con buenas prácticas. Pide ocho pasos, documentar cada uno, incluir capturas de la exposición y de la mitigación, y analizar los riesgos y las medidas preventivas en una organización.

## 1.2 Entorno de la práctica

La práctica se ejecutó el 2 de diciembre de 2026 en una cuenta de AWS de un entorno laboral, con autorización para usarla en este laboratorio. Esa cuenta aloja también servicios en uso, y eso fijó tres condiciones: no tocar ningún recurso existente, no dejar nada expuesto en Internet, ni siquiera un archivo de prueba durante unos minutos, y borrar al final todo lo creado. Los dos buckets de la práctica se crearon solo para ella, con etiquetas que los identifican como laboratorio, y se borraron con todas sus versiones al terminar (apartado 3.5).

| Elemento | Detalle |
|------------|----------------------------------------------------------------------------------------|
| Cuenta y región | Cuenta de AWS de un entorno laboral, región `us-east-1`. |
| Identidad | Usuario IAM de despliegue. Sus permisos de S3 se limitan a los buckets cuyo nombre empieza por un prefijo del proyecto, y no incluyen listar todos los buckets de la cuenta ni consultar el bloqueo de acceso público a nivel de cuenta. |
| Cliente | AWS CLI 1.46.3, la herramienta oficial, configurada para firmar con la versión 4 de la firma, que S3 exige a las direcciones prefirmadas de los buckets nuevos. |
| Acceso anónimo | `curl` sin credenciales, que equivale a abrir la dirección del objeto en una ventana de incógnito. |
| Buckets | `xxxxxxxx-lab7-bucket-202612020003` para la práctica y el mismo nombre terminado en `-control` como contraste en la auditoría. La guía propone `lab-s3-publico-<nombre>`, pero el nombre tenía que empezar por el prefijo permitido, y se completó con la fecha y la hora de creación. |
| Archivo | `prueba.txt`, con el texto que propone la guía. |
| Script | `SeguridadAlmacenamientoNube/Implementacion/practica_bucket_s3.sh`. Ejecuta los pasos y las prácticas adicionales en orden, guarda la salida de cada uno en `SeguridadAlmacenamientoNube/Registros` y borra los buckets al terminar, también si algo falla a mitad de camino. |
| Auditor | `SeguridadAlmacenamientoNube/Implementacion/auditoria_buckets_s3.sh`. Revisa los buckets que se le indican, o todos los de la cuenta si la identidad puede listarlos, y señala los expuestos (apartado 3.1). |

*Tabla 1.* Entorno en que se ejecutó la práctica.

En las capturas se ocultan los datos que identifican la cuenta. El prefijo de los buckets aparece como `xxxxxxxx`, y se sustituyen por marcadores el número de cuenta, el usuario, los tres últimos octetos de la dirección IP, la credencial y la firma de la dirección prefirmada y los identificadores de petición que S3 añade a sus errores. Todo lo demás es la salida de los comandos tal como la devolvió AWS.

Para repetir la práctica basta una identidad con permisos de S3 sobre el nombre elegido:

```
cd Lab7/lab
BUCKET=<nombre-permitido> SALIDAS=../Registros bash practica_bucket_s3.sh
```

La versión 1 de la CLI firma las direcciones prefirmadas con el formato antiguo, que S3 no acepta en los buckets nuevos, así que su configuración debe pedir la versión 4 (`signature_version = s3v4` en la sección `s3`).

## 1.3 Cómo decide S3 si entrega un archivo a un desconocido

Conviene tener claro el mecanismo antes de ver los pasos. Cuando llega una petición sin credenciales, S3 la deniega salvo que algo la permita de forma expresa. Intervienen dos configuraciones, y la Figura 1 muestra cómo se combinan.

La primera es la política del bucket, un documento JSON que dice quién puede hacer qué sobre qué recursos. Si una de sus declaraciones permite la acción `s3:GetObject` al principal `*`, cualquiera puede descargar los objetos, salvo que una condición restrinja el origen de la petición. AWS mira esas condiciones para decidir si la política es pública: cuando el acceso queda limitado a valores fijos, como una dirección IP concreta (`aws:SourceIp`), una cuenta o una VPC, la considera no pública (Amazon Web Services [AWS], s. f.-a).

La segunda es el bloqueo de acceso público (*Block Public Access*). Son cuatro ajustes que actúan como un seguro por encima de cualquier permiso: dos se refieren a las listas de control de acceso y dos a las políticas. `BlockPublicPolicy` hace que S3 rechace una política de bucket que conceda acceso público, y `RestrictPublicBuckets` limita el acceso a un bucket con política pública a los servicios de AWS y a los usuarios autorizados de la cuenta. Desde abril de 2023 todos los buckets nuevos nacen con los cuatro ajustes activados (AWS, 2023b).

![](Diagramas/decision_acceso_s3.png){ width=4.30in }

*Figura 1.* Decisión de S3 ante una petición sin credenciales. El archivo solo llega a cualquiera en Internet si la política concede la lectura sin restringir el origen y además el bloqueo está quitado.

El archivo queda expuesto a cualquiera únicamente cuando se dan las dos condiciones a la vez. La Figura 2 resume los estados por los que pasó el bucket durante la práctica. El bloqueo no se quitó en ningún momento, así que la rama de la Figura 1 que termina en un archivo abierto a Internet se explica en el paso 7 pero no se provocó.

![](Diagramas/estados_practica_bucket.png){ width=6.30in }

*Figura 2.* Estados por los que pasó el bucket durante la práctica y respuesta que recibió una petición anónima en cada uno.

## 1.4 Cómo responde este informe a la guía

La Tabla 2 relaciona cada cosa que la guía pide con el lugar del informe donde se atiende. Incluye los ocho pasos, las tres observaciones finales y las cinco competencias que la guía declara, porque las competencias son lo que la práctica pretende desarrollar y los pasos son solo el medio.

| Lo que pide la guía | Dónde se atiende | Evidencia |
|------------------------------------------|-----------------|-----------------------------------------|
| Paso 1. Crear el bucket | 2.1 | Figura 3 |
| Paso 2. Subir el archivo de prueba | 2.2 | Figura 4 |
| Paso 3. Abrirlo sin sesión: *Access Denied* | 2.3 | Figura 5, 403 |
| Paso 4. Quitar el bloqueo público | 2.4 y 1.5 | Figuras 3 y 8: el bloqueo se mantiene activo |
| Paso 5. Agregar la política pública | 2.5 | Figura 6, política rechazada por `BlockPublicPolicy` |
| Paso 6. Validar la exposición | 2.6 | Figura 7, 403 desde otra dirección y 200 con el contenido |
| Paso 7. Explicación | 2.7 | Texto, apoyado en la Figura 1 |
| Paso 8. Corregir el riesgo | 2.8 | Figura 8, 403 |
| Observación: documentar todos los pasos | Capítulo 2 y Tabla 3 | Una captura por paso, el script que los reproduce y sus salidas |
| Observación: capturas de la exposición y de la mitigación | 2.6 y 2.8 | Figuras 7 y 8; además 9 y 10 |
| Observación: riesgos y medidas preventivas en una organización | Capítulos 4 y 5 | Tablas 5 y 6, dos casos documentados y procedimiento de respuesta |
| Competencia: identificar y evaluar riesgos de exposición | Capítulo 4 | Matriz de siete riesgos valorados |
| Competencia: configurar un bucket de forma segura | 2.8, 3.2, 3.3 y 3.4 | Bloqueo, política mínima, dirección prefirmada, cifrado y versionado |
| Competencia: aplicar políticas y controles de confidencialidad e integridad | 3.2, 3.4 y capítulo 5 | Figuras 11, 13 y 14 |
| Competencia: analizar y corregir configuraciones vulnerables | 2.7, 2.8 y 3.1 | Explicación, corrección y auditoría antes y después |
| Competencia: documentar procedimientos de seguridad y mitigación | 1.2, 3.5 y 5.1 | Script reproducible, limpieza de la cuenta y procedimiento de respuesta |

*Tabla 2.* Correspondencia entre lo que pide la guía y el contenido del informe.

## 1.5 Dos decisiones de método

Hay dos puntos en los que esta entrega se aparta de la letra de la guía, y conviene explicarlos antes de los pasos.

El primero es la herramienta. La guía describe los pasos en la consola web y aquí se ejecutan por línea de comandos, de modo que las capturas son de terminal y no de la consola. A cambio, el recorrido completo queda en un script que cualquiera puede repetir y cuya salida es la evidencia. En cada paso se indica la acción equivalente en la consola.

El segundo son los pasos 4 a 6. La guía quita el bloqueo, aplica una política pública y comprueba que el archivo se ve desde cualquier navegador. En una cuenta que pertenece a una organización eso significa provocar, aunque sea con un archivo de prueba y durante unos minutos, el incidente que la práctica enseña a evitar. Por eso el bloqueo se mantuvo activo y los pasos se adaptaron así. En el paso 5 la política de la guía se aplicó tal cual, para ver qué hace AWS con ella mientras el bloqueo protege el bucket. En el paso 6 la exposición se reprodujo con esa misma política más una condición `aws:SourceIp` con la dirección pública del equipo. El mecanismo es el de la guía, un permiso de lectura para cualquier principal que usa una petición sin credenciales. Cambia el alcance, que es una sola dirección en lugar de Internet, y antes de abrirlo se comprobó que con otra dirección en la condición la misma petición recibía 403.

# 2. Desarrollo de la práctica

## 2.1 Paso 1: crear el bucket

En la consola: S3, *Create bucket*, el nombre del bucket, una región y el resto por defecto.

Por línea de comandos se crea el bucket, se le ponen las etiquetas de laboratorio y se consulta la configuración con la que nace, sin haber ajustado nada. La captura empieza con la identidad usada en todos los pasos. El bucket trae activados los cuatro ajustes del bloqueo de acceso público, la propiedad de objetos en `BucketOwnerEnforced`, que deja desactivadas las listas de control de acceso, y el cifrado AES256 por defecto. Son los valores que AWS aplica a todos los buckets nuevos desde 2023 (AWS, 2023a, 2023b).

![](Evidencias/creacion_bucket_privado.png){ width=6.30in }

*Figura 3.* Identidad usada y creación del bucket. El bucket nace con los cuatro ajustes del bloqueo de acceso público en `true`, las ACL desactivadas y el cifrado por defecto.

## 2.2 Paso 2: subir el archivo de prueba

En la consola: entrar al bucket, *Upload* y elegir el archivo. El archivo contiene las dos líneas que propone la guía: "Este es un archivo público de laboratorio. No contiene información sensible."

![](Evidencias/carga_objeto_prueba.png){ width=6.30in }

*Figura 4.* Subida de `prueba.txt` y listado del bucket.

## 2.3 Paso 3: intentar abrirlo sin sesión

En la consola: abrir el objeto, copiar su *Object URL* y pegarla en una ventana de incógnito. La guía indica que debe salir *Access Denied*.

La petición se hizo con `curl` sin credenciales a la dirección del objeto. La respuesta fue un código HTTP 403 con un cuerpo XML cuyo código es `AccessDenied`, el mismo mensaje que mostraría el navegador. Es el rechazo esperado: el bucket tiene el bloqueo activo y ninguna política concede acceso.

![](Evidencias/bloqueo_lectura_anonima.png){ width=6.30in }

*Figura 5.* Petición anónima al archivo recién subido: 403, acceso denegado.

## 2.4 Paso 4: el bloqueo de acceso público

En la consola, la guía pide ir a la pestaña *Permissions*, sección *Block public access*, pulsar *Edit*, desmarcar *Block all public access*, confirmar escribiendo `confirm` y guardar. La consola avisa entonces de que, sin el bloqueo, cualquier persona en Internet podría acceder al contenido si una política lo permite.

Este paso no se ejecutó, por las razones del apartado 1.5. El bloqueo siguió activo durante toda la práctica, como muestran las consultas de los pasos 1 y 8 (Figuras 3 y 8). Lo que el paso enseña se entiende con la Figura 1: quitar el bloqueo no expone nada por sí solo, porque sin una política que conceda el acceso la denegación por defecto sigue rechazando la petición anónima. Retira el seguro y deja el bucket en la situación en que un solo cambio más basta para abrirlo. El paso 5 muestra qué hace ese seguro cuando sigue puesto.

## 2.5 Paso 5: agregar la política pública

En la consola: *Permissions*, *Bucket policy*, pegar la política con el nombre del bucket.

La política es la de la guía, y coincide con el ejemplo que AWS documenta para conceder lectura pública (AWS, s. f.-b). Su única declaración permite (`Allow`) la acción `s3:GetObject` a cualquier principal (`*`) sobre todos los objetos del bucket (`/*`). Se aplicó tal cual con el bloqueo activo, que es lo que ocurre cuando alguien intenta hacer público un bucket protegido.

AWS la rechazó. La orden `put-bucket-policy` terminó con `AccessDenied` y el mensaje `public policies are prevented by the BlockPublicPolicy setting in S3 Block Public Access`, y la petición anónima siguió recibiendo 403. El rechazo llega aunque el usuario tiene permiso para cambiar la política del bucket, como demuestra el paso siguiente. El bloqueo protege así el bucket aunque quien cambia la política no sepa lo que está haciendo.

![](Evidencias/aplicacion_politica_acceso.png){ width=6.30in }

*Figura 6.* Pasos 4 y 5. Con el bloqueo activo, S3 rechaza la política de lectura pública de la guía por el ajuste `BlockPublicPolicy`, y la petición anónima sigue en 403.

## 2.6 Paso 6: validar la exposición

En la consola: copiar de nuevo el *Object URL* y abrirlo en incógnito. La guía espera que ahora se vea el archivo.

Para validar la exposición sin abrir el bucket a Internet, se aplicó la misma política con una condición `aws:SourceIp` que limita el permiso a una dirección. La prueba tuvo dos tiempos. Primero la condición llevaba la dirección 203.0.113.10, que pertenece a un bloque reservado para documentación y nunca es la del equipo (Arkko et al., 2010), y la petición anónima recibió 403. Después llevaba la dirección pública del equipo, y la misma petición devolvió 200 y el contenido del archivo.

AWS aceptó las dos políticas con el bloqueo activo, y `get-bucket-policy-status` marcó la segunda con `IsPublic: false`. El bloqueo actúa solo sobre las políticas públicas, y una política que restringe el origen a valores fijos no lo es (AWS, s. f.-a).

![](Evidencias/lectura_restringida_ip.png){ width=6.30in }

*Figura 7.* Paso 6. Con la IP de otro equipo en la condición, la petición anónima recibe 403. Con la IP pública del equipo, que aparece enmascarada, la política se acepta como no pública (`IsPublic: false`) y la misma petición obtiene el contenido de `prueba.txt` (200).

Para que una petición sin usuario ni contraseña obtuviera el archivo bastó una política escrita por un usuario con permisos sobre el bucket, sin robar credenciales ni aprovechar ningún fallo de software. Sin la condición y con el bloqueo quitado, esa respuesta 200 la recibiría cualquier dirección de Internet.

## 2.7 Paso 7: explicación

Un archivo de S3 queda expuesto cuando se dan dos condiciones a la vez, las de la rama derecha de la Figura 1: una política que concede `s3:GetObject` a cualquier principal sin restringir el origen, y el bloqueo de acceso público quitado. La guía las crea en los pasos 4 y 5. Desde ese momento S3 trata a un desconocido igual que a un usuario autorizado para leer cualquier objeto del bucket, incluidos los que se suban después.

La práctica mostró por separado las dos piezas de esa explicación. El paso 6 enseñó que la política basta para que una petición sin credenciales obtenga el archivo: el permiso a `*` funciona, y lo único que lo contuvo fue la condición de origen. El paso 5 enseñó que el bloqueo es lo que impide el último cambio, porque sin él la política de la guía habría quedado aplicada. Por eso la guía necesita quitarlo antes de poner la política, y por eso un bucket creado hoy solo llega a ser público si alguien lo quita de forma deliberada.

Tres detalles agravan el riesgo cuando el bucket guarda datos de una organización. La política cubre todo el bucket (`/*`) y no un archivo. No deja rastro visible para quien sube archivos después, que puede no saber que el bucket es público. Y las direcciones de los buckets siguen un patrón predecible, de modo que existen herramientas que los buscan de forma automática.

## 2.8 Paso 8: corregir el riesgo

En la consola: borrar la política del bucket, reactivar *Block all public access* y probar el enlace otra vez. Debe volver a salir *Access Denied*.

Se borró la política del paso 6 y se comprobó el resultado con tres consultas: el bucket ya no tiene política (`NoSuchBucketPolicy`), el bloqueo conserva sus cuatro ajustes y la petición anónima, hecha desde la misma dirección que poco antes obtenía el archivo, vuelve a recibir 403. Reactivar el bloqueo no hizo falta porque nunca se quitó; en el recorrido de la guía es el segundo cambio de la corrección.

![](Evidencias/revocacion_politica_publica.png){ width=6.30in }

*Figura 8.* Paso 8. Política eliminada, bloqueo con sus cuatro ajustes activos y petición anónima rechazada de nuevo con 403.

El orden de la corrección tiene su razón. Borrar la política elimina el permiso; reactivar el bloqueo impide que alguien vuelva a concederlo por error. La comprobación final es parte del control: la mitigación se da por hecha cuando la petición anónima vuelve a fallar.

## 2.9 Resumen de resultados

| Paso | Bloqueo público | Política del bucket | Respuesta a la petición anónima | Esperado por la guía |
|-------|---------------|----------------------------|------------------------|--------------------------|
| 3 | Activo | Ninguna | 403 | Access Denied |
| 4 y 5 | Activo | La pública de la guía, rechazada | 403 | Sin bloqueo, la política se aplica |
| 6 | Activo | `Principal *` limitada a otra IP | 403 | Sin indicación |
| 6 | Activo | `Principal *` limitada a la IP del equipo | 200, contenido del archivo | El archivo se ve |
| 8 | Activo | Ninguna | 403 | Access Denied |

*Tabla 3.* Resultados obtenidos frente a lo que la guía espera.

# 3. Prácticas adicionales

La guía termina en el paso 8. Este capítulo recoge cuatro prácticas que no pide y que ejecuté en la misma cuenta para responder a las preguntas que la guía deja abiertas: cómo se detecta un bucket expuesto sin abrirlo uno por uno, cómo se publica solo lo que hay que publicar, cómo se entrega un archivo a un tercero sin abrir el bucket y qué protecciones conviene dejar puestas aunque nada sea público. Todas están en el mismo script, se ejecutaron en la misma sesión que los pasos de la guía y dejan su salida en `Registros/`. El capítulo cierra con la limpieza de la cuenta.

## 3.1 Auditoría: encontrar los buckets abiertos sin abrirlos

En la práctica sé qué buckets creé y cómo los configuré. En una organización con decenas de buckets creados por equipos distintos nadie sabe de memoria cuáles están abiertos ahora mismo, o a un cambio de estarlo. Para averiguarlo escribí `SeguridadAlmacenamientoNube/Implementacion/auditoria_buckets_s3.sh`. Por cada bucket consulta cinco cosas: cuántos de los cuatro ajustes del bloqueo están activos, si AWS considera pública su política (`get-bucket-policy-status`), si la política concede algo a cualquier principal aunque sea con condiciones, el cifrado por defecto y el versionado. Con eso emite un veredicto y termina con un código de salida que sigue la convención de los sistemas de monitoreo: 0 si todo está protegido, 1 si hay advertencias y 2 si algún bucket está expuesto. Así puede ponerse en una tarea programada o en un flujo de integración continua que falle cuando aparezca un bucket abierto.

Los veredictos van de más a menos grave. Un bucket con política pública y el bloqueo incompleto está expuesto, y el veredicto es crítico. Si la política es pública pero el bloqueo sigue completo, la alerta es alta, porque basta quitar el bloqueo para abrirlo. Un bucket sin el bloqueo completo, aunque no tenga política, queda en severidad media porque está a un solo cambio de quedar abierto; es la situación que una revisión manual suele pasar por alto, porque el bucket "funciona" y nada indica que le falte el seguro. Por último, un bucket protegido que tiene un comodín en la política, o que no tiene versionado o cifrado, recibe una advertencia baja para revisarlo.

El usuario de la práctica no puede listar todos los buckets de la cuenta, así que el auditor acepta como argumento los buckets que debe revisar. Creé un segundo bucket de contraste, con versionado y sin política, y ejecuté la auditoría en dos momentos. El primero fue justo después del paso 6, con la política limitada a la IP todavía aplicada al bucket de la práctica.

![](Evidencias/auditoria_postura_antes.png){ width=6.30in }

*Figura 9.* Auditoría con la política del paso 6 aplicada. El bucket de la práctica tiene el bloqueo completo y una política que AWS no considera pública, pero recibe una advertencia baja por el comodín `Principal *` y por no tener versionado. El bucket de contraste aparece protegido. Código de salida 1.

El segundo fue al final, después de la corrección del paso 8 y del endurecimiento del apartado 3.4.

![](Evidencias/auditoria_postura_despues.png){ width=6.30in }

*Figura 10.* La misma auditoría al final de la práctica: los dos buckets protegidos y código de salida 0.

En la primera ejecución, AWS no considera pública la política del paso 6 y el bloqueo no la detuvo, así que un control que solo mirara `IsPublic` daría el bucket por bueno. El auditor lo marca porque una condición de origen es frágil: si alguien la amplía o la borra, el comodín vuelve a conceder la lectura a cualquiera y solo el bloqueo lo impediría. El veredicto crítico no apareció en ninguna ejecución, porque en ningún momento hubo un bucket público que detectar: el paso 5 lo impidió.

## 3.2 Publicar solo una carpeta

La política de la guía concede lectura sobre todo el bucket, es decir, sobre todo lo que haya y todo lo que llegue a haber en él. Hay casos legítimos para publicar archivos, por ejemplo las imágenes de un sitio web o un aviso que debe poder descargar cualquiera. Lo que casi nunca es legítimo es publicar el bucket entero. Probé la alternativa: subir un archivo a una carpeta `publico/` y otro a una carpeta `privado/`, y aplicar la política con el recurso reducido a la carpeta pública (`arn:aws:s3:::<bucket>/publico/*`). Por las condiciones de la cuenta, la política conserva la condición de la dirección IP del equipo. Lo que se prueba aquí es el efecto del recurso, que no depende de esa condición.

![](Evidencias/politica_alcance_prefijo.png){ width=6.30in }

*Figura 11.* Política limitada a la carpeta `publico/`. La petición anónima obtiene el aviso (200) y recibe 403 tanto para el archivo de la carpeta `privado/` como para `prueba.txt`, que está en la raíz.

El resultado son tres peticiones anónimas, hechas desde la misma dirección, con dos respuestas distintas: 200 para el archivo de la carpeta publicada y 403 para los otros dos. Es el principio de mínimo privilegio aplicado al recurso de la política. El riesgo R4 del capítulo 4, la exposición silenciosa de los archivos que se suban después, queda limitado a una carpeta cuyo nombre ya advierte a quien la usa. Aun así, la recomendación de AWS para contenido que deba ser público es no abrir el bucket y servirlo a través de una red de distribución con acceso de origen restringido; la política por carpeta es el mínimo aceptable cuando eso no es posible. Al terminar se borró la política.

## 3.3 Compartir un archivo privado sin hacer público el bucket

Muchas veces un bucket se hace público por prisa: hay que pasarle un archivo a un proveedor o a un cliente y el enlace "no abre". Para esa necesidad existe la dirección prefirmada. Quien tiene permiso sobre el objeto genera una dirección que incluye una firma y una fecha de caducidad; quien la recibe puede descargar ese objeto, y solo ese, hasta que caduque. El bucket no cambia: conserva el bloqueo y sigue sin política.

Para que la prueba mostrara también la caducidad, la dirección se generó con una validez de 15 segundos sobre el archivo de la carpeta `privado/`.

![](Evidencias/acceso_url_prefirmada.png){ width=6.30in }

*Figura 12.* Sin política, la petición anónima al archivo privado recibe 403. La dirección prefirmada, válida 15 segundos, devuelve el contenido recién generada y responde 403 con `Request has expired` 20 segundos después. En la captura la credencial y la firma se han sustituido por marcadores.

La captura muestra tres peticiones sobre el mismo archivo: la anónima falla, la prefirmada funciona sin haber tocado la configuración del bucket y, una vez vencida, la misma dirección deja de servir, con la hora de caducidad y la del servidor en la respuesta de S3. La dirección usa la versión 4 de la firma (parámetros `X-Amz-`), la que S3 exige en los buckets nuevos. La caducidad la fija quien genera la dirección: puede ir desde un segundo hasta siete días cuando se firma con las credenciales de un usuario, y la consola web la limita a doce horas (AWS, s. f.-c). Conviene elegir la más corta que sirva al propósito, porque la dirección funciona para cualquiera que la tenga mientras esté vigente y hay que tratarla como una contraseña temporal.

## 3.4 Cifrado por defecto y versionado

Las prácticas anteriores tratan de quién puede leer. Esta última deja en el bucket dos protecciones que no dependen de eso y que atienden las otras dos competencias de la guía, la confidencialidad y la integridad de los datos.

El cifrado por defecto hace que cada objeto se guarde cifrado en los discos de AWS. Desde enero de 2023 S3 lo aplica a todos los objetos nuevos sin que haya que configurarlo (AWS, 2023a), y el paso 1 lo mostró en el bucket recién creado. Declararlo de forma explícita deja constancia en la configuración del bucket y permite, en un entorno de producción, sustituir la clave gestionada por S3 por una clave propia en el servicio de gestión de claves, que añade un segundo permiso necesario para leer. Hay que entender su alcance: el cifrado en reposo no protege de una política pública, porque S3 descifra el objeto para cualquiera a quien la política autorice. El paso 6 lo comprueba, porque el archivo estaba cifrado y la petición anónima lo recibió legible. Lo que protege es el acceso a los soportes y, con clave propia, el de quien tenga permiso sobre el bucket pero no sobre la clave.

![](Evidencias/configuracion_cifrado_bucket.png){ width=6.30in }

*Figura 13.* Cifrado por defecto con AES-256 declarado de forma explícita en el bucket y consulta que confirma el ajuste.

El versionado conserva las versiones anteriores de un objeto cuando se sobrescribe o se borra. Para comprobarlo, con el versionado activo se sobrescribió `prueba.txt` con otro contenido y después se borró. El borrado no eliminó nada: S3 añadió una marca de borrado como versión actual, y el listado muestra debajo la versión sobrescrita, de 32 bytes, y la original, de 79, que aparece con el identificador `null` porque se subió antes de activar el versionado. Una copia de esa versión sobre la misma clave la devolvió a su sitio, y la lectura final muestra otra vez el texto de la guía. Es la medida de integridad y de recuperación: si alguien con permiso de escritura reemplaza o elimina un archivo, por error o a propósito, la versión anterior sigue disponible. Responde al riesgo R6 del capítulo 4, con un límite: no protege de quien tenga permiso para borrar versiones concretas, y para eso existen el borrado con MFA y el bloqueo de objetos.

![](Evidencias/recuperacion_versionado_objeto.png){ width=6.30in }

*Figura 14.* Versionado activado. `prueba.txt` se sobrescribe y se borra; el listado de versiones conserva el original, la versión sobrescrita y la marca de borrado, y el original se restaura como versión actual.

## 3.5 Limpieza de la cuenta

La última condición de la cuenta era no dejar nada. El script termina vaciando los dos buckets versión por versión, porque un bucket con versionado no se puede borrar mientras conserve alguna, y después borra los buckets. Si algo hubiera fallado a mitad de camino, una rutina que se ejecuta siempre al salir habría hecho lo mismo.

![](Evidencias/eliminacion_recursos_prueba.png){ width=6.30in }

*Figura 15.* Borrado de las seis versiones que quedaban en el bucket de la práctica y de los dos buckets. La primera consulta todavía encuentra el bucket de la práctica porque S3 tarda unos segundos en propagar el borrado; la segunda devuelve 404, igual que la del bucket de contraste.

## 3.6 Resumen de las prácticas adicionales

| Práctica | Pregunta que responde | Resultado | Control que ilustra |
|-----------------|----------------------------|---------------------------------------|----------------|
| Auditoría de buckets | ¿Cuáles de mis buckets están abiertos o a un cambio de estarlo? | Advertencia por el comodín y por la falta de versionado, código 1; al final, todo protegido y código 0 | Detectivo |
| Política limitada a una carpeta | ¿Cómo publico solo lo necesario? | 200 en `publico/`, 403 en el resto | Preventivo, mínimo privilegio |
| Dirección prefirmada | ¿Cómo comparto sin hacer público? | 403 anónimo, 200 con la dirección firmada y 403 al vencer | Preventivo |
| Cifrado y versionado | ¿Qué queda protegido aunque nadie lea? | AES-256 declarado; archivo sobrescrito y borrado recuperado | Preventivo y correctivo |
| Limpieza de la cuenta | ¿Queda algo de la práctica? | Dos buckets borrados con todas sus versiones, 404 | Gestión del cambio |

*Tabla 4.* Prácticas adicionales, resultado obtenido y tipo de control.

# 4. Análisis de riesgos en una organización

El archivo de la práctica no contenía nada sensible. En una organización, el mismo error sobre un bucket con datos de clientes o empleados tiene consecuencias que el curso sitúa dentro de la seguridad en la nube, cuyas categorías incluyen la seguridad de los datos, la gestión de identidades y accesos y el cumplimiento legal (material del curso, *Seguridad en la nube*). La Tabla 5 valora los riesgos con la misma escala usada en el laboratorio anterior: probabilidad e impacto de 1 a 5, y nivel igual a su producto.

| ID | Riesgo | Cómo ocurre | P | I | Nivel |
|-----|------------------------------|----------------------------------------------|-----|-----|---------|
| R1 | Exposición de datos personales o confidenciales | Un bucket con copias de seguridad, documentos de clientes o registros queda con lectura pública | 4 | 5 | 20 Crítico |
| R2 | Descubrimiento automático | Herramientas que recorren nombres de bucket encuentran el contenido antes de que la organización lo note | 4 | 4 | 16 Alto |
| R3 | Fuga de credenciales | Entre los archivos expuestos hay claves, archivos de configuración o copias de bases de datos que abren otros sistemas | 3 | 5 | 15 Alto |
| R4 | Exposición silenciosa de archivos futuros | La política cubre todo el bucket, de modo que lo que se suba después también es público | 4 | 4 | 16 Alto |
| R5 | Sanción y deber de notificación | La exposición es una violación de la seguridad de los datos personales | 3 | 4 | 12 Alto |
| R6 | Modificación o borrado, si el permiso público incluye escritura | Una política más amplia (`s3:PutObject`, `s3:*`) permite alterar o sustituir archivos | 2 | 5 | 10 Alto |
| R7 | Costos por descargas masivas | Terceros descargan el contenido y la organización paga la transferencia | 2 | 2 | 4 Bajo |

*Tabla 5.* Riesgos de un bucket con acceso público en una organización. Niveles: de 1 a 4 bajo, de 5 a 9 medio, de 10 a 16 alto y de 17 a 25 crítico.

El principio afectado de forma directa es la confidencialidad. La integridad entra en juego con R6, y es la razón por la que la política de la práctica se limita a `s3:GetObject`: una política pública de escritura permitiría a cualquiera reemplazar los archivos.

En términos legales, una exposición con datos personales obliga a actuar. Bajo el RGPD es una violación de la seguridad de los datos (artículo 4.12) que debe notificarse a la autoridad en 72 horas (artículo 33), y el responsable tiene que demostrar que aplicaba medidas apropiadas al riesgo (artículo 32). En Colombia, la Ley 1581 de 2012 obliga a conservar la información en condiciones que impidan su consulta o acceso no autorizado (artículo 17 d) y a informar a la Superintendencia de Industria y Comercio cuando se presenten violaciones de seguridad (artículo 17 n). Conviene recordar lo que se explicó en clase sobre el proveedor de nube: la empresa que almacena los datos con un tercero sigue siendo la responsable de las decisiones sobre su tratamiento. AWS protege la infraestructura; la configuración del bucket es responsabilidad de quien lo crea.

## 4.1 Dos casos documentados

Los riesgos de la tabla no son hipotéticos. Dos casos de 2017, documentados por la firma que los descubrió, muestran el mismo error de esta práctica con datos de verdad.

El primero afectó a clientes de Verizon. Un investigador de UpGuard encontró el 8 de junio de 2017 un bucket de S3 configurado de forma que cualquiera que conociera su dirección podía descargar el contenido. El bucket no era de Verizon: pertenecía a NICE Systems, un proveedor contratado para su centro de atención telefónica. Contenía nombres, direcciones, teléfonos y, en parte de los registros, el PIN que el cliente usa para identificarse cuando llama. UpGuard estimó hasta 14 millones de registros y Verizon habló de 6 millones de clientes. La empresa fue avisada el 13 de junio y el bucket no se cerró hasta el 22 (UpGuard, 2017a). El caso ilustra los riesgos R1 y R5, y añade uno que la práctica no puede mostrar: el bucket expuesto era de un tercero, y la responsabilidad ante los clientes seguía siendo de quien les había confiado los datos.

El segundo afectó a Accenture. El 17 de septiembre de 2017 el mismo equipo encontró cuatro buckets abiertos de la plataforma de nube de la empresa. No había datos personales masivos, había algo que para un atacante vale más: credenciales, certificados, claves de descifrado y configuración interna. Accenture cerró los buckets al día siguiente del aviso y declaró que no hubo riesgo para sus clientes (UpGuard, 2017b). Es el riesgo R3 de la tabla: el bucket expuesto como puerta de entrada a otros sistemas.

Los dos casos son anteriores a que AWS activara el bloqueo por defecto en los buckets nuevos. Hoy haría falta quitar el bloqueo de forma deliberada, como en el paso 4, para repetirlos. Eso reduce la probabilidad del error en buckets nuevos, pero no la elimina en los antiguos ni en las cuentas donde alguien lo desactivó para "salir del paso".

# 5. Medidas preventivas

La corrección del paso 8 arregla un bucket. Una organización necesita que el error no pueda cometerse, o que se detecte en minutos si se comete. La Tabla 6 ordena las medidas de la más preventiva a la más reactiva e indica con qué se demostraría cada una ante un auditor.

| Medida | Qué hace | Evidencia |
|---------------------|-------------------------------------------|------------------------------------|
| Bloqueo de acceso público a nivel de cuenta | Aplica los cuatro ajustes a todos los buckets de la cuenta, presentes y futuros | Salida de `aws s3control get-public-access-block` para cada cuenta |
| Política de control de servicios en la organización | Impide que nadie, ni un administrador de la cuenta, desactive el bloqueo | Política de la organización con la denegación de `s3:PutAccountPublicAccessBlock` y `s3:PutBucketPublicAccessBlock` |
| Mínimo privilegio en IAM | Solo un grupo reducido puede cambiar políticas de bucket | Políticas de IAM y revisión periódica de quién tiene `s3:PutBucketPolicy` |
| Revisión de la infraestructura como código | Los buckets se crean con plantillas revisadas, y un análisis automático rechaza las que traen acceso público | Resultado del análisis en cada cambio |
| Reglas de AWS Config | Marcan como no conforme cualquier bucket con lectura o escritura pública | Estado de las reglas `s3-bucket-public-read-prohibited` y `s3-bucket-public-write-prohibited` |
| IAM Access Analyzer para S3 | Lista los buckets accesibles desde fuera de la cuenta | Informe sin hallazgos abiertos |
| Registro de cambios con CloudTrail y alerta | Avisa cuando alguien modifica el bloqueo o la política de un bucket | Alerta de prueba generada y atendida |
| Cifrado y clasificación de los datos | Reduce el daño si la exposición ocurre; los datos sensibles no se guardan en buckets de uso general | Inventario de buckets con su clasificación y su cifrado |
| Compartir sin hacer público | Direcciones prefirmadas con caducidad, o una red de distribución con acceso de origen restringido, cuando hay que entregar archivos a terceros | Procedimiento y configuración |

*Tabla 6.* Medidas preventivas y de detección, con su evidencia.

Las dos primeras son las que cambian la situación de fondo. Con el bloqueo a nivel de cuenta y una política de la organización que impide quitarlo, los pasos 4 y 5 de la guía fallarían aunque los intentara un administrador. El paso 5 de esta práctica mostró la mitad de ese efecto: con el bloqueo del bucket activo, la política pública no llegó a aplicarse. Las demás medidas detectan y limitan.

En el lenguaje del laboratorio anterior, son controles de los tres tipos que distingue el curso: preventivos, detectivos y correctivos. Corresponden a varios controles del Anexo A de ISO/IEC 27001:2022, entre ellos el 5.23 sobre seguridad en el uso de servicios en la nube, el 8.3 sobre restricción del acceso a la información y el 8.9 sobre gestión de la configuración.

Varias de estas medidas se ejecutaron en el capítulo 3 y no solo se enuncian: la política con el recurso mínimo (3.2), la dirección prefirmada como forma de compartir sin hacer público (3.3), el cifrado y el versionado (3.4), y una auditoría que cumple a pequeña escala la función de las reglas de AWS Config y de IAM Access Analyzer (3.1). El bloqueo a nivel de cuenta, la política de control de servicios y las alertas de CloudTrail se configuran con permisos de administración de la cuenta y de la organización, que la identidad usada en la práctica no tiene (apartado 1.2), así que quedan descritos.

## 5.1 Qué hacer si se descubre un bucket expuesto

La prevención falla alguna vez, y la guía pide documentar procedimientos de mitigación. Este es el procedimiento que seguiría una organización que descubre, por una auditoría o por el aviso de un tercero, que uno de sus buckets está abierto. Sigue las fases habituales de la gestión de incidentes: contener, evaluar, erradicar, notificar y aprender.

1. Contener. Reactivar el bloqueo de acceso público del bucket. Es un solo cambio, surte efecto de inmediato y no borra nada, así que conserva la evidencia. La política se deja como está hasta haberla copiado.

2. Preservar la evidencia. Guardar la política del bucket, la configuración del bloqueo y los registros de CloudTrail que muestran quién hizo los cambios y cuándo. Sin eso no se puede reconstruir desde qué momento estuvo abierto.

3. Evaluar el alcance. Inventariar qué objetos contenía el bucket y clasificarlos: datos personales, credenciales, información interna. Revisar los registros de acceso del bucket, si estaban activados, para saber si alguien ajeno descargó algo. Si no lo estaban, hay que asumir que el contenido pudo ser copiado.

4. Erradicar. Borrar la política pública. Si había credenciales o claves entre los archivos, revocarlas y emitir otras, aunque no haya indicios de uso: una clave que estuvo publicada ya no es secreta.

5. Notificar. Si había datos personales, informar al responsable de protección de datos y cumplir los plazos legales: 72 horas ante la autoridad bajo el RGPD, y el reporte a la Superintendencia de Industria y Comercio que exige la Ley 1581 de 2012. Informar también a los titulares cuando el riesgo para ellos sea alto.

6. Verificar. Repetir la petición anónima y ejecutar la auditoría. El incidente se da por contenido cuando la petición vuelve a fallar y la auditoría termina sin buckets expuestos, igual que en el paso 8.

7. Aprender. Averiguar por qué se quitó el bloqueo y quién tenía permiso para hacerlo, y cerrar esa posibilidad con las dos primeras medidas de la Tabla 6.

El orden de los dos primeros pasos importa. La reacción instintiva es borrar la política o el bucket, y con eso se pierde la información necesaria para saber cuánto tiempo duró la exposición, que es lo primero que preguntará la autoridad.

# 6. Conclusiones

Un archivo en S3 queda a la vista de cualquiera con dos cambios de configuración y sin explotar ninguna vulnerabilidad: quitar el bloqueo de acceso público y añadir una política que conceda lectura a todo el mundo. La práctica mostró las dos piezas por separado y sin abrir nada a Internet. La política de la guía funciona: limitada a una dirección, entregó el archivo a una petición sin credenciales. Y el bloqueo funciona: con él activo, AWS rechazó esa misma política sin limitar.

Ninguno de los dos cambios basta por separado. Quitar el bloqueo no expone nada, y por eso es fácil hacerlo sin percibir el riesgo. El bloqueo existe para que el segundo cambio, la política pública, no pueda aplicarse por error, y en el paso 5 cumplió esa función aunque el usuario tenía permiso para cambiar la política del bucket.

El bloqueo viene activado en los buckets nuevos desde 2023, como mostró el paso 1. Un bucket creado hoy solo llega a ser público si alguien quita ese bloqueo. La medida más eficaz para una organización es que quitarlo no dependa de una sola persona: bloqueo a nivel de cuenta y una política de la organización que impida desactivarlo.

La corrección se da por terminada cuando la petición anónima vuelve a fallar, que es la evidencia de que el control funciona. En el paso 8 falló desde la misma dirección que poco antes leía el archivo.

Entre las prácticas adicionales, la auditoría mostró que el estado peligroso se detecta con unas pocas consultas por bucket, y que una política que AWS no considera pública merece igual una advertencia si concede algo a cualquiera. La política por carpeta y la dirección prefirmada mostraron que las dos necesidades que llevan a alguien a abrir un bucket, publicar algo y compartir algo, tienen solución sin abrirlo entero; la dirección prefirmada, además, dejó de servir a los pocos segundos de vencer. El versionado recuperó un archivo sobrescrito y borrado. Los casos de Verizon y Accenture recuerdan que el error ocurre en organizaciones con recursos y que el bucket expuesto puede ser de un proveedor.

Hacer la práctica en la cuenta de una organización obligó a resolver algo que la guía no plantea: cómo demostrar una exposición sin provocarla. Limitar el permiso a una sola dirección, después de comprobar que otra dirección quedaba fuera, aplica a la propia práctica el mínimo privilegio que el informe recomienda para los buckets de producción.

Lo que más me llevo de la práctica es la diferencia entre arreglar un bucket y arreglar el problema. El paso 8 arregla un bucket. El problema se arregla cuando quitar el bloqueo deja de ser una decisión que una persona puede tomar sola un viernes por la tarde.

# 7. Referencias

- Amazon Web Services. (2023a, 5 de enero). *Amazon S3 encrypts new objects by default*. AWS News Blog. https://aws.amazon.com/blogs/aws/amazon-s3-encrypts-new-objects-by-default/

- Amazon Web Services. (2023b, 5 de abril). *Amazon S3 now applies two security best practices to all new buckets by default*. https://aws.amazon.com/about-aws/whats-new/2023/04/amazon-s3-security-best-practices-buckets-default

- Amazon Web Services. (s. f.-a). *Blocking public access to your Amazon S3 storage*. Amazon Simple Storage Service User Guide. https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html

- Amazon Web Services. (s. f.-b). *Examples of Amazon S3 bucket policies*. Amazon Simple Storage Service User Guide. https://docs.aws.amazon.com/AmazonS3/latest/userguide/example-bucket-policies.html

- Amazon Web Services. (s. f.-c). *Download and upload objects with presigned URLs*. Amazon Simple Storage Service User Guide. https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-presigned-url.html

- Arkko, J., Cotton, M. y Vegoda, L. (2010). *IPv4 address blocks reserved for documentation* (RFC 5737). Internet Engineering Task Force. https://www.rfc-editor.org/rfc/rfc5737

- ISO/IEC. (2022). *ISO/IEC 27001:2022. Information security, cybersecurity and privacy protection: Information security management systems. Requirements*. International Organization for Standardization.

- Ley Estatutaria 1581 de 2012, por la cual se dictan disposiciones generales para la protección de datos personales. *Diario Oficial*, 48.587. Congreso de la República de Colombia.

- Ochoa Agudelo, E. A. (2026). *Práctica Bucket: laboratorio de bucket S3 público en AWS* [Guía de práctica]. Diplomado en Ciberseguridad, Politécnico Colombiano Jaime Isaza Cadavid.

- Reglamento (UE) 2016/679 del Parlamento Europeo y del Consejo, de 27 de abril de 2016 (Reglamento General de Protección de Datos). *Diario Oficial de la Unión Europea*, L 119. https://eur-lex.europa.eu/eli/reg/2016/679/oj

- *Seguridad en la nube* [Material del Diplomado en Ciberseguridad]. (s. f.). Politécnico Colombiano Jaime Isaza Cadavid.

- UpGuard. (2017a, 12 de julio). *Cloud leak: How a Verizon partner exposed millions of customer accounts*. https://www.upguard.com/breaches/verizon-cloud-leak

- UpGuard. (2017b, 10 de octubre). *System shock: How a cloud leak exposed Accenture's business*. https://www.upguard.com/breaches/cloud-leak-accenture
