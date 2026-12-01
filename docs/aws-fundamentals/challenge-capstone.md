# Challenge final – Construir una solución AWS con IaC

## Objetivos

Al finalizar este challenge, serás capaz de conseguir estos resultados observables y medibles:

- Diagnosticar por qué una aplicación web alojada en una Amazon EC2 instance en estado running no es accesible mediante HTTP.
- Corregir una configuración de red modificando una CloudFormation template y aplicando el cambio mediante un change set revisado.
- Completar una CloudFormation template que despliega una API serverless con Amazon API Gateway, AWS Lambda y Amazon DynamoDB.
- Restringir los permisos de un execution role a las acciones de DynamoDB necesarias y a una única table.
- Validar el comportamiento de la API con respuestas 200, 400 y 404 y relacionar cada request con su ejecución en Amazon CloudWatch Logs.
- Verificar tu propia solución con el script de autoevaluación y corregir los criterios que no se cumplan.
- Eliminar la solución completa eliminando los stacks.

## Información del challenge

!!! info "Información del challenge"
    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 120 minutos (la limpieza se realiza fuera de este tiempo) |
    | Dificultad | Intermediate |
    | Nivel de audiencia | 200 |
    | Formato | Individual, autoevaluable |
    | Requisitos previos | [Lab 02 — Networking y bases de datos en AWS](lab2.md): Amazon EC2, VPC y security groups<br>[Lab 03 — Identidad y permisos con AWS IAM](lab3.md): AWS Lambda, IAM y Amazon CloudWatch Logs<br>Conceptos básicos de AWS CloudFormation, Amazon API Gateway y Amazon DynamoDB |
    | Entorno | AWS Free plan<br>AWS Management Console<br>AWS CloudShell, para ejecutar los scripts proporcionados<br>Region asignada a tu AWS Project |

## Escenario

Una empresa de formación interna ha publicado una pequeña aplicación web en Amazon EC2. La infraestructura se creó con AWS CloudFormation para que cualquier persona del equipo pueda reproducirla. La instance aparece en estado running, pero nadie puede abrir la aplicación desde el navegador. El equipo no puede permitirse cambios manuales que nadie pueda revisar ni repetir: cualquier corrección debe quedar registrada en la infraestructura como código.

Al mismo tiempo, el área de catálogo necesita una API mínima para registrar elementos y consultarlos por identificador. El equipo no quiere administrar servidores de aplicación para un servicio tan pequeño. La API debe rechazar datos incompletos, indicar con claridad cuándo un elemento no existe y dejar trazas suficientes para que soporte pueda investigar cualquier request.

El resultado esperado es doble: una aplicación web accesible solo desde el origen autorizado, corregida de forma trazable, y una API serverless reproducible que pueda desplegarse y eliminarse por completo sin dejar recursos generando consumo.

## Supuestos

Asume que estas condiciones ya se cumplen:

- Tienes acceso a un AWS Project con una Region asignada y permisos para crear y eliminar los recursos del challenge.
- La default VPC de tu AWS Project existe y contiene al menos una subnet pública.
- AWS CloudShell está disponible en tu AWS Project y abierto en la Region asignada.
- Has cargado en AWS CloudShell los starter assets y los scripts descritos en Recursos permitidos.
- La aplicación web de la Parte A y la API de la Parte B son independientes: comparten el uso de AWS CloudFormation, no la arquitectura.

## Requisitos de negocio

Tu solución debe cumplir estos requisitos de negocio:

- La aplicación web debe estar disponible para los usuarios autorizados sin exponerla de forma permanente a todo Internet.
- Toda corrección de infraestructura debe ser revisable antes de aplicarse y reproducible después.
- El área de catálogo debe poder registrar un elemento y recuperarlo por su identificador.
- La API no debe almacenar elementos con datos incompletos.
- La API debe distinguir entre un elemento inexistente y una petición incorrecta.
- El equipo de soporte debe poder investigar qué ocurrió con una request concreta.
- Cada componente debe tener solo los permisos que necesita.
- La solución completa debe poder eliminarse de forma controlada al finalizar, sin dejar recursos generando consumo.

