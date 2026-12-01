#!/usr/bin/env bash
# Crea o actualiza el serverless stack (Parte B) con la template de starter/.
# Uso: ./scripts/deploy-api.sh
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

delete_if_rollback_complete "$API_STACK"
echo "Region: $REGION"
echo "Desplegando el stack $API_STACK..."
set +e
OUT=$(aws cloudformation deploy \
  --stack-name "$API_STACK" \
  --template-file "$ROOT_DIR/starter/serverless-api-template.yaml" \
  --capabilities CAPABILITY_IAM CAPABILITY_NAMED_IAM \
  --no-fail-on-empty-changeset 2>&1)
RC=$?
set -e
echo "$OUT"
if [ $RC -ne 0 ]; then
  print_failures "$API_STACK"; exit 1
fi

echo ""
echo "Stack: $(stack_status "$API_STACK")"
URL=$(stack_output "$API_STACK" ApiInvokeUrl)
if [ "$URL" = "None" ] || [ -z "$URL" ]; then
  echo "AVISO: el stack no expone el Output ApiInvokeUrl."
else
  echo "ApiInvokeUrl: $URL"
fi
