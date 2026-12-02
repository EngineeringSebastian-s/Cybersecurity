#!/usr/bin/env bash
# Práctica "Bucket S3 público en AWS" (Laboratorio 7), paso a paso con la CLI oficial de AWS.
#
# La cuenta en que se ejecuta pertenece a una organización y aloja servicios en uso, así que la práctica no deja
# nada abierto a Internet en ningún momento:
#   - el bloqueo de acceso público del bucket no se desactiva;
#   - la política PublicReadGetObject de la guía se aplica tal cual y el bloqueo la rechaza;
#   - la lectura anónima se valida con la misma política limitada a una dirección IP (/32), que AWS no considera
#     pública: primero con la IP de otro equipo (403) y después con la IP pública de este equipo (200).
# Después ejecuta las prácticas adicionales (auditoría, política limitada a una carpeta, dirección prefirmada que
# vence, cifrado y versionado) y borra los dos buckets con todas sus versiones. Si algo falla a mitad de camino,
# la limpieza de emergencia del final borra igualmente los buckets.
#
# Uso:  BUCKET=<nombre> [CONTROL=<nombre>] SALIDAS=<carpeta> bash practica_bucket.sh
# Requisitos: AWS CLI con credenciales y curl. La CLI v1 firma las direcciones prefirmadas con el formato antiguo,
# que S3 ya no acepta en buckets nuevos: hay que pedirle la versión 4 en el archivo de configuración
#   [default]
#   s3 =
#       signature_version = s3v4
set -u
: "${BUCKET:?Definir BUCKET}"
CONTROL="${CONTROL:-$BUCKET-control}"
SALIDAS="${SALIDAS:-./salidas}"
AWS="${AWS:-aws}"
REGION="${AWS_DEFAULT_REGION:-us-east-1}"
BASE="https://$BUCKET.s3.$REGION.amazonaws.com"
IP_AJENA="203.0.113.10"                # dirección reservada para documentación (RFC 5737): nunca es la del equipo
ETIQUETAS='TagSet=[{Key=Proposito,Value=laboratorio-academico},{Key=Expira,Value=mismo-dia}]'
DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$SALIDAS"
TMP="_tmp_practica"; mkdir -p "$TMP"   # ruta relativa: la CLI en Windows no entiende /tmp de Git Bash

paso() { ARCH="$SALIDAS/$1.txt"; : > "$ARCH"; echo "=== $2 ===" | tee -a "$ARCH"; echo "AWS, región $REGION ($(date '+%Y-%m-%d %H:%M:%S %z'))" | tee -a "$ARCH"; }
cmd()  { echo "\$ aws $*" | tee -a "$ARCH"; $AWS "$@" 2>&1 | tr -d '\r' | sed '/^$/d' | tee -a "$ARCH"; }
nota() { echo "# $*" | tee -a "$ARCH"; }
http() {  # petición sin credenciales: línea de estado, tipo de contenido y cuerpo
  curl -s -i "$1" | tr -d '\r' | awk 'NR==1{print;next} /^$/{c=1;next} c && !/^<\?xml/{print;next} tolower($0)~/^content-type/{print}' | tee -a "$ARCH"
}
anonimo() { local u="$BASE/${1:-prueba.txt}"; echo "\$ curl -i \"$u\"    (sin credenciales)" | tee -a "$ARCH"; http "$u"; }
prefirmada() { echo "\$ curl -i \"<dirección prefirmada>\"" | tee -a "$ARCH"; http "$PRE"; }
politica_ip() {  # $1: IP, $2: recurso dentro del bucket, $3: Sid, $4: archivo de salida
  cat > "$4" <<JSON
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "$3",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::$BUCKET/$2",
      "Condition": { "IpAddress": { "aws:SourceIp": "$1/32" } }
    }
  ]
}
JSON
}
auditar() {
  paso "$1" "$2"
  echo "\$ bash auditar_buckets.sh $BUCKET $CONTROL" | tee -a "$ARCH"
  AWS="$AWS" bash "$DIR/auditar_buckets.sh" "$BUCKET" "$CONTROL" 2>&1 | tr -d '\r' | tee -a "$ARCH"
}
vaciar() {  # borra todas las versiones y marcas de borrado de un bucket, dejando constancia de cada orden
  local b="$1" q k v
  for q in Versions DeleteMarkers; do
    $AWS s3api list-object-versions --bucket "$b" --query "$q[].[Key,VersionId]" --output text 2>/dev/null | tr -d '\r' |
    while IFS=$'\t' read -r k v; do
      [ -z "$k" ] || [ "$k" = None ] && continue
      echo "\$ aws s3api delete-object --bucket $b --key $k --version-id $v" | tee -a "$ARCH"
      $AWS s3api delete-object --bucket "$b" --key "$k" --version-id "$v" >/dev/null 2>>"$ARCH"
    done
  done
}
emergencia() {  # se ejecuta siempre al salir: si quedó algún bucket, lo vacía y lo borra
  local b
  for b in "$BUCKET" "$CONTROL"; do
    if $AWS s3api head-bucket --bucket "$b" >/dev/null 2>&1; then
      echo "Limpieza de emergencia: $b" >&2
      ARCH=/dev/null; vaciar "$b"; $AWS s3api delete-bucket --bucket "$b" >&2
    fi
  done
  rm -rf "$TMP"
}
trap emergencia EXIT

