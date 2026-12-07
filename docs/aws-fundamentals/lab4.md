<<<<<<< HEAD
# Lab 04 – Construir una solución AWS con Infrastructure as Code
=======
# Lab 04 – Introducción a Infrastructure as Code con AWS CloudFormation
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

## Objetivos

Al finalizar este laboratorio podrás:

<<<<<<< HEAD
- Desplegar y actualizar infraestructura mediante AWS CloudFormation.
- Diagnosticar una aplicación de Amazon EC2 inaccesible y corregir su security group como código.
- Revisar un change set antes de aplicar una actualización de infraestructura.
- Completar una solución serverless formada por Amazon API Gateway, AWS Lambda y Amazon DynamoDB.
- Configurar un execution role con permisos mínimos sobre DynamoDB.
- Validar respuestas HTTP, persistencia y logs mediante scripts proporcionados.
- Eliminar los stacks y comprobar que los recursos del laboratorio desaparecen.
=======
- Interpretar la estructura básica de una template de AWS CloudFormation.
- Crear un stack que aprovisione un bucket de Amazon S3.
- Identificar la relación entre template, stack, resource y Output.
- Preparar y revisar un change set antes de actualizar un recurso.
- Verificar que una actualización declarada en YAML se aplica al recurso real.
- Eliminar el stack y comprobar que CloudFormation elimina el recurso administrado.
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
<<<<<<< HEAD
    | Tiempo estimado | 120 minutos de construcción + limpieza |
    | Dificultad | Intermediate |
    | Nivel de audiencia | 200 |
    | Prerrequisitos | Labs anteriores completados; AWS Project activo; acceso a AWS Management Console y AWS CloudShell |
    | Entorno | AWS CloudFormation · Amazon EC2 · Security Groups · Amazon API Gateway · AWS Lambda · Amazon DynamoDB · Amazon CloudWatch Logs |

## Escenario

Un equipo ha comenzado a automatizar una pequeña solución AWS mediante Infrastructure as Code, pero necesita completar dos trabajos antes de poder utilizarla.

Primero, una aplicación web desplegada sobre Amazon EC2 alcanza el estado `running`, pero no responde mediante HTTP. Debes reproducir el problema, revisar la infraestructura, corregir la configuración de red en la template y actualizar el stack de forma controlada.

Después desplegarás un backend serverless que expone una API HTTP para almacenar y consultar elementos. La solución utiliza Amazon API Gateway, AWS Lambda y Amazon DynamoDB, con permisos IAM limitados y logs de ejecución.

Los recursos learner-facing ya incluyen starter templates y scripts operativos. No tendrás que memorizar comandos AWS CLI ni escribir una template completa desde cero.
=======
    | Tiempo estimado | 30 minutos |
    | Dificultad | Beginner |
    | Nivel de audiencia | 200 |
    | Prerrequisitos | AWS Project activo; acceso a AWS Management Console y AWS CloudShell; Lab 01 de Amazon S3 completado |
    | Entorno | AWS CloudFormation · AWS CloudShell · Amazon S3 · Región asignada al AWS Project |

## Escenario

El equipo ya sabe crear y modificar recursos desde AWS Management Console. Ahora necesita que la infraestructura pueda describirse de forma reproducible y revisable antes de aplicar cambios.

En este laboratorio utilizarás una template YAML para crear un bucket de Amazon S3 mediante AWS CloudFormation. Después modificarás la template, revisarás el cambio propuesto mediante un change set y actualizarás el mismo stack. Finalmente eliminarás el stack completo.

El objetivo no es memorizar sintaxis YAML. El objetivo es practicar el ciclo:

```text
Template → Stack → Resources → Change set → Update → Delete
```
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta individual AWS Free plan |
<<<<<<< HEAD
    | Herramientas | Navegador web · AWS Management Console · AWS CloudShell · AWS CLI proporcionado por CloudShell |
    | Región | Región asignada al AWS Project; no cambies manualmente a otra Región |
    | Recursos iniciales | Starter kit del laboratorio con `starter/`, `scripts/` y `evidence/` |

### Preparar el starter kit

1. Descarga y extrae el starter kit del laboratorio.
2. Abre **AWS CloudShell** desde AWS Management Console.
3. Sube a CloudShell el contenido del starter kit manteniendo esta estructura:

```text
aws-fundamentals-final-lab/
├── starter/
│   ├── network-template.yaml
│   └── serverless-api-template.yaml
├── scripts/
│   ├── deploy-network.sh
│   ├── update-network.sh
│   ├── deploy-api.sh
│   ├── test-api.sh
│   ├── validate.sh
│   └── cleanup.sh
└── evidence/
```

