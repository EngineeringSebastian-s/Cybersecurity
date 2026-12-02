#!/usr/bin/env bash
# Auditoría de exposición pública de buckets S3.
#
# Por cada bucket consulta cinco cosas: cuántos de los cuatro ajustes del bloqueo de acceso público están activos,
# si AWS considera pública su política, si la política concede algo a cualquier principal ("Principal": "*") aunque
# sea con condiciones, el cifrado por defecto y el versionado. Con eso emite un veredicto por bucket.
#
# Código de salida, con la convención de los sistemas de monitoreo:
#   0  todos los buckets protegidos
#   1  hay advertencias (bloqueo incompleto, comodín en la política, sin versionado o sin cifrado)
#   2  algún bucket está expuesto a Internet
# Así puede ponerse en una tarea programada o en un flujo de integración continua que falle si aparece un bucket
# abierto.
#
# Uso:  bash auditar_buckets.sh [bucket ...]
#       Sin argumentos revisa todos los buckets de la cuenta (requiere el permiso s3:ListAllMyBuckets).
set -u
AWS="${AWS:-aws}"

fila() {  # imprime una fila de la tabla; printf rellena por bytes y las letras con tilde ocupan dos
  local anchos=(42 8 9 8 10) i=0 s extra
  for s in "$@"; do
    if [ "$i" -lt 5 ]; then
      extra=$(( $(printf '%s' "$s" | wc -c) - $(printf '%s' "$s" | LC_ALL=C.UTF-8 wc -m) ))
      printf "%-$(( ${anchos[$i]} + extra ))s " "$s"
    else
      printf '%s' "$s"
    fi
    i=$((i+1))
  done
  printf '\n'
}

if [ "$#" -gt 0 ]; then
  BUCKETS="$*"
else
  BUCKETS=$($AWS s3api list-buckets --query 'Buckets[].Name' --output text | tr -d '\r')
fi

echo "=== AUDITORÍA DE ACCESO PÚBLICO EN BUCKETS S3 ==="
fila "BUCKET" "BLOQUEO" "POLÍTICA" "CIFRADO" "VERSIONADO" "VEREDICTO"
total=0; expuestos=0; advertencias=0
for b in $BUCKETS; do
  total=$((total+1))

  bpa=$($AWS s3api get-public-access-block --bucket "$b" --output text \
        --query 'PublicAccessBlockConfiguration.[BlockPublicAcls,IgnorePublicAcls,BlockPublicPolicy,RestrictPublicBuckets]' \
        2>/dev/null | tr -d '\r')
  n=$(echo "$bpa" | grep -o True | wc -l | tr -d ' ')

  estado=$($AWS s3api get-bucket-policy-status --bucket "$b" --query 'PolicyStatus.IsPublic' --output text \
           2>/dev/null | tr -d '\r')
  case "$estado" in True) politica="pública";; False) politica="privada";; *) politica="ninguna";; esac

  comodin=no
  if [ "$politica" != "ninguna" ]; then
    doc=$($AWS s3api get-bucket-policy --bucket "$b" --query Policy --output text 2>/dev/null | tr -d '\r')
    echo "$doc" | grep -Eq '"Principal" *: *("\*"|\{ *"AWS" *: *"\*")' && comodin=si
  fi

  cifrado=$($AWS s3api get-bucket-encryption --bucket "$b" --output text \
            --query 'ServerSideEncryptionConfiguration.Rules[0].ApplyServerSideEncryptionByDefault.SSEAlgorithm' \
            2>/dev/null | tr -d '\r')
  [ -z "$cifrado" ] && cifrado="no"

  versionado=$($AWS s3api get-bucket-versioning --bucket "$b" --query Status --output text 2>/dev/null | tr -d '\r')
  case "$versionado" in Enabled) versionado="activo";; Suspended) versionado="suspendido";; *) versionado="no";; esac

  if [ "$politica" = "pública" ] && [ "$n" != 4 ]; then
    veredicto="[CRÍTICA] EXPUESTO a Internet"; expuestos=$((expuestos+1))
  elif [ "$politica" = "pública" ]; then
    veredicto="[ALTA] política pública retenida solo por el bloqueo"; advertencias=$((advertencias+1))
  elif [ "$n" != 4 ]; then
    veredicto="[MEDIA] bloqueo incompleto: a un cambio de quedar expuesto"; advertencias=$((advertencias+1))
  else
    obs=""
    [ "$comodin" = si ] && obs="Principal * condicionado"
    [ "$versionado" != activo ] && obs="${obs:+$obs; }sin versionado"
    [ "$cifrado" = no ] && obs="${obs:+$obs; }sin cifrado"
    if [ -n "$obs" ]; then
      veredicto="[BAJA] revisar: $obs"; advertencias=$((advertencias+1))
    else
      veredicto="OK protegido"
    fi
  fi
  fila "$b" "$n de 4" "$politica" "$cifrado" "$versionado" "$veredicto"
done

echo "Buckets revisados: $total. Expuestos: $expuestos. Con advertencias: $advertencias."
rc=0
[ "$advertencias" -gt 0 ] && rc=1
[ "$expuestos" -gt 0 ] && rc=2
echo "Código de salida: $rc"
exit $rc