## Requisitos técnicos

Tu solución debe cumplir estos requisitos técnicos:

### Parte A — Reparar el acceso a una aplicación en Amazon EC2

- La Amazon EC2 instance y su security group deben crearse mediante AWS CloudFormation a partir de [network-template.yaml](challenge-files/starter/network-template.yaml).
- La instance debe utilizar una AMI obtenida dinámicamente mediante un AWS Systems Manager public parameter. No se acepta un AMI ID hardcodeado.
- El tipo de instancia debe proporcionarse mediante un parámetro del stack y debe ser uno de los tipos que tu cuenta muestre como elegibles para Free Tier.
- La VPC debe seleccionarse mediante un parámetro de tipo `AWS::EC2::VPC::Id`, utilizando la default VPC del AWS Project.
- La subnet debe seleccionarse mediante un parámetro de tipo `AWS::EC2::Subnet::Id`, utilizando una subnet pública existente.
- El servidor web debe configurarse mediante UserData.
- El rango de origen permitido para HTTP debe proporcionarse mediante un parámetro llamado `AllowedHttpCidr`.
- El valor recomendado para `AllowedHttpCidr` es la IP pública del equipo desde el que usas el navegador, en formato `/32`.
- Antes de cualquier corrección, debes desplegar el stack con la configuración inicial y comprobar en el navegador que la aplicación no es accesible.
- Debes inspeccionar la infraestructura desplegada y diagnosticar la causa de la falta de acceso.
- La corrección debe realizarse modificando la CloudFormation template. No se acepta editar el security group manualmente en AWS Management Console.
- [update-network.sh](challenge-files/scripts/update-network.sh) crea un change set y no lo ejecuta. Debes revisarlo y ejecutarlo desde AWS Management Console.
- Después de la actualización, la URL de la aplicación debe responder correctamente mediante HTTP en el navegador.
- El stack debe proporcionar la URL de la aplicación mediante Outputs.

### Parte B — Construir una API serverless

**Arquitectura objetivo**

```text
Client → Amazon API Gateway → AWS Lambda → Amazon DynamoDB

AWS Lambda → IAM execution role → permisos sobre Amazon DynamoDB
AWS Lambda → Amazon CloudWatch Logs
```

**Amazon DynamoDB**

- Una table creada mediante CloudFormation.
- Partition key: `id`.

**AWS Lambda**

- Una function creada mediante CloudFormation.
- El código de la function y su runtime se proporcionan completos en [serverless-api-template.yaml](challenge-files/starter/serverless-api-template.yaml). No es necesario modificarlos.
- El código gestiona `PUT /items` y `GET /items/{id}` y escribe en los logs el identificador de cada request.
- El nombre de la table debe llegar a la function mediante configuración del stack. No se acepta escribir manualmente un nombre distinto después del deployment.

**IAM**

- El execution role debe crearse mediante CloudFormation.
- El execution role debe permitir que la function escriba logs.
- Para Amazon DynamoDB, el execution role solo debe permitir `dynamodb:GetItem` y `dynamodb:PutItem`.
- Los permisos de Amazon DynamoDB deben estar restringidos a la table del challenge. No se acepta `Resource: "*"` para las acciones de Amazon DynamoDB.

**Amazon API Gateway**

- Una HTTP API creada mediante CloudFormation.
- Deben existir las routes `PUT /items` y `GET /items/{id}`.
- Ambas routes deben integrarse con AWS Lambda.
- Amazon API Gateway debe tener permiso para invocar la function, y ese permiso debe definirse en el stack.
- La Invoke URL debe poder obtenerse sin buscar manualmente el identificador de la API.

**AWS CloudFormation**

- Todos los componentes de la Parte B deben pertenecer al stack.
- La template debe incluir Outputs útiles; como mínimo, la Invoke URL.
- La solución debe poder eliminarse eliminando el stack.

**Comportamientos obligatorios**

