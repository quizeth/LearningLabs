# Lab 04 – Introducción a Infrastructure as Code con AWS CloudFormation

## Objetivos

Al finalizar este laboratorio podrás:

- Interpretar la estructura básica de una template de AWS CloudFormation.
- Crear un stack que aprovisione un bucket de Amazon S3.
- Identificar la relación entre template, stack, resource y Output.
- Preparar y revisar un change set antes de actualizar un recurso.
- Verificar que una actualización declarada en YAML se aplica al recurso real.
- Eliminar el stack y comprobar que CloudFormation elimina el recurso administrado.

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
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

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta individual AWS Free plan |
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
```

Guarda el archivo.

### Paso 2 – Validar la nueva versión

Ejecuta:

```bash
aws cloudformation validate-template \
  --template-body file://iac-basics.yaml
```

### Paso 3 – Crear un change set

Ejecuta:

```bash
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

Ejecuta:

```bash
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

Ejecuta:

```bash
aws cloudformation delete-stack \
  --stack-name aws-fundamentals-iac-basics
```

### Paso 2 – Esperar a que termine

Ejecuta:

```bash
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

---

## Validación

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

---

## Limpieza

!!! warning "Realiza estos pasos únicamente cuando se indique"
    Si completaste la Tarea 4, el cleanup ya está realizado.

    Si el stack continúa existiendo:

    1. Comprueba que el bucket está vacío.
    2. Elimina `aws-fundamentals-iac-basics` desde CloudFormation o mediante `delete-stack`.
    3. Espera a que finalice la eliminación.
    4. Confirma que el bucket ya no existe en Amazon S3.
    5. Verifica que no quedan recursos específicos del laboratorio generando consumo y que el entorno vuelve al estado inicial.

    La eliminación de recursos detiene consumo futuro; no restaura créditos ya consumidos.

---

## Ideas clave

- Una CloudFormation template describe el estado deseado; el stack administra los recursos reales creados a partir de esa definición.
- Logical ID y Physical ID cumplen funciones distintas: uno identifica el recurso en la template y otro el recurso real en AWS.
- Outputs permiten obtener valores útiles del despliegue sin buscarlos manualmente.
- Los change sets permiten revisar los cambios propuestos antes de decidir si se ejecutan.
- Eliminar un stack permite administrar conjuntamente el ciclo de vida de sus recursos cuando estos pueden eliminarse.

## Recursos adicionales

??? abstract "Recursos adicionales"
    - [AWS CloudFormation – Creating your first stack](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/gettingstarted.walkthrough.html)
    - [AWS CloudFormation – Managing AWS resources as a single unit with stacks](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html)
    - [AWS CloudFormation – Update stacks using change sets](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-changesets.html)
    - [AWS CloudShell – Getting started](https://docs.aws.amazon.com/cloudshell/latest/userguide/getting-started.html)
    - [Amazon S3 – Enabling bucket versioning](https://docs.aws.amazon.com/AmazonS3/latest/userguide/manage-versioning-examples.html)
