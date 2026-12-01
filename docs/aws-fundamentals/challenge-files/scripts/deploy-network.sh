#!/usr/bin/env bash
# Crea el network stack (Parte A) con la template de starter/.
# Uso: ./scripts/deploy-network.sh <AllowedHttpCidr>
#      Ejemplo: ./scripts/deploy-network.sh 203.0.113.10/32
# Usa la IP pública del equipo donde abres el navegador, no la de AWS CloudShell.
# Opcional: INSTANCE_TYPE=<tipo> para elegir otro tipo elegible para Free Tier.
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

CIDR="${1:-}"
if ! [[ "$CIDR" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}/(3[0-2]|[12]?[0-9])$ ]]; then
  echo "Uso: $0 <AllowedHttpCidr>   (ejemplo: 203.0.113.10/32)" >&2
  exit 1
fi

delete_if_rollback_complete "$NETWORK_STACK"
if [ "$(stack_status "$NETWORK_STACK")" != "NONE" ]; then
  echo "El stack $NETWORK_STACK ya existe. Para modificarlo usa ./scripts/update-network.sh" >&2
  exit 1
fi

echo "Region: $REGION"
VPC_ID=$(aws ec2 describe-vpcs --filters Name=is-default,Values=true --query 'Vpcs[0].VpcId' --output text)
if [ "$VPC_ID" = "None" ] || [ -z "$VPC_ID" ]; then
  echo "ERROR: no existe default VPC en esta Region." >&2; exit 1
fi

FREE_TYPES=$(aws ec2 describe-instance-types \
  --filters Name=free-tier-eligible,Values=true Name=processor-info.supported-architecture,Values=x86_64 \
  --query 'InstanceTypes[].InstanceType' --output text | tr '\t' '\n' | sort)
if [ -z "$FREE_TYPES" ]; then
  echo "ERROR: la cuenta no muestra tipos x86_64 elegibles para Free Tier en esta Region." >&2; exit 1
fi

if [ -n "${INSTANCE_TYPE:-}" ]; then
  echo "$FREE_TYPES" | grep -qx "$INSTANCE_TYPE" || { echo "ERROR: $INSTANCE_TYPE no es elegible para Free Tier. Elegibles: $(echo $FREE_TYPES)" >&2; exit 1; }
else
  INSTANCE_TYPE=""
  for t in t3.micro t2.micro; do echo "$FREE_TYPES" | grep -qx "$t" && { INSTANCE_TYPE=$t; break; }; done
  [ -z "$INSTANCE_TYPE" ] && INSTANCE_TYPE=$(echo "$FREE_TYPES" | head -n1)
fi

AZS=$(aws ec2 describe-instance-type-offerings --location-type availability-zone \
  --filters Name=instance-type,Values="$INSTANCE_TYPE" --query 'InstanceTypeOfferings[].Location' --output text | tr '\t' ',')
SUBNET_ID=$(aws ec2 describe-subnets \
  --filters Name=vpc-id,Values="$VPC_ID" Name=default-for-az,Values=true Name=availability-zone,Values="$AZS" \
  --query 'Subnets[0].SubnetId' --output text)
if [ "$SUBNET_ID" = "None" ] || [ -z "$SUBNET_ID" ]; then
  echo "ERROR: no hay una subnet por defecto en una AZ que ofrezca $INSTANCE_TYPE." >&2; exit 1
fi

cat > "$STATE_DIR/network-params.env" <<PARAMS
VPC_ID=$VPC_ID
SUBNET_ID=$SUBNET_ID
INSTANCE_TYPE=$INSTANCE_TYPE
ALLOWED_HTTP_CIDR=$CIDR
PARAMS

echo "VPC: $VPC_ID | Subnet: $SUBNET_ID | InstanceType: $INSTANCE_TYPE | AllowedHttpCidr: $CIDR"
echo "Creando el stack $NETWORK_STACK..."
if ! aws cloudformation deploy \
  --stack-name "$NETWORK_STACK" \
  --template-file "$ROOT_DIR/starter/network-template.yaml" \
  --parameter-overrides VpcId="$VPC_ID" SubnetId="$SUBNET_ID" InstanceType="$INSTANCE_TYPE" AllowedHttpCidr="$CIDR"; then
  print_failures "$NETWORK_STACK"; exit 1
fi

echo ""
echo "Stack: $(stack_status "$NETWORK_STACK")"
echo "WebsiteUrl: $(stack_output "$NETWORK_STACK" WebsiteUrl)"
echo "El servidor web puede tardar 1-2 minutos en arrancar después de CREATE_COMPLETE."