paso 00_contexto "PASO 0. Identidad y región"
cmd sts get-caller-identity --output json
IP=$(curl -s https://checkip.amazonaws.com | tr -d '\r\n')
nota "IP pública de este equipo: $IP"

paso 01_crear_bucket "PASO 1. Crear el bucket"
cmd s3api create-bucket --bucket "$BUCKET" --output json
cmd s3api put-bucket-tagging --bucket "$BUCKET" --tagging "$ETIQUETAS"
nota "Configuración con la que nace el bucket, sin haber ajustado nada:"
cmd s3api get-public-access-block --bucket "$BUCKET" --output json
cmd s3api get-bucket-ownership-controls --bucket "$BUCKET" --output json
cmd s3api get-bucket-encryption --bucket "$BUCKET" --output json \
    --query "ServerSideEncryptionConfiguration.Rules[0].ApplyServerSideEncryptionByDefault"

paso 02_subir_archivo "PASO 2. Subir el archivo de prueba"
printf 'Este es un archivo público de laboratorio.\nNo contiene información sensible.\n' > "$TMP/prueba.txt"
cmd s3 cp "$TMP/prueba.txt" "s3://$BUCKET/prueba.txt" --no-progress
cmd s3 ls "s3://$BUCKET/"

paso 03_acceso_denegado "PASO 3. Abrir el archivo sin sesión: Access Denied"
anonimo

paso 05_politica_publica "PASOS 4 y 5. Política PublicReadGetObject de la guía, con el bloqueo activo"
nota "El bloqueo de acceso público se mantiene. Se aplica la política de la guía tal cual:"
cat > "$TMP/politica_publica.json" <<JSON
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::$BUCKET/*"
    }
  ]
}
JSON
tee -a "$ARCH" < "$TMP/politica_publica.json"
cmd s3api put-bucket-policy --bucket "$BUCKET" --policy "file://$TMP/politica_publica.json"
anonimo

paso 06_lectura_anonima "PASO 6. Validar la lectura anónima con la política limitada a una IP"
nota "Misma política, con la condición aws:SourceIp. Primero con la IP de otro equipo ($IP_AJENA):"
politica_ip "$IP_AJENA" "*" "PublicReadGetObject" "$TMP/politica_ajena.json"
grep -E '"Sid"|"Resource"|"Condition"' "$TMP/politica_ajena.json" | tee -a "$ARCH"
cmd s3api put-bucket-policy --bucket "$BUCKET" --policy "file://$TMP/politica_ajena.json"
anonimo
nota "Ahora con la IP pública de este equipo:"
politica_ip "$IP" "*" "PublicReadGetObject" "$TMP/politica_ip.json"
grep -E '"Condition"' "$TMP/politica_ip.json" | tee -a "$ARCH"
cmd s3api put-bucket-policy --bucket "$BUCKET" --policy "file://$TMP/politica_ip.json"
cmd s3api get-bucket-policy-status --bucket "$BUCKET" --output json
anonimo

paso 09_auditoria_antes "PRÁCTICA ADICIONAL. Auditoría con la política del paso 6 todavía aplicada"
nota "Bucket de contraste, con versionado y sin política:"
cmd s3api create-bucket --bucket "$CONTROL" --output json
cmd s3api put-bucket-tagging --bucket "$CONTROL" --tagging "$ETIQUETAS"
cmd s3api put-bucket-versioning --bucket "$CONTROL" --versioning-configuration Status=Enabled
echo "\$ bash auditar_buckets.sh $BUCKET $CONTROL" | tee -a "$ARCH"
AWS="$AWS" bash "$DIR/auditar_buckets.sh" "$BUCKET" "$CONTROL" 2>&1 | tr -d '\r' | tee -a "$ARCH"

paso 08_corregir "PASO 8. Corregir: borrar la política y comprobar el bloqueo"
cmd s3api delete-bucket-policy --bucket "$BUCKET"
cmd s3api get-bucket-policy --bucket "$BUCKET"
cmd s3api get-public-access-block --bucket "$BUCKET" --output json
anonimo

paso 10_alcance_minimo "PRÁCTICA ADICIONAL. Publicar solo una carpeta"
printf 'Aviso público de la práctica.\n' > "$TMP/aviso.txt"
printf 'Listado ficticio de clientes para la práctica.\n' > "$TMP/clientes.txt"
cmd s3 cp "$TMP/aviso.txt" "s3://$BUCKET/publico/aviso.txt" --no-progress
cmd s3 cp "$TMP/clientes.txt" "s3://$BUCKET/privado/clientes.txt" --no-progress
politica_ip "$IP" "publico/*" "LecturaSoloCarpetaPublica" "$TMP/politica_carpeta.json"
grep -E '"Sid"|"Resource"|"Condition"' "$TMP/politica_carpeta.json" | tee -a "$ARCH"
cmd s3api put-bucket-policy --bucket "$BUCKET" --policy "file://$TMP/politica_carpeta.json"
anonimo publico/aviso.txt
anonimo privado/clientes.txt
anonimo prueba.txt
cmd s3api delete-bucket-policy --bucket "$BUCKET"

paso 11_url_prefirmada "PRÁCTICA ADICIONAL. Compartir un archivo privado con una dirección prefirmada que vence"
nota "Sin política en el bucket, el archivo privado no se puede leer sin credenciales:"
anonimo privado/clientes.txt
echo "\$ aws s3 presign s3://$BUCKET/privado/clientes.txt --expires-in 15" | tee -a "$ARCH"
PRE=$($AWS s3 presign "s3://$BUCKET/privado/clientes.txt" --expires-in 15 | tr -d '\r')
INICIO=$(date +%s)
echo "$PRE" | sed -E 's/(X-Amz-(Credential|Signature|Security-Token))=[^&]*/\1=.../g' | tee -a "$ARCH"
nota "Recién generada:"
prefirmada

paso 12_cifrado_versionado "PRÁCTICA ADICIONAL. Cifrado por defecto y versionado"
cmd s3api put-bucket-encryption --bucket "$BUCKET" --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"},"BucketKeyEnabled":true}]}'
cmd s3api get-bucket-encryption --bucket "$BUCKET" --output json
cmd s3api put-bucket-versioning --bucket "$BUCKET" --versioning-configuration Status=Enabled
cmd s3api get-bucket-versioning --bucket "$BUCKET" --output json
nota "Prueba de integridad: se sobrescribe prueba.txt por error y después se borra."
printf 'Contenido sustituido por error.\n' > "$TMP/prueba_v2.txt"
cmd s3 cp "$TMP/prueba_v2.txt" "s3://$BUCKET/prueba.txt" --no-progress
cmd s3 rm "s3://$BUCKET/prueba.txt"
cmd s3api list-object-versions --bucket "$BUCKET" --prefix prueba.txt --output table \
    --query "[Versions[].[VersionId,IsLatest,Size], DeleteMarkers[].[VersionId,IsLatest,'marca de borrado']][]"
nota "Recuperación: la versión original sigue guardada y se restaura como actual."
cmd s3api copy-object --bucket "$BUCKET" --key prueba.txt --copy-source "$BUCKET/prueba.txt?versionId=null" \
    --query "CopyObjectResult.LastModified" --output text
cmd s3 cp "s3://$BUCKET/prueba.txt" -

ARCH="$SALIDAS/11_url_prefirmada.txt"
while [ $(( $(date +%s) - INICIO )) -lt 20 ]; do $AWS s3api head-bucket --bucket "$BUCKET" >/dev/null 2>&1; done
nota "$(( $(date +%s) - INICIO )) s después de generarla (vence a los 15 s):"
prefirmada

auditar 13_auditoria_despues "PRÁCTICA ADICIONAL. Auditoría después de la corrección y del endurecimiento"

paso 99_limpieza "LIMPIEZA. Borrar todas las versiones y los dos buckets"
for b in "$BUCKET" "$CONTROL"; do
  vaciar "$b"
  cmd s3api delete-bucket --bucket "$b"
  # S3 tarda unos segundos en propagar el borrado: se espera (hasta 60 s) antes de la comprobación final
  t0=$(date +%s)
  while $AWS s3api head-bucket --bucket "$b" >/dev/null 2>&1 && [ $(( $(date +%s) - t0 )) -lt 60 ]; do :; done
  cmd s3api head-bucket --bucket "$b"
done
