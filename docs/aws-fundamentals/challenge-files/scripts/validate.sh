#!/usr/bin/env bash
# Autoevaluación del challenge.
# Uso: ./scripts/validate.sh            -> criterios A01-A07 y B01-B11
#      ./scripts/validate.sh cleanup    -> criterios C01-C03 (después de cleanup.sh)
# Resultado: evidence/validation-report.txt o evidence/cleanup-report.txt
# Un FAIL indica qué criterio no se cumple, no cómo corregirlo.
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
set +e   # una comprobación fallida no debe detener las demás

MODE="${1:-full}"
PASS=0; FAILN=0; WARNN=0; MANUALN=0
LINES=()
rec() {  # status id text
  case "$1" in PASS) PASS=$((PASS+1));; FAIL) FAILN=$((FAILN+1));; WARN) WARNN=$((WARNN+1));; MANUAL) MANUALN=$((MANUALN+1));; esac
  local line; line=$(printf "%-6s %-4s %s" "$1" "$2" "$3")
  echo "$line"; LINES+=("$line")
}
has_type() { echo "$RES_TYPES" | grep -qx "$1"; }

# ---------------------------------------------------------------- cleanup --
if [ "$MODE" = "cleanup" ]; then
  REPORT="$EVIDENCE_DIR/cleanup-report.txt"
  echo "Validación de limpieza - Region $REGION"
  IDENTITY_STATUS="OK"
  CURRENT_ACCOUNT=$(aws sts get-caller-identity --query Account --output text 2>/dev/null)
  if [ ! -f "$STATE_DIR/resources.env" ]; then
    IDENTITY_STATUS="No hay registro previo del challenge"
  else
    # shellcheck disable=SC1091
    source "$STATE_DIR/resources.env"
    if [ -z "${AWS_REGION:-}" ] || [ -z "${AWS_ACCOUNT_ID:-}" ]; then
      IDENTITY_STATUS="El registro no contiene la Region y la cuenta originales"
    elif [ "$AWS_REGION" != "$REGION" ] || [ "$AWS_ACCOUNT_ID" != "$CURRENT_ACCOUNT" ]; then
      IDENTITY_STATUS="La cuenta o Region actual no coincide con la del challenge"
    fi
  fi

  if [ -z "$CURRENT_ACCOUNT" ] && [ "$IDENTITY_STATUS" = "OK" ]; then
    IDENTITY_STATUS="No se pudo consultar la identidad de AWS"
  fi
  if [ "$IDENTITY_STATUS" != "OK" ] || [ -z "$CURRENT_ACCOUNT" ]; then
    rec MANUAL C01 "$IDENTITY_STATUS; no se puede confirmar la ausencia de los stacks"
    rec MANUAL C02 "$IDENTITY_STATUS; verifica EC2 y el security group en la consola"
    rec MANUAL C03 "$IDENTITY_STATUS; verifica DynamoDB, Lambda, log group y API en la consola"
  else
    NS=$(stack_status "$NETWORK_STACK")
    AS=$(stack_status "$API_STACK")
    if [ "$NS" = "ERROR" ] || [ "$AS" = "ERROR" ]; then
      rec MANUAL C01 "No se pudieron consultar ambos stacks; revisa AWS CLI, permisos y Region"
    elif [ "$NS" = "NONE" ] && [ "$AS" = "NONE" ]; then
      rec PASS C01 "Los dos stacks ya no existen"
    else
      rec FAIL C01 "Stacks pendientes: $NETWORK_STACK=$NS, $API_STACK=$AS"
    fi

    PEND=""; UNKNOWN=""
    if [ -n "${INSTANCE_ID:-}" ] && [ "$INSTANCE_ID" != "None" ]; then
      if OUT=$(aws ec2 describe-instances --instance-ids "$INSTANCE_ID" \
        --query 'Reservations[0].Instances[0].State.Name' --output text 2>&1); then
        if [ -z "$OUT" ] || [ "$OUT" = "None" ]; then
          UNKNOWN="$UNKNOWN instance-query-incomplete"
        elif [ "$OUT" != "terminated" ]; then
          PEND="$PEND instance=$OUT"
        fi
      elif [[ "$OUT" != *"InvalidInstanceID.NotFound"* ]] && [[ "$OUT" != *"does not exist"* ]]; then
        UNKNOWN="$UNKNOWN instance-query-failed"
        echo "$OUT" >&2
      fi
    else
      UNKNOWN="$UNKNOWN instance-id-missing"
    fi
    if [ -n "${SG_ID:-}" ] && [ "$SG_ID" != "None" ]; then
      if OUT=$(aws ec2 describe-security-groups --group-ids "$SG_ID" 2>&1); then
        PEND="$PEND security-group=$SG_ID"
      elif [[ "$OUT" != *"InvalidGroup.NotFound"* ]] && [[ "$OUT" != *"does not exist"* ]]; then
        UNKNOWN="$UNKNOWN security-group-query-failed"
        echo "$OUT" >&2
      fi
    else
      UNKNOWN="$UNKNOWN security-group-id-missing"
    fi
    if [ -n "$PEND" ]; then
      rec FAIL C02 "Recursos de la Parte A pendientes:$PEND"
    elif [ -n "$UNKNOWN" ]; then
      rec MANUAL C02 "No se pudo verificar:$UNKNOWN"
    else
      rec PASS C02 "Instance terminada o inexistente y security group eliminado"
    fi

    PEND=""; UNKNOWN=""
    if [ -n "${TABLE_NAME:-}" ] && [ "$TABLE_NAME" != "None" ]; then
      if OUT=$(aws dynamodb describe-table --table-name "$TABLE_NAME" 2>&1); then
        PEND="$PEND table=$TABLE_NAME"
      elif [[ "$OUT" != *"ResourceNotFoundException"* ]] && [[ "$OUT" != *"does not exist"* ]]; then
        UNKNOWN="$UNKNOWN table-query-failed"
        echo "$OUT" >&2
      fi
    else
      UNKNOWN="$UNKNOWN table-name-missing"
    fi
    if [ -n "${FUNCTION_NAME:-}" ] && [ "$FUNCTION_NAME" != "None" ]; then
      if OUT=$(aws lambda get-function --function-name "$FUNCTION_NAME" 2>&1); then
        PEND="$PEND function=$FUNCTION_NAME"
      elif [[ "$OUT" != *"ResourceNotFoundException"* ]] && [[ "$OUT" != *"does not exist"* ]]; then
        UNKNOWN="$UNKNOWN function-query-failed"
        echo "$OUT" >&2
      fi
      LG="/aws/lambda/$FUNCTION_NAME"
      if LG_COUNT=$(aws logs describe-log-groups --log-group-name-prefix "$LG" \
        --query "logGroups[?logGroupName=='$LG'] | length(@)" --output text 2>&1); then
        [ "$LG_COUNT" = "1" ] && PEND="$PEND log-group=$LG"
      else
        UNKNOWN="$UNKNOWN log-group-query-failed"
        echo "$LG_COUNT" >&2
      fi
    else
      UNKNOWN="$UNKNOWN function-name-missing"
    fi
    if [ -n "${API_ID:-}" ] && [ "$API_ID" != "None" ]; then
      if OUT=$(aws apigatewayv2 get-api --api-id "$API_ID" 2>&1); then
        PEND="$PEND api=$API_ID"
      elif [[ "$OUT" != *"NotFoundException"* ]] && [[ "$OUT" != *"does not exist"* ]]; then
        UNKNOWN="$UNKNOWN api-query-failed"
        echo "$OUT" >&2
      fi
    else
      UNKNOWN="$UNKNOWN api-id-missing"
    fi
    if [ -n "$PEND" ]; then
      rec FAIL C03 "Recursos de la Parte B pendientes:$PEND"
    elif [ -n "$UNKNOWN" ]; then
      rec MANUAL C03 "No se pudo verificar:$UNKNOWN"
    else
      rec PASS C03 "Table, function, log group y API eliminados"
    fi
  fi

  { echo "Challenge final AWS Fundamentals - Informe de limpieza"
    echo "Fecha: $(date -u +%Y-%m-%dT%H:%M:%SZ) | Region: $REGION"
    echo ""; printf "%s\n" "${LINES[@]}"; echo ""
    echo "PASS=$PASS FAIL=$FAILN"
    echo "Eliminar recursos detiene el consumo futuro, pero no restaura los créditos ya consumidos."
  } > "$REPORT"
  echo ""; echo "PASS=$PASS FAIL=$FAILN  ->  evidence/cleanup-report.txt"
  exit 0