| Caso | Request | Resultado esperado |
|---|---|---|
| 1 | `PUT /items` con el body 1 | HTTP 200. El item aparece en Amazon DynamoDB. |
| 2 | `GET /items/item-001` | HTTP 200. La respuesta incluye el body 1. |
| 3 | `GET /items/item-999` | HTTP 404. |
| 4 | `PUT /items` con el body 2 | HTTP 400. `item-002` no se persiste en Amazon DynamoDB. |

Body 1:

```json
{
  "id": "item-001",
  "name": "AWS Fundamentals"
}
```

Body 2:

```json
{
  "id": "item-002"
}
```

**Amazon CloudWatch Logs**

- Deben existir execution logs de AWS Lambda para las requests de los casos 1 a 4.
- Cada request debe poder relacionarse con su ejecución en los logs.
- Una respuesta HTTP 400 controlada por la function no debe interpretarse como un fallo del runtime de AWS Lambda.

## Restricciones

Se aplican estas restricciones:

**Scaffolding e Infrastructure as Code**

- No es necesario escribir una CloudFormation template desde cero ni el código de la Lambda function.
- Sí es obligatorio interpretar y modificar las templates proporcionadas.
- No está permitido sustituir IaC por creación manual de recursos ni sustituir los stacks por recursos creados manualmente.
- Puedes utilizar AWS Management Console para inspección y diagnóstico.
- Las correcciones que formen parte de la solución deben persistirse en CloudFormation.
- Puedes utilizar los scripts proporcionados sin modificaciones. No es necesario memorizar comandos AWS CLI.

**Autoevaluación**

- [validate.sh](challenge-files/scripts/validate.sh) comprueba los criterios automatizables y muestra `PASS`, `FAIL` o `MANUAL` para cada uno.
- Los criterios `MANUAL` dependen de tu navegador o de tu diagnóstico. Los compruebas tú con la pregunta de autocomprobación de cada criterio.
- Puedes ejecutar `validate.sh` tantas veces como quieras. Un `FAIL` indica qué criterio no se cumple, pero no cómo corregirlo.
- No modifiques `validate.sh` ni ajustes recursos fuera de CloudFormation para conseguir un `PASS`.

**Servicios y entorno**

- Servicios permitidos en la Parte B: Amazon API Gateway HTTP API, AWS Lambda, Amazon DynamoDB, AWS Identity and Access Management, Amazon CloudWatch Logs y AWS CloudFormation.
- No utilices Amazon Cognito, Amazon SQS, Amazon SNS, Amazon EventBridge, AWS Step Functions, integración de Lambda con VPC, AWS WAF, custom domains, AWS X-Ray, AWS SAM ni AWS CDK.
- Utiliza la Region asignada a tu AWS Project. No la sustituyas por otra Region.
- La API no requiere autenticación en este challenge. Por ese motivo, elimínala al terminar.

**Acceso HTTP en la Parte A**

- Utiliza en `AllowedHttpCidr` la IP pública del equipo desde el que usas el navegador, en formato `/32`. No uses la IP de AWS CloudShell.
- Como fallback de aula, puedes usar `0.0.0.0/0` exclusivamente durante la validación del challenge y debes ejecutar la limpieza inmediatamente después. No es una configuración aceptable de forma permanente. `validate.sh` lo marca como aviso.

**Checkpoints**

| Minuto | Estado esperado |
|---|---|
| 30 | Parte A completada o diagnóstico identificado.<br>network stack creado. |
| 60 | Amazon DynamoDB y AWS Lambda definidos en el serverless stack.<br>IAM revisado. |
| 85 | Amazon API Gateway, integration y routes definidas.<br>Stack desplegable. |
| 105 | PUT y GET funcionando. |
| 115 | Respuestas 400 y 404, logs e IAM validados.<br>`validate.sh` ejecutado. |
| 120 | Desarrollo y autoevaluación finalizados. Evidencias guardadas. |

La limpieza se realiza después del minuto 120, cuando se indique.

## Entregables

Entrega o demuestra lo siguiente:

