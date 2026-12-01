# Lab 03 – Autorizar, invocar y observar una función AWS Lambda

## Objetivos

Al finalizar este laboratorio podrás:

- Evaluar una solicitud AWS a partir de principal, action, resource y policies aplicables.
- Distinguir implicit deny, Allow y explicit Deny en un caso sencillo de autorización.
- Crear e invocar una función de AWS Lambda mediante test events.
- Implementar una respuesta controlada para entradas válidas e incompletas.
- Correlacionar una invocación con Amazon CloudWatch Logs mediante Request ID.
- Identificar el execution role de una función y relacionarlo con los permisos que utiliza la workload.
- Eliminar los recursos creados durante la actividad.

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 45–50 minutos |
    | Dificultad | Beginner / Intermediate |
    | Nivel de audiencia | 200 |
    | Prerrequisitos | AWS Project activo; permisos para crear, invocar y eliminar funciones Lambda; consultar y eliminar sus log groups; revisar y eliminar el execution role; conceptos básicos de IAM, mínimo privilegio y serverless |
    | Entorno | AWS IAM · AWS Lambda · Amazon CloudWatch Logs · Región asignada al AWS Project |

## Escenario

Un equipo de desarrollo está trasladando una pequeña validación a una workload serverless. Antes de ejecutar código, el equipo necesita razonar sobre qué solicitudes están autorizadas. Después, la función debe procesar eventos, rechazar entradas incompletas de forma controlada y dejar evidencia suficiente para investigar cada ejecución.

En este laboratorio conectarás tres ideas que utilizarás después en soluciones más amplias: **autorización**, **ejecución serverless** y **observabilidad**.

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta individual AWS Free plan |
    | Herramientas | Navegador web · AWS Management Console |
    | Región | Región asignada al AWS Project; no cambies manualmente a otra Región |
    | Recursos iniciales | Ninguno |

!!! warning "Costes"
    Lambda y CloudWatch Logs pueden generar cargos si el uso supera los límites incluidos en tu plan. Mantén las pruebas acotadas y elimina la función y su log group al terminar.

---

## Tarea 1 – Decidir si una solicitud está autorizada

En esta tarea no crearás recursos. Analizarás dos policies y decidirás qué ocurriría con varias solicitudes.

!!! note "Alcance de este ejercicio"
    Para simplificar, considera únicamente las policies de identidad descritas en esta tarea. Supón que no hay policies de recurso, permissions boundaries, session policies, SCP/RCP ni condiciones adicionales. En AWS real, se evalúan conjuntamente todos los controles aplicables.

### Paso 1 – Identificar la solicitud

Analiza este escenario:

- **Principal:** una workload que utiliza el role `app-reader-role`.
- **Action:** `s3:GetObject`.
- **Resource:** `arn:aws:s3:::aws-fundamentals-data/reports/report.csv`.

Antes de mirar las policies, identifica por escrito:

1. quién realiza la solicitud;
2. qué acción intenta realizar;
3. sobre qué recurso.

### Paso 2 – Evaluar una policy con Allow

