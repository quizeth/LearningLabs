#!/usr/bin/env bash
# Elimina los dos stacks del challenge y el log group residual de la function.
# Uso: ./scripts/cleanup.sh   (después: ./scripts/validate.sh cleanup)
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
  local result
  if result=$(aws cloudformation describe-stacks --stack-name "$1" \
    --query 'Stacks[0].StackStatus' --output text 2>&1); then
    printf '%s\n' "$result"
  elif [[ "$result" == *"does not exist"* ]]; then
    echo "NONE"
  else
    echo "$result" >&2
    echo "ERROR"
  fi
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

# Registrar los recursos antes de borrarlos, para que validate.sh cleanup pueda comprobarlos.
{
  if [ "$(stack_status "$NETWORK_STACK")" != "NONE" ]; then
    echo "INSTANCE_ID=$(stack_resource "$NETWORK_STACK" WebInstance)"
    echo "SG_ID=$(stack_resource "$NETWORK_STACK" WebSecurityGroup)"
  fi
  if [ "$(stack_status "$API_STACK")" != "NONE" ]; then
    echo "TABLE_NAME=$(stack_resource "$API_STACK" ItemsTable)"
    echo "FUNCTION_NAME=$(stack_resource "$API_STACK" ItemsFunction)"
    echo "API_ID=$(stack_resource "$API_STACK" HttpApi)"
  fi
} > "$STATE_DIR/resources.new"
# Conservar valores anteriores para poder localizar recursos residuales.
if [ -f "$STATE_DIR/resources.env" ]; then
  while IFS='=' read -r k v; do
    [ -n "$k" ] || continue
    grep -q "^$k=" "$STATE_DIR/resources.new" || echo "$k=$v" >> "$STATE_DIR/resources.new"
  done < "$STATE_DIR/resources.env"
else
  echo "AWS_REGION=$REGION" >> "$STATE_DIR/resources.new"
  ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
  echo "AWS_ACCOUNT_ID=$ACCOUNT_ID" >> "$STATE_DIR/resources.new"
fi
if ! grep -q '^AWS_REGION=' "$STATE_DIR/resources.new"; then
  NS_STATUS=$(stack_status "$NETWORK_STACK") || NS_STATUS=ERROR
  AS_STATUS=$(stack_status "$API_STACK") || AS_STATUS=ERROR
  if { [ "$NS_STATUS" != "NONE" ] && [ "$NS_STATUS" != "ERROR" ]; } ||
     { [ "$AS_STATUS" != "NONE" ] && [ "$AS_STATUS" != "ERROR" ]; }; then
    echo "AWS_REGION=$REGION" >> "$STATE_DIR/resources.new"
    ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
    echo "AWS_ACCOUNT_ID=$ACCOUNT_ID" >> "$STATE_DIR/resources.new"
  fi
fi
mv "$STATE_DIR/resources.new" "$STATE_DIR/resources.env"
# shellcheck disable=SC1091
source "$STATE_DIR/resources.env"

delete_stack() {
  if [ "$(stack_status "$1")" = "NONE" ]; then
    echo "El stack $1 no existe. Nada que eliminar."; return 0
  fi
  echo "Eliminando $1..."
  aws cloudformation delete-stack --stack-name "$1"
  if aws cloudformation wait stack-delete-complete --stack-name "$1"; then
    echo "$1 eliminado."
  else
    echo "ERROR: $1 no se ha eliminado correctamente."; print_failures "$1"; return 1
  fi
}

RC=0
delete_stack "$API_STACK" || RC=1
delete_stack "$NETWORK_STACK" || RC=1

if [ -n "${FUNCTION_NAME:-}" ] && [ "$FUNCTION_NAME" != "None" ]; then
  LG="/aws/lambda/$FUNCTION_NAME"
  if aws logs describe-log-groups --log-group-name-prefix "$LG" --query "logGroups[?logGroupName=='$LG'] | length(@)" --output text | grep -qx 1; then
    aws logs delete-log-group --log-group-name "$LG" && echo "Log group residual eliminado: $LG"
  fi
fi

echo ""
echo "Siguiente: ./scripts/validate.sh cleanup"
echo "Recuerda: eliminar recursos detiene el consumo futuro, pero no restaura los créditos ya consumidos."
exit $RC