1. [network-template.yaml](challenge-files/starter/network-template.yaml) corregida.
2. [serverless-api-template.yaml](challenge-files/starter/serverless-api-template.yaml) completada.
3. `evidence/validation-report.txt`, generado por la última ejecución de [validate.sh](challenge-files/scripts/validate.sh), sin ningún `FAIL`.
4. Captura del navegador antes de la corrección, con la URL de la Parte A sin respuesta.
5. Captura del change set revisado antes del update.
6. Captura del navegador después de la corrección, con la aplicación de la Parte A respondiendo.
7. Diagnóstico de la Parte A en una o dos frases, añadido al final de `evidence/validation-report.txt`.
8. `evidence/cleanup-report.txt`, generado por [validate.sh](challenge-files/scripts/validate.sh) cleanup, sin ningún `FAIL`. Se genera fuera de los 120 minutos.

## Criterios de éxito

Tu solución se considera correcta cuando se cumplen todas estas condiciones. Cada criterio indica cómo se verifica: con un ID de `validate.sh` o mediante autocomprobación manual.

### Criterio 1

El network stack está en `CREATE_COMPLETE` o `UPDATE_COMPLETE` y contiene la Amazon EC2 instance y el security group.
Verificación: `validate.sh` → A01.

### Criterio 2

La Amazon EC2 instance está en estado running.
Verificación: `validate.sh` → A02.

### Criterio 3

La AMI procede de un AWS Systems Manager public parameter, y la VPC, la subnet, el tipo de instancia y `AllowedHttpCidr` se proporcionan con los tipos de parámetro exigidos.
Verificación: `validate.sh` → A03.

### Criterio 4

El tipo de instancia utilizado aparece como elegible para Free Tier en tu cuenta.
Verificación: `validate.sh` → A04.

### Criterio 5

Antes de la corrección, la URL del Output no devuelve la aplicación en tu navegador.
Verificación: MANUAL. Entregable 4.

### Criterio 6

Tu diagnóstico explica por qué la instance estaba running y aun así la aplicación no respondía, y cita la evidencia observada.
Verificación: MANUAL. Autocomprobación: ¿tu diagnóstico descarta con evidencia el estado de la instance y el routing antes de señalar la causa?

### Criterio 7

El change set muestra solo la modificación prevista en el security group.
Verificación: MANUAL (entregable 5) y `validate.sh` → A05, que comprueba que existe un change set ejecutado en el network stack.

### Criterio 8

El security group del stack no tiene modificaciones manuales: la drift detection lo muestra sin drift.
Verificación: `validate.sh` → A06.

### Criterio 9

La configuración de entrada del security group coincide con `AllowedHttpCidr`, y `AllowedHttpCidr` no es `0.0.0.0/0`, salvo como fallback de aula.
Verificación: `validate.sh` → A07 (`WARN` si se usa `0.0.0.0/0`).

### Criterio 10

Después del update, la URL del Output devuelve la aplicación en tu navegador.
Verificación: MANUAL. Entregable 6.

### Criterio 11

El serverless stack está en `CREATE_COMPLETE` o `UPDATE_COMPLETE` y contiene la table, la function, el execution role, el permiso de invocación, la HTTP API, la integration y las dos routes.
Verificación: `validate.sh` → B01.

### Criterio 12

La table tiene `id` como partition key.
Verificación: `validate.sh` → B02.

### Criterio 13

La function recibe el nombre de la table del stack mediante configuración, y ese nombre coincide con la table del stack.
Verificación: `validate.sh` → B03.

### Criterio 14

La policy del execution role permite solo `dynamodb:GetItem` y `dynamodb:PutItem` sobre el ARN de la table del challenge, sin wildcard en el recurso.
Verificación: `validate.sh` → B04.

### Criterio 15

La Invoke URL se obtiene de los Outputs del stack.
Verificación: `validate.sh` → B05.

### Criterio 16

El caso 1 devuelve HTTP 200 y `item-001` aparece en la table con `name` igual a `AWS Fundamentals`.
Verificación: `validate.sh` → B06.

### Criterio 17

El caso 2 devuelve HTTP 200 con `id` igual a `item-001` y `name` igual a `AWS Fundamentals`.
Verificación: `validate.sh` → B07.