La primera policy aplicable al role es:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::aws-fundamentals-data/reports/*"
    }
  ]
}
```

Determina si la solicitud anterior queda permitida o denegada.

Justifica la respuesta utilizando explícitamente estos tres elementos:

- `Action`
- `Resource`
- `Effect`

La policy usa `reports/*`. Determina también si ese alcance limita el permiso únicamente a `report.csv`. Si no, indica qué ARN de recurso lo limitaría a ese objeto.

### Paso 3 – Comprobar implicit deny

Ahora cambia únicamente la solicitud:

- **Action:** `s3:DeleteObject`
- **Resource:** `arn:aws:s3:::aws-fundamentals-data/reports/report.csv`

La policy no cambia.

Determina el resultado y explica por qué el hecho de que no exista un `Deny` explícito no convierte automáticamente la solicitud en permitida.

### Paso 4 – Añadir un explicit Deny

Supón que, además de la primera policy, se aplica esta segunda policy:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Deny",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::aws-fundamentals-data/reports/*"
    }
  ]
}
```

Vuelve a evaluar la solicitud original:

- `s3:GetObject`
- `arn:aws:s3:::aws-fundamentals-data/reports/report.csv`

Explica qué ocurre cuando un `Allow` aplicable coincide con un `Deny` explícito aplicable.

!!! tip "Opcional: comprobarlo con IAM Policy Simulator"
    Si el instructor lo indica y tu cuenta permite utilizarlo, abre AWS IAM y utiliza **Policy simulator** para reproducir una de las decisiones.

    El simulador sirve para probar cómo AWS evaluaría una solicitud sin enviar la solicitud real al servicio. El resultado del simulador no sustituye la comprobación en un entorno real.

### Resultado esperado

✅ Identificas correctamente principal, action y resource.

✅ `s3:GetObject` queda permitido cuando existe un `Allow` aplicable y no existe un `Deny` explícito aplicable.

✅ `s3:DeleteObject` queda denegado por implicit deny cuando ninguna policy aplicable lo permite.

✅ Un `Deny` explícito aplicable prevalece sobre un `Allow` aplicable.

✅ Identificas que `reports/*` permite leer otros objetos bajo ese prefijo y puedes proponer limitar el recurso a `arn:aws:s3:::aws-fundamentals-data/reports/report.csv`.

---

## Tarea 2 – Crear y configurar una función AWS Lambda

### Paso 1 – Abrir AWS Lambda

1. En AWS Management Console, selecciona la barra de búsqueda.
2. Escribe `Lambda`.
3. En los resultados de **Services**, abre **Lambda**.
4. Abre la página de funciones.

### Paso 2 – Crear la función

1. Selecciona **Create function**.
2. Selecciona **Author from scratch**.
3. En **Function name**, escribe:

   `aws-fundamentals-lab03`

4. En **Runtime**, selecciona una versión de Python disponible en tu cuenta.
5. Mantén la arquitectura predeterminada.
6. Mantén la opción que permite a Lambda crear un execution role básico.
7. Selecciona **Create function**.
8. Espera hasta que la función esté lista para editar e invocar.

!!! note "Execution role"
    Al crear la función desde cero con la configuración predeterminada, AWS Lambda crea un execution role básico para la función.

    Ese role es la identidad que la función utiliza cuando necesita acceder a otros recursos AWS. No representa al usuario que pulsa **Test**.

### Paso 3 – Sustituir el código de ejemplo

En el editor de código de la función, sustituye el código existente por:

```python
import json


def lambda_handler(event, context):
    request_id = context.aws_request_id

    print(json.dumps({
        "requestId": request_id,
        "eventType": type(event).__name__
    }))

    if not isinstance(event, dict):
        name = None
        error_message = "event must be a JSON object"
    else:
        name = event.get("name")
        if not isinstance(name, str) or not name.strip():
            name = None
            error_message = "name is required and must be a non-empty string"
        else:
            name = name.strip()
            error_message = None

    if error_message:
        print(json.dumps({
            "requestId": request_id,
            "result": "validation-error"
        }))
        return {
            "statusCode": 400,
            "body": json.dumps({
                "message": error_message,
                "requestId": request_id
            })
        }

    print(json.dumps({
        "requestId": request_id,
        "result": "success"
    }))

    return {
        "statusCode": 200,
        "body": json.dumps({
            "message": f"Hello, {name}!",
            "requestId": request_id
        })
    }
```

Guarda o despliega los cambios utilizando el control que muestre la consola.

!!! note "Datos en los logs"
    El código registra el tipo de evento y el resultado, pero no su contenido. En aplicaciones reales, evita registrar eventos completos si pueden contener datos personales, secretos u otra información sensible.

### Resultado esperado

✅ Existe una función llamada `aws-fundamentals-lab03`.

✅ La función utiliza un runtime de Python disponible en la cuenta.

✅ La función tiene asociado un execution role.

✅ El código activo valida que el evento sea un objeto y que `name` sea una cadena no vacía, genera logs y devuelve respuestas controladas con `statusCode` 200 o 400.

---

## Tarea 3 – Invocar la función con eventos válidos e inválidos

### Paso 1 – Crear un test event válido

1. Abre la interfaz **Test** de la función.
2. Crea un nuevo test event.
3. Asígnale el nombre:

   `valid-request`

4. Utiliza este JSON:

```json
{
  "name": "AWS Fundamentals"
}
```

5. Mantén el evento como privado si la consola ofrece esa opción.
6. Guarda el evento.

### Paso 2 – Ejecutar la solicitud válida

1. Ejecuta `valid-request`.
2. Abre los detalles de **Execution result**.
3. Localiza la respuesta devuelta por el código.
4. Copia o guarda el valor `requestId` para utilizarlo en la siguiente tarea.

La respuesta debe contener:

```text
statusCode: 200
```

y el mensaje:

```text
Hello, AWS Fundamentals!
```

### Paso 3 – Crear un test event sin `name`

Crea un segundo test event llamado:

`invalid-request`

con este contenido:

```json
{}
```

### Paso 4 – Ejecutar la solicitud no válida

1. Ejecuta `invalid-request`.
2. Revisa **Execution result**.
3. Localiza el nuevo `requestId`.
4. Comprueba que el código devuelve una respuesta controlada con:

```text
statusCode: 400
```

y el mensaje:

```text
name is required and must be a non-empty string
```

### Paso 5 – Rechazar un valor `name` de tipo incorrecto

1. Crea un test event llamado `invalid-name` con este contenido:

   ```json
   {
     "name": 123
   }
   ```

2. Ejecuta `invalid-name`.
3. Comprueba que devuelve `statusCode: 400` y el mensaje `name is required and must be a non-empty string`.

### Paso 6 – Rechazar un evento que no sea un objeto

1. Crea un test event llamado `invalid-event` con este contenido:

   ```json
   []
   ```

2. Ejecuta `invalid-event`.
3. Comprueba que devuelve `statusCode: 400` y el mensaje `event must be a JSON object`.

!!! note "400 no significa necesariamente fallo del runtime"
    En este laboratorio, `statusCode` forma parte de la respuesta definida por nuestro código.

    Una respuesta controlada con `statusCode: 400` indica que la función ha detectado una entrada no válida y ha respondido de forma predecible. No significa por sí sola que el runtime de AWS Lambda haya fallado.

### Resultado esperado

✅ `valid-request` produce una respuesta controlada con `statusCode` 200 y un `requestId`.

✅ `invalid-request` y `invalid-name` producen `statusCode` 400 cuando falta `name` o no es una cadena no vacía.

✅ `invalid-event` produce `statusCode` 400 si el evento no es un objeto JSON.

✅ Las cuatro invocaciones terminan de forma controlada y pueden distinguirse mediante sus `requestId`.

---

## Tarea 4 – Observar y correlacionar las ejecuciones

### Paso 1 – Abrir los logs de la función

1. Desde la función `aws-fundamentals-lab03`, abre la vista de monitorización o el acceso a sus logs.
2. Abre el log group `/aws/lambda/aws-fundamentals-lab03` en Amazon CloudWatch Logs.
3. Abre el log stream que contiene las invocaciones más recientes.

### Paso 2 – Correlacionar una respuesta con los logs

1. Toma el `requestId` que guardaste para `valid-request`.
2. Localiza el mismo identificador en los logs.
3. Identifica las líneas generadas por el código.
4. Localiza las líneas de plataforma `START`, `END` y `REPORT` de esa invocación.
5. Repite la comprobación con los `requestId` de `invalid-request`, `invalid-name` e `invalid-event`.

En las líneas generadas por el código, identifica `result: "success"` para la entrada válida y `result: "validation-error"` para las entradas rechazadas.

### Paso 3 – Leer el resumen de ejecución

En una línea `REPORT`, localiza al menos:

- `RequestId`
- `Duration`
- `Billed Duration`
- `Memory Size`
- `Max Memory Used`

No necesitas optimizar estos valores. El objetivo es identificar qué información proporciona Lambda sobre cada ejecución.

### Resultado esperado

✅ Amazon CloudWatch Logs contiene evidencia de las cuatro invocaciones.

✅ Puedes utilizar `requestId` para relacionar una respuesta concreta con sus logs.

✅ Puedes distinguir los logs generados por tu código de las líneas de plataforma `START`, `END` y `REPORT`.

✅ Puedes localizar duración y uso/configuración de memoria en `REPORT`.

---

## Tarea 5 – Relacionar la función con su execution role

### Paso 1 – Localizar el execution role

1. Vuelve a la función `aws-fundamentals-lab03`.
2. Abre su configuración.
3. Localiza la sección de permisos de la función.
4. Identifica el **Execution role**.
5. Abre el role en AWS IAM.

### Paso 2 – Revisar los permisos

1. Revisa las policies asociadas al role.
2. Identifica la policy que proporciona los permisos básicos necesarios para que la función escriba sus logs.
3. No modifiques el role.

### Paso 3 – Responder las preguntas de autorización

Responde con una frase a cada pregunta:

1. ¿El execution role representa a la persona que pulsa **Test**?
2. ¿Qué identidad utiliza la función cuando accede a otros recursos AWS?
3. Si una función necesitara leer una tabla de DynamoDB, ¿dónde deberían concederse esos permisos?
4. ¿Por qué sería una mala práctica almacenar access keys permanentes dentro del código de la función?

### Resultado esperado

✅ Identificas el IAM role utilizado por la función durante la ejecución.

✅ Puedes explicar que el execution role no es la identidad que invoca la función.

✅ Relacionas los permisos de logging con el execution role.

✅ Puedes explicar que permisos futuros sobre otros servicios, como DynamoDB, deben concederse al execution role siguiendo mínimo privilegio.

---

## Validación

### Comprobación 1 – Autorización IAM

**Resultado esperado**

Puedes justificar Allow, implicit deny y explicit Deny utilizando principal, action, resource y las policies aplicables.

**Método de verificación**

Revisa las tres decisiones de la Tarea 1 y explica oralmente por qué AWS permitiría o denegaría cada solicitud.

### Comprobación 2 – Comportamiento de la función

**Resultado esperado**

Un evento con un `name` textual no vacío devuelve `statusCode` 200. Un `name` ausente o de tipo incorrecto, o un evento que no sea un objeto, devuelve `statusCode` 400 de forma controlada.

**Método de verificación**

Ejecuta `valid-request`, `invalid-request`, `invalid-name` e `invalid-event` desde la consola de AWS Lambda y compara las respuestas.

### Comprobación 3 – Observabilidad

**Resultado esperado**

Las cuatro ejecuciones aparecen en Amazon CloudWatch Logs y se pueden correlacionar mediante `requestId`.

**Método de verificación**

Localiza los cuatro identificadores en el log stream y señala las líneas `START`, `END` y `REPORT` asociadas.

### Comprobación 4 – Execution role

**Resultado esperado**

Puedes identificar qué IAM role utiliza la función y explicar para qué necesita permisos.

**Método de verificación**

Abre el execution role desde la configuración de Lambda y revisa las policies asociadas sin modificarlas.

---

## Limpieza

!!! warning "Realiza estos pasos únicamente cuando se indique"
    1. Elimina la función `aws-fundamentals-lab03`.
    2. En Amazon CloudWatch Logs, localiza el log group creado para la función y elimínalo si permanece después de eliminar la función.
    3. En AWS IAM, identifica el execution role creado específicamente para `aws-fundamentals-lab03`.
    4. Antes de eliminarlo, desasocia la policy administrada `AWSLambdaBasicExecutionRole` y cualquier otra policy asociada. Después, elimina el role.
    5. Confirma que la función ya no aparece en AWS Lambda.
    6. Confirma que el log group específico del laboratorio ya no aparece en Amazon CloudWatch Logs.
    7. Confirma que el role específico del laboratorio ya no aparece en AWS IAM.
    8. Verifica que no quedan recursos creados específicamente para esta actividad generando consumo y que el entorno vuelve al estado anterior al laboratorio.

---

## Ideas clave

- IAM decide si una solicitud está autorizada a partir del principal, la acción, el recurso y las policies aplicables.
- AWS Lambda ejecuta código a partir de eventos; el handler procesa la entrada y produce un resultado.
- Una respuesta de aplicación controlada, como `400`, no equivale automáticamente a un fallo del runtime.
- `requestId` permite correlacionar una invocación con su evidencia en Amazon CloudWatch Logs.
- El execution role es la identidad que utiliza la función para acceder a recursos AWS y debe aplicar mínimo privilegio.

## Recursos adicionales

??? abstract "Recursos adicionales"
    - [AWS IAM – Lógica de evaluación de policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html)
    - [AWS IAM – How to simulate policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies_policy-simulator-how-to.html)
    - [AWS IAM – IAM policy testing with the IAM policy simulator](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_testing-policies.html)
    - [AWS Lambda – Create your first Lambda function](https://docs.aws.amazon.com/lambda/latest/dg/getting-started.html)
    - [AWS Lambda – Testing Lambda functions in the console](https://docs.aws.amazon.com/lambda/latest/dg/testing-functions.html)
    - [AWS Lambda – Log and monitor Python Lambda functions](https://docs.aws.amazon.com/lambda/latest/dg/python-logging.html)