4. En CloudShell, entra en la carpeta del laboratorio.
5. Ejecuta:

```bash
chmod +x scripts/*.sh
```

6. Comprueba que los archivos están disponibles:

```bash
find starter scripts -maxdepth 2 -type f -print
```

### Resultado esperado

✅ CloudShell contiene las dos starter templates y los seis scripts.

✅ Los scripts tienen permisos de ejecución.

✅ Existe la carpeta `evidence/` para guardar resultados de validación.

---

## Tarea 1 – Desplegar la infraestructura de red y reproducir el fallo

### Paso 1 – Determinar el CIDR permitido

La template utiliza el parámetro `AllowedHttpCidr` para limitar el origen desde el que se permitirá HTTP.

Obtén tu IP pública con un mecanismo aprobado por el instructor y exprésala como `/32`.

Ejemplo de formato:

```text
203.0.113.10/32
```

!!! warning "Fallback temporal"
    Utiliza `0.0.0.0/0` solo si el instructor lo indica como fallback de aula. No es la configuración recomendada para dejar desplegada.

### Paso 2 – Revisar la starter template

Abre:

```text
starter/network-template.yaml
```

Localiza y reconoce, sin modificar todavía:

- parámetros de VPC, subnet, instance type y `AllowedHttpCidr`;
- security group;
- Amazon EC2 instance;
- `UserData` que configura el servidor web;
- Output que devuelve la URL.

Confirma que el security group **no contiene todavía la regla inbound necesaria para HTTP**.

### Paso 3 – Desplegar el stack

Ejecuta el script proporcionado siguiendo su ayuda si requiere parámetros:

```bash
./scripts/deploy-network.sh
```

Si el script solicita `AllowedHttpCidr`, utiliza el valor preparado en el Paso 1.

Espera a que CloudFormation complete la creación del stack.

### Paso 4 – Revisar el stack

En AWS Management Console:

1. Busca **CloudFormation**.
2. Abre **Stacks**.
3. Selecciona el stack de networking creado por el script.
4. Comprueba su estado.
5. Abre **Resources** e identifica la EC2 instance y el security group.
6. Abre **Outputs** y copia la URL del servidor.

### Paso 5 – Comprobar el fallo esperado

1. Espera brevemente a que el `UserData` termine de configurar el servidor web.
2. Abre la URL del Output en una nueva pestaña.
3. Si no obtiene respuesta, no modifiques recursos todavía.
4. En Amazon EC2, verifica que la instance está `running`.
5. Revisa el security group asociado y sus inbound rules.

!!! note "Estado y conectividad son problemas distintos"
    Una instance puede estar `running` y, aun así, la aplicación no ser accesible. El estado de EC2 no demuestra que el tráfico HTTP esté permitido.

### Resultado esperado

✅ El stack alcanza `CREATE_COMPLETE`.

✅ La Amazon EC2 instance alcanza `running`.

✅ El servidor dispone de una URL mediante CloudFormation Outputs.

✅ La aplicación no responde inicialmente por HTTP.

✅ La inspección muestra que el security group no permite todavía el tráfico HTTP necesario.

---

## Tarea 2 – Corregir el security group mediante CloudFormation

### Paso 1 – Editar la template

Abre:

```text
starter/network-template.yaml
```

En el security group, añade una inbound rule que permita HTTP con estos valores:

```yaml
IpProtocol: tcp
FromPort: 80
ToPort: 80
CidrIp: !Ref AllowedHttpCidr
=======
    | Herramientas | Navegador web · AWS Management Console · AWS CloudShell |
    | Región | Región asignada al AWS Project; no cambies manualmente a otra Región |
    | Recursos iniciales | Ninguno |

---

## Tarea 1 – Crear y revisar una template de CloudFormation

### Paso 1 – Abrir AWS CloudShell

1. En AWS Management Console, utiliza el cuadro de búsqueda global para localizar **CloudShell**.
2. También puedes usar el icono de terminal disponible en la barra superior o inferior de la consola, según el despliegue de la interfaz.
3. Abre una sesión en Bash y espera hasta que aparezca el prompt.
4. Comprueba la Región activa:

```bash
aws configure get region
```

Si el comando no muestra un valor, utiliza:

```bash
aws ec2 describe-availability-zones \
  --query 'AvailabilityZones[0].RegionName' \
  --output text
