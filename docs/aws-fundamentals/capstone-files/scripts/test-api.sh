#!/usr/bin/env bash
# Ejecuta los cuatro casos obligatorios contra la Invoke URL del stack.
# Resultado legible en pantalla y en evidence/api-results.tsv.
# Uso: ./scripts/test-api.sh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
STATE_DIR="$ROOT_DIR/.challenge"
EVIDENCE_DIR="$ROOT_DIR/evidence"
NETWORK_STACK="${NETWORK_STACK:-challenge-network}"
API_STACK="${API_STACK:-challenge-serverless-api}"
mkdir -p "$STATE_DIR" "$EVIDENCE_DIR"

REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-$(aws configure get region 2>/dev/null || true)}}"
if [ -z "$REGION" ]; then
  echo "ERROR: no se ha detectado la Region. Abre AWS CloudShell en la Region asignada a tu AWS Project." >&2
  exit 1
fi
export AWS_DEFAULT_REGION="$REGION"

stack_status() {
  aws cloudformation describe-stacks --stack-name "$1" \
    --query 'Stacks[0].StackStatus' --output text 2>/dev/null || echo "NONE"
}

stack_output() {
  aws cloudformation describe-stacks --stack-name "$1" \
    --query "Stacks[0].Outputs[?OutputKey=='$2'].OutputValue | [0]" --output text 2>/dev/null || echo "None"
}

stack_resource() {
  aws cloudformation describe-stack-resources --stack-name "$1" \
    --query "StackResources[?LogicalResourceId=='$2'].PhysicalResourceId | [0]" --output text 2>/dev/null || echo "None"
}

print_failures() {
  echo ""
  echo "Eventos con error en el stack $1:"
  aws cloudformation describe-stack-events --stack-name "$1" \
    --query "StackEvents[?contains(ResourceStatus,'FAILED')].[LogicalResourceId,ResourceStatus,ResourceStatusReason] | [0:8]" \
    --output table 2>/dev/null || true
}

delete_if_rollback_complete() {
  if [ "$(stack_status "$1")" = "ROLLBACK_COMPLETE" ]; then
    echo "El stack $1 está en ROLLBACK_COMPLETE (falló su creación). Se elimina para volver a crearlo..."
    aws cloudformation delete-stack --stack-name "$1"
    aws cloudformation wait stack-delete-complete --stack-name "$1"
  fi
}

URL=$(stack_output "$API_STACK" ApiInvokeUrl)
if [ "$URL" = "None" ] || [ -z "$URL" ]; then
  echo "ERROR: el stack $API_STACK no expone el Output ApiInvokeUrl." >&2; exit 1
fi
URL="${URL%/}"
RESULTS="$EVIDENCE_DIR/api-results.tsv"
TMP=$(mktemp -d)
printf "case\tmethod\tpath\texpected\tstatus\tapiRequestId\tlambdaRequestId\tbody\n" > "$RESULTS"

call() {  # case method path expected body
  local hdr="$TMP/h" out="$TMP/b" status api lam
  if [ -n "$5" ]; then
    status=$(curl -s -m 15 -X "$2" -H "Content-Type: application/json" -d "$5" -D "$hdr" -o "$out" -w '%{http_code}' "$URL$3" || echo "000")
  else
    status=$(curl -s -m 15 -X "$2" -D "$hdr" -o "$out" -w '%{http_code}' "$URL$3" || echo "000")
  fi
  api=$(grep -i '^x-api-request-id:' "$hdr" 2>/dev/null | head -1 | cut -d' ' -f2 | tr -d '\r')
  [ -z "$api" ] && api=$(grep -i '^apigw-requestid:' "$hdr" 2>/dev/null | head -1 | cut -d' ' -f2 | tr -d '\r')
  lam=$(grep -i '^x-lambda-request-id:' "$hdr" 2>/dev/null | head -1 | cut -d' ' -f2 | tr -d '\r')
  printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" "$1" "$2" "$3" "$4" "$status" "${api:--}" "${lam:--}" "$(tr -d '\n\t' < "$out" 2>/dev/null)" >> "$RESULTS"
}

call 1 PUT /items 200 '{"id": "item-001", "name": "AWS Fundamentals"}'
call 2 GET /items/item-001 200 ''
call 3 GET /items/item-999 404 ''
call 4 PUT /items 400 '{"id": "item-002"}'
rm -rf "$TMP"

echo "Invoke URL: $URL"
echo ""
awk -F'\t' 'NR==1{printf "%-4s %-6s %-18s %-8s %-6s %-38s %s\n","Caso","Método","Path","Esperado","HTTP","Lambda requestId","Body"; next}
{printf "%-4s %-6s %-18s %-8s %-6s %-38s %s\n",$1,$2,$3,$4,$5,$7,$8}' "$RESULTS"
echo ""
echo "Resultado guardado en evidence/api-results.tsv"