### Criterio 18

El caso 3 devuelve HTTP 404.
Verificación: `validate.sh` → B08.

### Criterio 19

El caso 4 devuelve HTTP 400 y la table no contiene `item-002`.
Verificación: `validate.sh` → B09.

### Criterio 20

Amazon CloudWatch Logs contiene una ejecución de AWS Lambda asociada al identificador de cada una de las cuatro requests.
Verificación: `validate.sh` → B10.

### Criterio 21

La ejecución del caso 4 termina sin error de runtime de AWS Lambda.
Verificación: `validate.sh` → B11. Autocomprobación: ¿sabes explicar por qué un 400 no implica un error de la function?

### Criterio 22

Después de la limpieza, no existe ninguno de los dos stacks ni ninguno de sus recursos, incluido el log group de la function.
Verificación: `validate.sh cleanup` → C01–C03.

## Pistas

### Parte A

!!! tip "Hint 1"
    Separa el problema en capas y compruébalas por separado: estado de la instance, servicio web, routing hacia la subnet y security group. Descarta cada capa con evidencia antes de pasar a la siguiente.

!!! tip "Hint 2"
    Una instance puede estar running y el servidor web puede estar funcionando aunque el tráfico entrante no esté permitido.

!!! tip "Hint 3"
    Último recurso: revisa si el security group permite tráfico HTTP hacia el puerto que utiliza el servidor web.

### Parte B

!!! tip "Hint 1"
    Amazon API Gateway decide qué route coincide con cada request y qué integration invoca. Si una request no llega a la function, revisa primero esa correspondencia.

!!! tip "Hint 2"
    El execution role no autoriza al client ni a Amazon API Gateway. Define lo que la function puede hacer mientras se ejecuta.

!!! tip "Hint 3"
    AWS Lambda accede a Amazon DynamoDB con los permisos de su execution role. Si la function se ejecuta pero falla al leer o escribir, revisa ese role.

!!! tip "Hint 4"
    El ARN de la DynamoDB table puede obtenerse desde el propio recurso de CloudFormation. No necesitas escribirlo a mano.

!!! tip "Hint 5"
    Outputs puede exponer valores útiles cuando el stack alcanza `CREATE_COMPLETE`.

!!! tip "Hint 6"
    Si la route y la integration son correctas pero Amazon CloudWatch Logs no muestra ninguna ejecución, el problema está antes de la function: algo tiene que permitir que Amazon API Gateway la invoque.

## Recursos permitidos

Puedes utilizar:

- Los starter assets y scripts del challenge.
- AWS Documentation.
- Los materiales del curso.
- AWS Management Console para inspección y diagnóstico.

### Preparar AWS CloudShell

1. Descarga el [Kit del alumno.zip](challenge-files/Kit%20del%20alumno.zip) en tu equipo.
2. Abre AWS CloudShell en la misma cuenta y Región asignada a tu AWS Project.
3. En AWS CloudShell, selecciona **Actions** → **Upload file** y carga el ZIP.
4. Prepara los archivos en el directorio de trabajo:

   ```bash
   mkdir -p ~/challenge
   unzip -o "$HOME/Kit del alumno.zip" -d "$HOME/challenge"
   cd "$HOME/challenge"
   chmod +x scripts/*.sh
   ```

5. Obtén la IP pública del equipo donde usas el navegador abriendo `https://checkip.amazonaws.com` en ese navegador, no en CloudShell. Añade `/32` al valor mostrado; ese será el valor de `AllowedHttpCidr`.

El ZIP contiene únicamente `starter/` y `scripts/`. También puedes descargar los archivos individualmente desde los enlaces siguientes, manteniendo esa misma estructura de directorios.

Los archivos del challenge están disponibles aquí para consultarlos o descargarlos:

**Templates de inicio**

- [network-template.yaml](challenge-files/starter/network-template.yaml)
- [serverless-api-template.yaml](challenge-files/starter/serverless-api-template.yaml)

**Scripts**