fi

# ----------------------------------------------------------------- Parte A --
REPORT="$EVIDENCE_DIR/validation-report.txt"
echo "Autoevaluación - Region $REGION"
echo "== Parte A: $NETWORK_STACK =="
NS=$(stack_status "$NETWORK_STACK")
if [ "$NS" = "NONE" ]; then
  for id in A01 A02 A03 A04 A05 A06 A07; do rec FAIL $id "El stack $NETWORK_STACK no existe"; done
else
  RES_TYPES=$(aws cloudformation describe-stack-resources --stack-name "$NETWORK_STACK" --query 'StackResources[].ResourceType' --output text | tr '\t' '\n')
  if [[ "$NS" =~ ^(CREATE_COMPLETE|UPDATE_COMPLETE)$ ]] && has_type AWS::EC2::Instance && has_type AWS::EC2::SecurityGroup; then
    rec PASS A01 "Stack en $NS con instance y security group"
  else
    rec FAIL A01 "Stack en $NS o sin instance/security group en el stack"
  fi

  INSTANCE_ID=$(stack_resource "$NETWORK_STACK" WebInstance)
  SG_ID=$(stack_resource "$NETWORK_STACK" WebSecurityGroup)
  read -r IST ITYPE < <(aws ec2 describe-instances --instance-ids "$INSTANCE_ID" \
    --query 'Reservations[0].Instances[0].[State.Name,InstanceType]' --output text 2>/dev/null)
  [ "$IST" = "running" ] && rec PASS A02 "Instance $INSTANCE_ID en running" || rec FAIL A02 "Instance en estado ${IST:-desconocido}"

  PTYPES=$(aws cloudformation get-template-summary --stack-name "$NETWORK_STACK" \
    --query 'Parameters[].[ParameterKey,ParameterType]' --output text 2>/dev/null)
  ptype() { echo "$PTYPES" | awk -v k="$1" '$1==k{print $2}'; }
  MISS=""
  [[ "$(ptype LatestAmiId)" == AWS::SSM::Parameter::Value* ]] || MISS="$MISS LatestAmiId(SSM)"
  [ "$(ptype VpcId)" = "AWS::EC2::VPC::Id" ] || MISS="$MISS VpcId"
  [ "$(ptype SubnetId)" = "AWS::EC2::Subnet::Id" ] || MISS="$MISS SubnetId"
  [ -n "$(ptype InstanceType)" ] || MISS="$MISS InstanceType"
  [ -n "$(ptype AllowedHttpCidr)" ] || MISS="$MISS AllowedHttpCidr"
  [ -z "$MISS" ] && rec PASS A03 "AMI dinámica y parámetros con los tipos exigidos" || rec FAIL A03 "Parámetros ausentes o con tipo incorrecto:$MISS"

  FREE_TYPES=$(aws ec2 describe-instance-types --filters Name=free-tier-eligible,Values=true \
    --query 'InstanceTypes[].InstanceType' --output text | tr '\t' '\n')
  echo "$FREE_TYPES" | grep -qx "${ITYPE:-x}" && rec PASS A04 "$ITYPE es elegible para Free Tier" || rec FAIL A04 "${ITYPE:-desconocido} no aparece como elegible para Free Tier"

  read -r LAST_UPDATE STACK_CS < <(aws cloudformation describe-stacks --stack-name "$NETWORK_STACK" \
    --query 'Stacks[0].[LastUpdatedTime,ChangeSetId]' --output text)
  REVIEWED_CS=$(cat "$STATE_DIR/network-changeset-id" 2>/dev/null)
  if [ "$NS" != "UPDATE_COMPLETE" ]; then
    rec FAIL A05 "El stack no se ha actualizado (estado $NS)"
  elif [ -n "$REVIEWED_CS" ] && [ "$STACK_CS" = "$REVIEWED_CS" ]; then
    rec PASS A05 "El último update ejecutó el change set creado por update-network.sh"
  else
    rec FAIL A05 "El último update no corresponde al change set creado por update-network.sh"
  fi

  DRIFT=$(aws cloudformation detect-stack-resource-drift --stack-name "$NETWORK_STACK" \
    --logical-resource-id WebSecurityGroup --query 'StackResourceDrift.StackResourceDriftStatus' --output text 2>/dev/null)
  case "$DRIFT" in
    IN_SYNC) rec PASS A06 "Security group sin drift: no hay ediciones manuales" ;;
    MODIFIED|DELETED) rec FAIL A06 "Security group con drift ($DRIFT): se ha modificado fuera de CloudFormation" ;;
    *) rec MANUAL A06 "No se pudo detectar drift ($DRIFT). Ejecuta Detect drift en la consola" ;;
  esac

  CIDR=$(aws cloudformation describe-stacks --stack-name "$NETWORK_STACK" \
    --query "Stacks[0].Parameters[?ParameterKey=='AllowedHttpCidr'].ParameterValue | [0]" --output text)
  MATCH=$(aws ec2 describe-security-groups --group-ids "$SG_ID" --output json 2>/dev/null | python3 -c '
import json, sys
cidr, port = sys.argv[1], 80
try:
    perms = json.load(sys.stdin)["SecurityGroups"][0]["IpPermissions"]
except Exception:
    print("ERR"); sys.exit()
ok = False
for p in perms:
    proto = p.get("IpProtocol")
    covers = proto == "-1" or (proto == "tcp" and p.get("FromPort", 0) <= port <= p.get("ToPort", -1))
    if covers and any(r.get("CidrIp") == cidr for r in p.get("IpRanges", [])):
        ok = True
print("OK" if ok else "NO")' "$CIDR")
  if [ "$MATCH" = "OK" ] && [ "$CIDR" = "0.0.0.0/0" ]; then
    rec WARN A07 "La entrada HTTP usa 0.0.0.0/0: solo válido como fallback de aula. Limpia al terminar"
  elif [ "$MATCH" = "OK" ]; then
    rec PASS A07 "La entrada HTTP coincide con AllowedHttpCidr ($CIDR)"
  else
    rec FAIL A07 "El security group no permite el acceso HTTP desde AllowedHttpCidr ($CIDR)"
  fi
fi
rec MANUAL A-M "Navegador antes/después, revisión del change set y diagnóstico: entregables 4-7"

# ----------------------------------------------------------------- Parte B --
echo "== Parte B: $API_STACK =="
AS=$(stack_status "$API_STACK")
if [[ ! "$AS" =~ ^(CREATE_COMPLETE|UPDATE_COMPLETE)$ ]]; then
  rec FAIL B01 "El stack $API_STACK está en $AS"
  for id in B02 B03 B04 B05 B06 B07 B08 B09 B10 B11; do rec FAIL $id "Requiere el stack en CREATE_COMPLETE o UPDATE_COMPLETE"; done
else
  RES_TYPES=$(aws cloudformation describe-stack-resources --stack-name "$API_STACK" --query 'StackResources[].ResourceType' --output text | tr '\t' '\n')
  TABLE=$(stack_resource "$API_STACK" ItemsTable)
  FN=$(stack_resource "$API_STACK" ItemsFunction)
  ROLE=$(stack_resource "$API_STACK" ItemsFunctionRole)
  API_ID=$(stack_resource "$API_STACK" HttpApi)
  ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text 2>/dev/null)
  printf "AWS_REGION=%s\nAWS_ACCOUNT_ID=%s\nINSTANCE_ID=%s\nSG_ID=%s\nTABLE_NAME=%s\nFUNCTION_NAME=%s\nAPI_ID=%s\n" \
    "$REGION" "$ACCOUNT_ID" \
    "${INSTANCE_ID:-None}" "${SG_ID:-None}" "$TABLE" "$FN" "$API_ID" > "$STATE_DIR/resources.env"

  MISS=""
  for t in AWS::DynamoDB::Table AWS::Lambda::Function AWS::IAM::Role AWS::Lambda::Permission \
           AWS::ApiGatewayV2::Api AWS::ApiGatewayV2::Integration AWS::ApiGatewayV2::Route; do
    has_type "$t" || MISS="$MISS $t"
  done
  ROUTES=$(aws apigatewayv2 get-routes --api-id "$API_ID" --query 'Items[].RouteKey' --output text 2>/dev/null | tr '\t' '\n')
  echo "$ROUTES" | grep -qx "PUT /items" || MISS="$MISS route(PUT /items)"
  echo "$ROUTES" | grep -qx "GET /items/{id}" || MISS="$MISS route(GET /items/{id})"
  [ -z "$MISS" ] && rec PASS B01 "Stack en $AS con todos los componentes y las dos routes" || rec FAIL B01 "Faltan en el stack:$MISS"

  KEY=$(aws dynamodb describe-table --table-name "$TABLE" --query "Table.KeySchema[?KeyType=='HASH'].AttributeName | [0]" --output text 2>/dev/null)
  [ "$KEY" = "id" ] && rec PASS B02 "Partition key: id" || rec FAIL B02 "Partition key incorrecta: ${KEY:-ninguna}"

  ENV_TABLE=$(aws lambda get-function-configuration --function-name "$FN" --query 'Environment.Variables.TABLE_NAME' --output text 2>/dev/null)
  [ "$ENV_TABLE" = "$TABLE" ] && rec PASS B03 "TABLE_NAME coincide con la table del stack" || rec FAIL B03 "TABLE_NAME (${ENV_TABLE:-vacía}) no coincide con la table del stack"

  TABLE_ARN=$(aws dynamodb describe-table --table-name "$TABLE" --query 'Table.TableArn' --output text 2>/dev/null)
  POLICY_DOCS="["
  SEP=""
  for p in $(aws iam list-role-policies --role-name "$ROLE" --query 'PolicyNames[]' --output text 2>/dev/null); do
    POLICY_DOCS="$POLICY_DOCS$SEP{\"source\":\"inline:$p\",\"doc\":$(aws iam get-role-policy --role-name "$ROLE" --policy-name "$p" --query 'PolicyDocument' --output json)}"; SEP=","
  done
  for arn in $(aws iam list-attached-role-policies --role-name "$ROLE" --query 'AttachedPolicies[].PolicyArn' --output text 2>/dev/null); do
    if [[ "$arn" == arn:aws:iam::aws:policy/* ]]; then
      POLICY_DOCS="$POLICY_DOCS$SEP{\"source\":\"$arn\",\"doc\":null}"; SEP=","
    else
      VER=$(aws iam get-policy --policy-arn "$arn" --query 'Policy.DefaultVersionId' --output text)
      POLICY_DOCS="$POLICY_DOCS$SEP{\"source\":\"$arn\",\"doc\":$(aws iam get-policy-version --policy-arn "$arn" --version-id "$VER" --query 'PolicyVersion.Document' --output json)}"; SEP=","
    fi
  done
  POLICY_DOCS="$POLICY_DOCS]"
  IAM_RESULT=$(echo "$POLICY_DOCS" | python3 -c '
import json, sys
table_arn = sys.argv[1]
BASIC = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
problems, ddb_actions, logging = [], set(), False
as_list = lambda v: v if isinstance(v, list) else [v]
for entry in json.load(sys.stdin):
    src, doc = entry["source"], entry["doc"]
    if doc is None:
        if src == BASIC:
            logging = True
        else:
            problems.append("policy administrada no permitida: " + src.split("/")[-1])
        continue
    for st in as_list(doc.get("Statement", [])):
        if st.get("Effect") != "Allow":
            continue
        if "NotAction" in st or "NotResource" in st:
            problems.append("NotAction/NotResource en " + src); continue
        actions = [a.lower() for a in as_list(st.get("Action", []))]
        resources = as_list(st.get("Resource", []))
        if any(a in ("logs:putlogevents", "logs:*") for a in actions):
            logging = True
        ddb = [a for a in actions if a.startswith("dynamodb:") or a == "*"]
        if not ddb:
            continue
        if any("*" in a for a in ddb):
            problems.append("wildcard en acciones de DynamoDB")
        ddb_actions.update(ddb)
        if any(r != table_arn for r in resources):
            problems.append("recurso DynamoDB distinto del ARN de la table: " + ",".join(resources))
if ddb_actions - {"dynamodb:getitem", "dynamodb:putitem"}:
    problems.append("acciones no permitidas: " + ",".join(sorted(ddb_actions - {"dynamodb:getitem", "dynamodb:putitem"})))
if {"dynamodb:getitem", "dynamodb:putitem"} - ddb_actions:
    problems.append("faltan acciones: " + ",".join(sorted({"dynamodb:getitem", "dynamodb:putitem"} - ddb_actions)))
if not logging:
    problems.append("sin permisos de logging")
print("OK" if not problems else "; ".join(dict.fromkeys(problems)))' "$TABLE_ARN")
  [ "$IAM_RESULT" = "OK" ] && rec PASS B04 "Execution role: logging + GetItem/PutItem solo sobre la table" || rec FAIL B04 "Execution role: $IAM_RESULT"

  URL=$(stack_output "$API_STACK" ApiInvokeUrl)
  if [[ "$URL" == https://* ]] && [[ "$URL" == *"$API_ID"* ]]; then
    rec PASS B05 "Output ApiInvokeUrl: $URL"
  else
    rec FAIL B05 "Output ApiInvokeUrl ausente o no apunta a la HTTP API del stack (${URL:-vacío})"
  fi

  # Limpiar el posible item-002 no es tarea del script: si existe, es un FAIL informativo.
  START_MS=$(( ($(date +%s) - 60) * 1000 ))
  if [[ "$URL" == https://* ]] && bash "$SCRIPT_DIR/test-api.sh" >/dev/null 2>&1; then
    R="$EVIDENCE_DIR/api-results.tsv"
    col() { awk -F'\t' -v c="$1" -v n="$2" '$1==c{print $n}' "$R"; }
    NAME=$(aws dynamodb get-item --table-name "$TABLE" --key '{"id":{"S":"item-001"}}' --query 'Item.name.S' --output text 2>/dev/null)
    [ "$(col 1 5)" = "200" ] && [ "$NAME" = "AWS Fundamentals" ] && rec PASS B06 "Caso 1: 200 y item-001 persistido" || rec FAIL B06 "Caso 1: HTTP $(col 1 5); name en la table: ${NAME:-ausente}"
    BODY2=$(col 2 8)
    if [ "$(col 2 5)" = "200" ] && echo "$BODY2" | python3 -c 'import json,sys; d=json.load(sys.stdin); sys.exit(0 if d.get("id")=="item-001" and d.get("name")=="AWS Fundamentals" else 1)' 2>/dev/null; then
      rec PASS B07 "Caso 2: 200 con el item correcto"
    else
      rec FAIL B07 "Caso 2: HTTP $(col 2 5); body: $BODY2"
    fi
    [ "$(col 3 5)" = "404" ] && rec PASS B08 "Caso 3: 404" || rec FAIL B08 "Caso 3: HTTP $(col 3 5) (esperado 404)"
    I2=$(aws dynamodb get-item --table-name "$TABLE" --key '{"id":{"S":"item-002"}}' --query 'Item.id.S' --output text 2>/dev/null)
    if [ "$(col 4 5)" = "400" ] && { [ -z "$I2" ] || [ "$I2" = "None" ]; }; then
      rec PASS B09 "Caso 4: 400 e item-002 no persistido"
    elif [ "$(col 4 5)" = "400" ]; then
      rec FAIL B09 "Caso 4: 400, pero item-002 existe en la table. Si viene de un intento anterior, borra el item y repite"
    else
      rec FAIL B09 "Caso 4: HTTP $(col 4 5) (esperado 400)"
    fi

    LG="/aws/lambda/$FN"
    MISSING=""; CASE4_LOGS=""
    for c in 1 2 3 4; do
      LID=$(col $c 7); AID=$(col $c 6)
      if [ "$LID" = "-" ] || [ -z "$LID" ]; then MISSING="$MISSING caso$c(sin ejecución de Lambda)"; continue; fi
      FOUND=""
      for _ in 1 2 3 4 5 6 7 8; do
        MSGS=$(aws logs filter-log-events --log-group-name "$LG" --start-time "$START_MS" \
          --filter-pattern "\"$LID\"" --query 'events[].message' --output text 2>/dev/null)
        if echo "$MSGS" | grep -q "REPORT RequestId: $LID" && echo "$MSGS" | grep -q "$AID"; then FOUND=1; break; fi
        sleep 8
      done
      [ -z "$FOUND" ] && MISSING="$MISSING caso$c"
      [ "$c" = "4" ] && CASE4_LOGS="$MSGS"
    done
    [ -z "$MISSING" ] && rec PASS B10 "CloudWatch Logs relaciona las 4 requests con su ejecución" || rec FAIL B10 "Sin ejecución localizable en logs para:$MISSING"

    if [ -z "$CASE4_LOGS" ]; then
      rec FAIL B11 "No hay logs de la ejecución del caso 4"
    elif echo "$CASE4_LOGS" | grep -Eq '\[ERROR\]|errorType|Task timed out|Runtime\.'; then
      rec FAIL B11 "La ejecución del caso 4 registra un error de runtime"
    else
      rec PASS B11 "Caso 4: 400 controlado, sin error de runtime"
    fi
  else
    for id in B06 B07 B08 B09 B10 B11; do rec FAIL $id "No se pudo ejecutar test-api.sh contra la Invoke URL"; done
  fi
fi

# ------------------------------------------------------------------ informe --
DIAG=""
[ -f "$REPORT" ] && DIAG=$(sed -n '/^=== DIAGNÓSTICO PARTE A ===$/,$p' "$REPORT" | tail -n +2)
[ -z "$DIAG" ] && DIAG="(Escribe aquí tu diagnóstico en una o dos frases y la evidencia que lo respalda. Se conserva al volver a ejecutar validate.sh.)"
{ echo "Challenge final AWS Fundamentals - Informe de autoevaluación"
  echo "Fecha: $(date -u +%Y-%m-%dT%H:%M:%SZ) | Region: $REGION"
  echo ""; printf "%s\n" "${LINES[@]}"; echo ""
  echo "PASS=$PASS FAIL=$FAILN WARN=$WARNN MANUAL=$MANUALN"
  echo ""
  echo "=== DIAGNÓSTICO PARTE A ==="
  echo "$DIAG"
} > "$REPORT"
echo ""
echo "PASS=$PASS FAIL=$FAILN WARN=$WARNN MANUAL=$MANUALN  ->  evidence/validation-report.txt"
exit 0