```

  !!! warning "Sesión, permisos y Región"
      Ejecuta los comandos en la misma Región que aparece en el selector superior de AWS Management Console. Si CloudShell no está disponible o no tiene permisos para crear recursos, abre una incidencia con el administrador del AWS Project antes de continuar.

### Paso 2 – Crear la template

En CloudShell, crea el archivo:

```bash
nano iac-basics.yaml
```

Pega este contenido:

```yaml
AWSTemplateFormatVersion: '2010-09-09'
Description: AWS Fundamentals - IaC basics

Resources:
  TrainingBucket:
    Type: AWS::S3::Bucket
    Properties:
      Tags:
        - Key: Environment
          Value: Training

Outputs:
  BucketName:
    Description: Bucket creado por CloudFormation
    Value: !Ref TrainingBucket
```

Guarda el archivo y sal del editor.

!!! note "Nombre generado automáticamente"
    La template no define `BucketName`. AWS CloudFormation asignará un nombre válido al crear el recurso. De esta forma no necesitas inventar un nombre globalmente único para el ejercicio.

### Paso 3 – Interpretar la template

Antes de desplegarla, identifica:

- `Resources`: qué recursos debe administrar el stack;
- `TrainingBucket`: logical ID utilizado dentro de la template;
- `AWS::S3::Bucket`: tipo de recurso que se creará;
- `Tags`: configuración declarada para el bucket;
- `Outputs`: valores que CloudFormation mostrará después del despliegue;
- `!Ref TrainingBucket`: referencia al recurso creado.

### Paso 4 – Validar la template

Ejecuta:

```bash
aws cloudformation validate-template \
  --template-body file://iac-basics.yaml
```

Si aparece un error, vuelve al archivo y corrige la sintaxis antes de continuar.

### Resultado esperado

✅ Existe `iac-basics.yaml` en CloudShell.

✅ La template declara un bucket de Amazon S3 y un Output con su nombre.

✅ Puedes diferenciar logical ID, resource type y propiedades.

✅ `validate-template` acepta la template.

---

## Tarea 2 – Crear el stack y relacionar CloudFormation con el recurso real

### Paso 1 – Crear el stack

Ejecuta:

```bash
aws cloudformation create-stack \
  --stack-name aws-fundamentals-iac-basics \
  --template-body file://iac-basics.yaml
```

### Paso 2 – Esperar a que termine

Ejecuta:

```bash
aws cloudformation wait stack-create-complete \
  --stack-name aws-fundamentals-iac-basics
```

### Paso 3 – Obtener el Output

Ejecuta:

```bash
aws cloudformation describe-stacks \
  --stack-name aws-fundamentals-iac-basics \
  --query 'Stacks[0].Outputs' \
  --output table
```

Copia el valor de `BucketName`.

### Paso 4 – Revisar el stack en la consola

1. En AWS Management Console, utiliza la búsqueda global para abrir **CloudFormation**.
2. En el panel de navegación, abre **Stacks**.
3. Selecciona `aws-fundamentals-iac-basics`.
4. En **Stack overview**, confirma el estado `CREATE_COMPLETE`.
5. Abre la pestaña **Resources**.
6. Localiza `TrainingBucket`.
7. Observa la diferencia entre:
   - **Logical ID**: `TrainingBucket`;
   - **Physical ID**: nombre real generado para el bucket.
8. Abre la pestaña **Outputs** y confirma que `BucketName` coincide con el Physical ID.

### Paso 5 – Comprobar el recurso en Amazon S3

1. Utiliza la búsqueda global de AWS Management Console para abrir **S3**.
2. En el panel de navegación, abre **General purpose buckets**.
3. Localiza el bucket cuyo nombre acabas de obtener.
4. Selecciona el nombre del bucket.
5. Abre **Properties**.
6. Comprueba que **Bucket Versioning** todavía aparece como **Not enabled**.

### Resultado esperado

✅ El stack `aws-fundamentals-iac-basics` alcanza `CREATE_COMPLETE`.

✅ CloudFormation administra un recurso con logical ID `TrainingBucket`.

✅ El bucket existe realmente en Amazon S3 con un Physical ID generado por AWS.

✅ `BucketName` permite obtener ese nombre sin buscarlo manualmente.

✅ S3 Versioning todavía no está habilitado.

---

## Tarea 3 – Actualizar la infraestructura mediante un change set

### Paso 1 – Modificar la template

Vuelve a CloudShell y abre:

```bash
nano iac-basics.yaml
```

Dentro de `Properties` del recurso `TrainingBucket`, añade:

```yaml
      VersioningConfiguration:
        Status: Enabled