- [deploy-network.sh](challenge-files/scripts/deploy-network.sh)
- [update-network.sh](challenge-files/scripts/update-network.sh)
- [deploy-api.sh](challenge-files/scripts/deploy-api.sh)
- [test-api.sh](challenge-files/scripts/test-api.sh)
- [validate.sh](challenge-files/scripts/validate.sh)
- [cleanup.sh](challenge-files/scripts/cleanup.sh)

### Ejecutar los scripts

Los scripts están terminados y listos para ejecutarse en AWS CloudShell. Edita las templates desde `~/challenge` (por ejemplo, con `nano`) y ejecuta:

| Fase | Comando | Acción |
|---|---|---|
| Desplegar la Parte A | `./scripts/deploy-network.sh 203.0.113.10/32` | Sustituye la IP de ejemplo por el CIDR obtenido en el paso 5; crea el network stack con la configuración inicial. |
| Preparar la corrección | `./scripts/update-network.sh` | Crea un change set; revísalo y ejecútalo desde CloudFormation. |
| Desplegar la Parte B | `./scripts/deploy-api.sh` | Crea o actualiza el serverless stack. |
| Probar la API | `./scripts/test-api.sh` | Ejecuta los cuatro casos y guarda `evidence/api-results.tsv`. |
| Validar la solución | `./scripts/validate.sh` | Comprueba los criterios automatizables y genera `evidence/validation-report.txt`. |
| Limpiar al finalizar | `./scripts/cleanup.sh`, después `./scripts/validate.sh cleanup` | Elimina los stacks y genera `evidence/cleanup-report.txt`. |

`update-network.sh` no ejecuta el change set: confirma en la consola que solo contiene la modificación prevista antes de ejecutarlo. No modifiques los scripts ni crees recursos manualmente.

Para descargar las evidencias antes de cerrar CloudShell:

```bash
cd ~/challenge
zip -r evidence.zip evidence
echo "$HOME/challenge/evidence.zip"
```

En AWS CloudShell, selecciona **Actions** → **Download file** e introduce la ruta absoluta que muestra el último comando.

Las templates no están resueltas. Interpretarlas y completarlas forma parte del challenge.

## Limpieza

!!! warning "Realiza estos pasos únicamente cuando se indique"
    Ejecuta la limpieza solo después de haber guardado tus evidencias. La limpieza se realiza fuera de los 120 minutos del challenge.

    Ejecuta ambos scripts desde la misma cuenta y Región utilizadas para crear los stacks. Si el validador no puede comprobar la cuenta, la Región o los recursos, el informe lo indicará como comprobación manual en vez de confirmar la limpieza.

### Paso 1

Ejecuta el script [cleanup.sh](challenge-files/scripts/cleanup.sh).

### Paso 2

Ejecuta [validate.sh](challenge-files/scripts/validate.sh) con el argumento `cleanup`.

### Verificación

`evidence/cleanup-report.txt` no contiene ningún `FAIL` y confirma que:

- El serverless-api stack y el network stack ya no existen.
- La Amazon EC2 instance está terminada y el security group del challenge ya no existe.
- La DynamoDB table, la Lambda function, su log group y la HTTP API ya no existen.

Si algún recurso del challenge sigue existiendo, elimínalo y vuelve a ejecutar [validate.sh](challenge-files/scripts/validate.sh) con el argumento `cleanup`.

!!! warning "Consumo y créditos"
    La eliminación de recursos detiene el consumo futuro, pero no restaura los créditos ya consumidos.

## Recursos adicionales

- [AWS CloudFormation — Creating your first stack](https://docs.aws.amazon.com/en_us/AWSCloudFormation/latest/UserGuide/gettingstarted.walkthrough.html)
- [AWS CloudFormation — Manage security groups with CloudFormation](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/quickref-ec2-sg.html)
- [Amazon API Gateway — Tutorial: Create a CRUD HTTP API with Lambda and DynamoDB](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-dynamo-db.html)
- [AWS Lambda — Tutorial: Using Lambda with API Gateway](https://docs.aws.amazon.com/lambda/latest/dg/services-apigateway-tutorial.html)
- [AWS CloudFormation — Update stacks using change sets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-changesets.html)
