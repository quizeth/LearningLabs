#!/usr/bin/env bash
# Crea un change set con los cambios de starter/network-template.yaml.
# NO lo ejecuta: revísalo y ejecútalo desde AWS Management Console.
# Uso: ./scripts/update-network.sh [AllowedHttpCidr]
#      Sin argumento conserva el AllowedHttpCidr actual.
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

[ -f "$STATE_DIR/network-params.env" ] || { echo "ERROR: ejecuta primero ./scripts/deploy-network.sh" >&2; exit 1; }
# shellcheck disable=SC1091
source "$STATE_DIR/network-params.env"

if [ -n "${1:-}" ]; then
  if ! [[ "$1" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}/(3[0-2]|[12]?[0-9])$ ]]; then
    echo "ERROR: $1 no es un CIDR IPv4 válido." >&2; exit 1
  fi
  ALLOWED_HTTP_CIDR="$1"
  sed -i "s|^ALLOWED_HTTP_CIDR=.*|ALLOWED_HTTP_CIDR=$1|" "$STATE_DIR/network-params.env"
fi
[ "$ALLOWED_HTTP_CIDR" = "0.0.0.0/0" ] && echo "AVISO: 0.0.0.0/0 solo se admite como fallback de aula durante la validación."

STATUS=$(stack_status "$NETWORK_STACK")
case "$STATUS" in
  CREATE_COMPLETE|UPDATE_COMPLETE|UPDATE_ROLLBACK_COMPLETE) ;;
  *) echo "ERROR: el stack $NETWORK_STACK está en $STATUS y no admite cambios." >&2; exit 1 ;;
esac

echo "Creando change set para $NETWORK_STACK (no se ejecutará)..."
set +e
OUT=$(aws cloudformation deploy \
  --stack-name "$NETWORK_STACK" \
  --template-file "$ROOT_DIR/starter/network-template.yaml" \
  --parameter-overrides VpcId="$VPC_ID" SubnetId="$SUBNET_ID" InstanceType="$INSTANCE_TYPE" AllowedHttpCidr="$ALLOWED_HTTP_CIDR" \
  --no-execute-changeset --fail-on-empty-changeset 2>&1)
RC=$?
set -e
if [ $RC -ne 0 ]; then
  echo "$OUT"
  if echo "$OUT" | grep -qi "No changes"; then
    echo ""
    echo "NO HAY CAMBIOS: la template y los parámetros son iguales a los desplegados. No se ha creado ningún change set."
  fi
  exit 1
fi

read -r CS_ID CS_NAME < <(aws cloudformation list-change-sets --stack-name "$NETWORK_STACK" \
  --query "sort_by(Summaries[?Status=='CREATE_COMPLETE'], &CreationTime)[-1].[ChangeSetId,ChangeSetName]" --output text)
echo "$CS_ID" > "$STATE_DIR/network-changeset-id"

echo ""
echo "Change set creado: $CS_NAME"
aws cloudformation describe-change-set --stack-name "$NETWORK_STACK" --change-set-name "$CS_ID" \
  --query 'Changes[].ResourceChange.[Action,LogicalResourceId,ResourceType,Replacement]' --output table
echo ""
echo "Siguiente: CloudFormation > $NETWORK_STACK > Change sets > $CS_NAME."
echo "Revísalo y, si solo contiene la modificación prevista, pulsa Execute change set."