```

El recurso debe quedar con esta estructura:

```yaml
  TrainingBucket:
    Type: AWS::S3::Bucket
    Properties:
      VersioningConfiguration:
        Status: Enabled
      Tags:
        - Key: Environment
          Value: Training
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec
```

Guarda el archivo.

<<<<<<< HEAD
!!! note "La corrección pertenece a IaC"
    No añadas la regla manualmente desde la consola de EC2. La template debe seguir siendo la fuente de la configuración.

### Paso 2 – Validar la sintaxis de la template
=======
### Paso 2 – Validar la nueva versión
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

Ejecuta:

```bash
aws cloudformation validate-template \
<<<<<<< HEAD
  --template-body file://starter/network-template.yaml
```

Corrige cualquier error de sintaxis antes de continuar.

### Paso 3 – Crear el change set
=======
  --template-body file://iac-basics.yaml
```

### Paso 3 – Crear un change set
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

Ejecuta:

```bash
<<<<<<< HEAD
./scripts/update-network.sh
```

El script prepara un change set. **No apliques la actualización hasta revisarlo.**

### Paso 4 – Revisar el change set

1. Vuelve al stack en AWS CloudFormation.
2. Abre **Change sets**.
3. Selecciona el change set creado.
4. Revisa los cambios propuestos.
5. Comprueba que la modificación afecta al security group y que no propone reemplazar innecesariamente la EC2 instance.

### Paso 5 – Ejecutar la actualización

Desde el change set revisado, selecciona **Execute**.

Espera a que el stack alcance el estado de actualización completada.

### Paso 6 – Validar la aplicación

Vuelve a abrir el Output de la URL en el navegador.

Si el navegador conserva un error anterior, recarga la página.

### Resultado esperado

✅ La template contiene una inbound rule TCP/80 restringida mediante `AllowedHttpCidr`.

✅ `validate-template` no devuelve errores de sintaxis.

✅ Revisas el change set antes de ejecutarlo.

✅ CloudFormation aplica la corrección mediante una actualización del stack.

✅ La aplicación web responde mediante HTTP después de la actualización.

---

## Tarea 3 – Completar la persistencia y los permisos del backend serverless

### Paso 1 – Abrir la starter template

Abre:

```text
starter/serverless-api-template.yaml
```

Busca los marcadores `TODO`.

Antes de editar, identifica los recursos ya preparados para:

- Amazon DynamoDB;
- AWS Lambda;
- IAM;
- Amazon API Gateway;
- logs;
- Outputs.

### Paso 2 – Completar la table de DynamoDB

Configura la table para que utilice:

```text
Partition key: id
Type: String
```

En CloudFormation, completa `AttributeDefinitions` y `KeySchema` utilizando el mismo atributo `id`.

### Paso 3 – Completar los permisos de DynamoDB

En la policy del execution role, permite únicamente:

```text
dynamodb:GetItem
dynamodb:PutItem
```

Restringe `Resource` al ARN de la table del laboratorio utilizando una referencia CloudFormation al propio recurso.

No utilices:

```text
Resource: "*"
```

para estas acciones.

### Paso 4 – Asociar el execution role a Lambda

Completa la propiedad `Role` de la función para que Lambda utilice el role creado en la misma template.

### Paso 5 – Proporcionar el nombre de la table a la función

Completa la variable de entorno:

```text
TABLE_NAME
```

con una referencia al nombre de la table creada por CloudFormation.

### Paso 6 – Validar lo completado hasta ahora

Comprueba que:

- `id` es la partition key;
- el execution role puede escribir logs;
- DynamoDB solo permite `GetItem` y `PutItem` sobre la table del laboratorio;
- Lambda utiliza ese role;
- Lambda recibe `TABLE_NAME` desde CloudFormation.

### Resultado esperado

✅ DynamoDB está definida con `id` como partition key de tipo String.

✅ El execution role pertenece al stack y conserva permisos de logging.

✅ Los permisos de DynamoDB están limitados a `GetItem` y `PutItem` sobre la table concreta.

✅ La función utiliza el execution role creado por la template.

✅ La función recibe el nombre de la table mediante `TABLE_NAME`.

---

## Tarea 4 – Completar Amazon API Gateway e integrar AWS Lambda

### Paso 1 – Revisar la HTTP API preparada

En la misma template, localiza el recurso que crea la HTTP API de Amazon API Gateway.

No necesitas crear otra API.

### Paso 2 – Completar la integración Lambda

Completa el recurso de integración para que API Gateway invoque la función Lambda definida en la template.

Conserva el tipo y formato de payload preparados por el starter.

La integración debe apuntar al ARN de la función, no a un nombre escrito manualmente.

### Paso 3 – Completar la route de escritura

Completa una route con:

```text
PUT /items
```

y asígnala a la integración Lambda.

### Paso 4 – Completar la route de lectura

Completa una segunda route con:

```text
GET /items/{id}
```

y asígnala a la misma integración Lambda.

### Paso 5 – Permitir que API Gateway invoque Lambda

Completa el recurso de permisos de Lambda para autorizar al servicio API Gateway a invocar la función.

Restringe la autorización al API creado por este stack mediante su `SourceArn` si el starter proporciona ese TODO.

### Paso 6 – Completar el Output de la API

Completa `ApiInvokeUrl` utilizando las referencias CloudFormation preparadas en la template.

El learner no debe tener que buscar manualmente el identificador de la API después del despliegue.

### Resultado esperado

✅ Existe una integración de API Gateway con la Lambda del stack.

✅ Existen las routes `PUT /items` y `GET /items/{id}`.

✅ API Gateway dispone de permiso para invocar la función.

✅ La template expone `ApiInvokeUrl` mediante Outputs.

---

## Tarea 5 – Desplegar la API serverless

### Paso 1 – Validar la template
=======
aws cloudformation create-change-set \
  --stack-name aws-fundamentals-iac-basics \
  --change-set-name enable-versioning \
  --template-body file://iac-basics.yaml
```

Este nombre permite reutilizar los pasos de revisión y ejecución. Si el change set ya existe, elimina el anterior o cambia el valor de `--change-set-name`.

Espera a que CloudFormation prepare el change set:

```bash
aws cloudformation wait change-set-create-complete \
  --stack-name aws-fundamentals-iac-basics \
  --change-set-name enable-versioning
```

Si el cambio no llega al estado `CREATE_COMPLETE`, describe el change set y revisa el campo `StatusReason` antes de volver a intentarlo.

### Paso 4 – Revisar el cambio antes de aplicarlo
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

Ejecuta:

```bash
<<<<<<< HEAD
aws cloudformation validate-template \
  --template-body file://starter/serverless-api-template.yaml
```

Corrige cualquier error de sintaxis antes de desplegar.

### Paso 2 – Desplegar el stack
=======
aws cloudformation describe-change-set \
  --stack-name aws-fundamentals-iac-basics \
  --change-set-name enable-versioning \
  --query 'Changes[*].ResourceChange.[Action,LogicalResourceId,ResourceType,Replacement]' \
  --output table
```

Revisa la salida antes de continuar.

Debes reconocer:

- el logical ID afectado;
- el tipo `AWS::S3::Bucket`;
- que CloudFormation propone modificar el recurso existente.

!!! note "Un change set es una vista previa"
    Crear el change set no aplica todavía el cambio. Sirve para revisar qué pretende modificar CloudFormation antes de decidir si se ejecuta.

### Paso 5 – Ejecutar el change set

Cuando hayas revisado el cambio, ejecuta:

```bash
aws cloudformation execute-change-set \
  --stack-name aws-fundamentals-iac-basics \
  --change-set-name enable-versioning
```

Espera a que termine:

```bash
aws cloudformation wait stack-update-complete \
  --stack-name aws-fundamentals-iac-basics
```

### Paso 6 – Verificar el resultado

1. Vuelve a la consola de Amazon S3 y abre **General purpose buckets**.
2. Selecciona el bucket administrado por el stack.
3. Actualiza la página y abre **Properties**.
4. Comprueba que **Bucket Versioning** aparece como **Enabled**.
5. Vuelve a **CloudFormation → Stacks → aws-fundamentals-iac-basics**.
6. En la pestaña **Resources**, confirma que el Physical ID del bucket no ha cambiado.

!!! note "Sobre Versioning"
    En este laboratorio no realizaremos nuevas operaciones `PUT` o `DELETE` sobre objetos después de habilitar Versioning. Solo verificaremos que la configuración declarada se ha aplicado correctamente.

### Resultado esperado

✅ La segunda versión de la template declara S3 Versioning como `Enabled`.

✅ Se crea y revisa `enable-versioning` antes de aplicar cambios.

✅ El change set propone modificar `TrainingBucket`.

✅ El stack completa la actualización.

✅ Amazon S3 muestra Versioning habilitado para el bucket administrado por CloudFormation.

---

## Tarea 4 – Eliminar el stack y verificar el ciclo de vida

### Paso 1 – Eliminar el stack

El bucket está vacío, por lo que puede eliminarse junto con el stack.
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

Ejecuta:

```bash
<<<<<<< HEAD
./scripts/deploy-api.sh
```

El stack contiene recursos IAM. Si el script muestra una confirmación o utiliza una capability de IAM, revisa el cambio antes de continuar.

### Paso 3 – Esperar al despliegue

En AWS CloudFormation:

1. Abre el stack serverless.
2. Espera hasta `CREATE_COMPLETE`.
3. Revisa **Resources**.
4. Identifica la DynamoDB table, Lambda function, IAM role y recursos de API Gateway.
5. Abre **Outputs** y localiza `ApiInvokeUrl`.

### Paso 4 – Revisar la arquitectura desplegada

Comprueba en las consolas correspondientes:

- DynamoDB tiene `id` como partition key;
- Lambda tiene `TABLE_NAME`;
- Lambda utiliza el execution role del stack;
- API Gateway muestra las dos routes;
- la integración de las routes apunta a Lambda.

### Resultado esperado

✅ La template pasa `validate-template`.

✅ El stack serverless alcanza `CREATE_COMPLETE`.

✅ Los recursos principales aparecen dentro del stack.

✅ `ApiInvokeUrl` está disponible en Outputs.

✅ La configuración desplegada coincide con la arquitectura `API Gateway → Lambda → DynamoDB`.

---

## Tarea 6 – Probar el comportamiento end-to-end

### Paso 1 – Ejecutar las pruebas proporcionadas
=======
aws cloudformation delete-stack \
  --stack-name aws-fundamentals-iac-basics
```

### Paso 2 – Esperar a que termine
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

Ejecuta:

```bash
<<<<<<< HEAD
./scripts/test-api.sh
```

El script debe ejecutar los casos de prueba previstos por el laboratorio y guardar evidencia en `evidence/`.

### Paso 2 – Comprobar PUT correcto

La prueba debe enviar a:

```text
PUT /items
```

un payload equivalente a:

```json
{
  "id": "item-001",
  "name": "AWS Fundamentals"
}
```

Resultado esperado de la aplicación:

```text
HTTP 200
```

### Paso 3 – Comprobar persistencia

En AWS Management Console:

1. Abre DynamoDB.
2. Abre la table creada por el stack.
3. Utiliza la vista de items de la consola.
4. Comprueba que existe `item-001` con el nombre `AWS Fundamentals`.

### Paso 4 – Comprobar GET correcto

La prueba:

```text
GET /items/item-001
```

debe devolver `HTTP 200` y los datos del mismo item.

### Paso 5 – Comprobar item inexistente

La prueba:

```text
GET /items/item-999
```

debe devolver:

```text
HTTP 404
```

### Paso 6 – Comprobar entrada incompleta

La prueba debe enviar un `PUT /items` sin `name`, por ejemplo:

```json
{
  "id": "item-002"
}
```

El resultado debe ser:

```text
HTTP 400
```

### Paso 7 – Confirmar que la entrada inválida no se persiste

Vuelve a DynamoDB y comprueba que `item-002` no existe.

### Resultado esperado

✅ `PUT /items` devuelve 200 y persiste `item-001`.

✅ `GET /items/item-001` devuelve 200 y recupera los mismos datos.

✅ `GET /items/item-999` devuelve 404.

✅ Un PUT incompleto devuelve 400.

✅ `item-002` no aparece en DynamoDB.

---

## Tarea 7 – Investigar las ejecuciones y validar la solución

### Paso 1 – Abrir CloudWatch Logs

1. Abre la función Lambda creada por el stack.
2. Desde su vista de monitorización, abre Amazon CloudWatch Logs.
3. Abre el log stream más reciente.

### Paso 2 – Relacionar pruebas y logs

Busca evidencia de las requests ejecutadas por `test-api.sh`.

Comprueba que existen ejecuciones para los casos válidos e inválidos.

No interpretes automáticamente una respuesta HTTP controlada `400` o `404` como fallo del runtime de Lambda.

### Paso 3 – Ejecutar la validación automática

Desde CloudShell, ejecuta:

```bash
./scripts/validate.sh
```

Lee cada comprobación.

Si aparece un `FAIL`:

1. identifica qué recurso o comportamiento no cumple lo esperado;
2. corrige la starter template correspondiente;
3. actualiza o vuelve a desplegar el stack según corresponda;
4. vuelve a ejecutar las pruebas;
5. vuelve a ejecutar `validate.sh`.

### Resultado esperado

✅ CloudWatch Logs contiene ejecuciones de las pruebas HTTP.

✅ Puedes distinguir respuestas controladas de errores de runtime.

✅ `validate.sh` finaliza sin comprobaciones `FAIL` antes de la limpieza.

✅ La validación confirma infraestructura, IAM, comportamiento HTTP, persistencia y logs.
=======
aws cloudformation wait stack-delete-complete \
  --stack-name aws-fundamentals-iac-basics
```

### Paso 3 – Comprobar CloudFormation

En **CloudFormation → Stacks**, confirma que `aws-fundamentals-iac-basics` ya no aparece como un stack activo. Puede tardar unos segundos en desaparecer después de `stack-delete-complete`.

### Paso 4 – Comprobar Amazon S3

En **Amazon S3 → General purpose buckets**, confirma que el bucket cuyo nombre mostraba `BucketName` ya no existe.

### Resultado esperado

✅ El stack se elimina correctamente.

✅ El bucket administrado por el stack también desaparece.

✅ No necesitas eliminar el bucket manualmente.

✅ El entorno vuelve al estado anterior al laboratorio.

---

## Solución de problemas

| Problema | Acción |
|---|---|
| `aws configure get region` no devuelve una Región | Confirma el selector de Región de AWS Management Console y usa el comando de fallback mostrado en la Tarea 1. |
| `validate-template` devuelve `Syntax error` | Abre `iac-basics.yaml`, conserva dos espacios para cada nivel de indentación y elimina caracteres introducidos fuera de los bloques YAML. |
| El change set no puede crearse | Ejecuta `aws cloudformation describe-change-set` y revisa `StatusReason`. Si el cambio ya existe, elimina el change set antiguo o usa otro nombre. |
| El bucket no muestra Versioning habilitado | Espera a que el stack-update finalice en `UPDATE_COMPLETE`, recarga la consola de S3 y vuelve a abrir **Properties**. |
| El stack no se elimina | Comprueba que el bucket esté vacío y revisa los eventos del stack para identificar el recurso que impide la eliminación. |
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

---

## Validación

<<<<<<< HEAD
### Comprobación 1 – Reparación EC2

**Resultado esperado**

La aplicación EC2 es inaccesible antes de la corrección y responde por HTTP después de actualizar el stack mediante un change set.

**Método de verificación**

Compara la URL del Output antes y después de la actualización y revisa el security group administrado por CloudFormation.

### Comprobación 2 – Infrastructure as Code

**Resultado esperado**

Las correcciones y recursos del laboratorio están representados en las templates CloudFormation, no únicamente mediante cambios manuales en consola.

**Método de verificación**

Revisa las templates y los resources de ambos stacks.

### Comprobación 3 – API serverless

**Resultado esperado**

La API devuelve 200 para escritura/lectura válidas, 404 para un item inexistente y 400 para una entrada incompleta.

**Método de verificación**

Ejecuta `test-api.sh` y revisa la evidencia guardada.

### Comprobación 4 – Datos y mínimo privilegio

**Resultado esperado**

`item-001` está persistido, `item-002` no existe y el execution role limita DynamoDB a `GetItem` y `PutItem` sobre la table del laboratorio.

**Método de verificación**

Revisa DynamoDB y la policy del role creado por CloudFormation.

### Comprobación 5 – Observabilidad

**Resultado esperado**

Las pruebas generan evidencia en Amazon CloudWatch Logs y la validación automática puede comprobar la solución.

**Método de verificación**

Revisa el log stream y ejecuta `validate.sh`.
=======
### Comprobación 1 – Template y stack

**Resultado esperado**

Una template YAML define un bucket y CloudFormation lo administra mediante un stack.

**Método de verificación**

Relaciona `TrainingBucket` con su Physical ID desde **CloudFormation → Resources**.

### Comprobación 2 – Output

**Resultado esperado**

`BucketName` devuelve el nombre físico del bucket creado.

**Método de verificación**

Compara el Output del stack con el nombre visible en Amazon S3.

### Comprobación 3 – Change set

**Resultado esperado**

Puedes revisar una modificación propuesta antes de aplicarla.

**Método de verificación**

Describe `enable-versioning` y señala Action, LogicalResourceId, ResourceType y Replacement.

### Comprobación 4 – Actualización

**Resultado esperado**

La configuración real del bucket refleja la segunda versión de la template.

**Método de verificación**

Confirma en Amazon S3 que Versioning está habilitado después del stack update.

### Comprobación 5 – Cleanup

**Resultado esperado**

Stack y bucket desaparecen al eliminar el stack.

**Método de verificación**

Comprueba CloudFormation y Amazon S3 después de `stack-delete-complete`.
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

---

## Limpieza

!!! warning "Realiza estos pasos únicamente cuando se indique"
<<<<<<< HEAD
    1. Conserva primero la evidencia que necesites del laboratorio.
    2. Ejecuta:

       ```bash
       ./scripts/cleanup.sh
       ```

    3. Espera a que el script termine.
    4. En AWS CloudFormation, confirma que el stack serverless ya no aparece como stack activo.
    5. Confirma que el stack de networking ya no aparece como stack activo.
    6. En Amazon EC2, comprueba que la instance del laboratorio se ha terminado.
    7. Comprueba que el security group creado por el laboratorio ha desaparecido.
    8. En AWS Lambda, comprueba que la función del laboratorio ha desaparecido.
    9. En Amazon DynamoDB, comprueba que la table del laboratorio ha desaparecido.
    10. En Amazon API Gateway, comprueba que la API del laboratorio ha desaparecido.
    11. Ejecuta de nuevo `validate.sh` si el script admite una comprobación de cleanup.
    12. Verifica que no quedan recursos específicos del laboratorio generando consumo y que el entorno vuelve al estado anterior a la actividad.
=======
    Si completaste la Tarea 4, el cleanup ya está realizado.

    Si el stack continúa existiendo:

    1. Comprueba que el bucket está vacío.
    2. Elimina `aws-fundamentals-iac-basics` desde CloudFormation o mediante `delete-stack`.
    3. Espera a que finalice la eliminación.
    4. Confirma que el bucket ya no existe en Amazon S3.
    5. Verifica que no quedan recursos específicos del laboratorio generando consumo y que el entorno vuelve al estado inicial.
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

    La eliminación de recursos detiene consumo futuro; no restaura créditos ya consumidos.

---

## Ideas clave

<<<<<<< HEAD
- Una Amazon EC2 instance puede estar `running` y seguir siendo inaccesible si el security group no permite el tráfico necesario.
- Un change set permite revisar el impacto previsto antes de aplicar una actualización de CloudFormation.
- Infrastructure as Code mantiene recursos, permisos y relaciones en una definición reproducible en lugar de depender de cambios manuales.
- Amazon API Gateway, AWS Lambda y Amazon DynamoDB separan entrada HTTP, lógica de aplicación y persistencia.
- IAM y Amazon CloudWatch Logs son partes operativas de la solución: el execution role limita el acceso y los logs permiten verificar lo ocurrido.
=======
- Una CloudFormation template describe el estado deseado; el stack administra los recursos reales creados a partir de esa definición.
- Logical ID y Physical ID cumplen funciones distintas: uno identifica el recurso en la template y otro el recurso real en AWS.
- Outputs permiten obtener valores útiles del despliegue sin buscarlos manualmente.
- Los change sets permiten revisar los cambios propuestos antes de decidir si se ejecutan.
- Eliminar un stack permite administrar conjuntamente el ciclo de vida de sus recursos cuando estos pueden eliminarse.
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec

## Recursos adicionales

??? abstract "Recursos adicionales"
<<<<<<< HEAD
    - [AWS CloudFormation – AWS::EC2::SecurityGroup](https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-ec2-securitygroup.html)
    - [AWS CloudFormation – Create a change set for a stack](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-changesets-create.html)
    - [Amazon API Gateway – Tutorial: Create a CRUD HTTP API with Lambda and DynamoDB](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-dynamo-db.html)
    - [AWS Lambda – Using Lambda with API Gateway](https://docs.aws.amazon.com/lambda/latest/dg/services-apigateway.html)
=======
    - [AWS CloudFormation – Creating your first stack](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/gettingstarted.walkthrough.html)
    - [AWS CloudFormation – Managing AWS resources as a single unit with stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
    - [AWS CloudFormation – Update stacks using change sets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-changesets.html)
    - [AWS CloudShell – Getting started](https://docs.aws.amazon.com/cloudshell/latest/userguide/getting-started.html)
    - [Amazon S3 – Enabling bucket versioning](https://docs.aws.amazon.com/AmazonS3/latest/userguide/manage-versioning-examples.html)
>>>>>>> a002f0225236766853eb5e8afbc0a735f9305bec
