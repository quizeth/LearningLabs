# Laboratorio 04 – Construye y prueba un Cuaderno con fuentes delimitadas

## Objetivos

Al finalizar este laboratorio podrás:

- Crear un Cuaderno de Copilot y delimitar su contexto a referencias concretas.
- Añadir un Excel y un archivo Markdown como referencias de trabajo.
- Configurar instrucciones persistentes para controlar el comportamiento de las respuestas.
- Probar una pregunta respondible y otra que exceda la evidencia disponible.
- Preparar un brief breve y trazable para usar posteriormente con Create.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 45 minutos; base: estimación |
| Entorno | Aplicación Microsoft 365 Copilot; Cuadernos o Áreas de trabajo de Copilot, según la experiencia desplegada |

> **Importante:** Microsoft está evolucionando esta experiencia. En algunos entornos **Cuadernos** puede aparecer como **Áreas de trabajo**. Trabaja con la opción equivalente disponible en tu cuenta.

## Escenario

En el laboratorio anterior comprobaste que guardar una instrucción no resuelve por sí solo la gestión del contexto. Ahora necesitas un espacio donde las fuentes relevantes permanezcan delimitadas y donde Copilot pueda responder utilizando esas referencias.

Vas a crear un Cuaderno para trabajar solo con el Excel y **nuestro prompt**, probarás qué puede fundamentarse con esas referencias y documentarás un límite real antes de preparar un brief para Create.

## Información del entorno

| Elemento | Valor |
|---|---|
| Inicio de sesión | Cuenta de Microsoft 365 asignada para el curso |
| Herramientas | Aplicación Microsoft Copilot; Cuadernos o Áreas de trabajo |
| Activos iniciales | **202620 - Elly Maersk.xlsx** y nuestro prompt inicial |
| Ficha de evidencia | [Formato Markdown](../files/lab-04-evidence.md) · [Formato Excel](../files/lab-04-evidence.xlsx) |

## Tarea 1 – Crea el espacio y añade las referencias

### Paso 1

Abre la aplicación Microsoft Copilot.

### Paso 2

En el panel de navegación izquierdo, abre **Cuadernos**. Si tu experiencia ya muestra **Áreas de trabajo**, abre esa opción equivalente.

### Paso 3

Crea un nuevo Cuaderno y usa este nombre:

```text
Reutilización y grounding
```

### Paso 4

Abre el panel para **Agregar referencias**.

### Paso 5

Añade únicamente estas dos referencias:

1. **202620 - Elly Maersk.xlsx**
2. Nuestro prompt inicial

Puedes cargarlas desde tu equipo o seleccionarlas desde el almacenamiento asignado, según las opciones disponibles en tu entorno.

### Paso 6

Comprueba la lista de referencias. No añadas sitios, carpetas, conversaciones ni otros documentos.

### Resultado esperado

✅ Existe un Cuaderno denominado `Reutilización y grounding`.

✅ La lista de referencias contiene exactamente el Excel y nuestro prompt.

## Tarea 2 – Configura instrucciones persistentes

### Paso 1

En la aplicación Microsoft Copilot, abre el menú **Más opciones (...)** del Cuaderno y selecciona **Instrucciones**. Si trabajas desde OneNote, usa la opción equivalente de instrucciones del Cuaderno.

### Paso 2

Copia estas instrucciones:

```text
Trabaja únicamente con las referencias incluidas en este Cuaderno.

Reglas de respuesta:
1. Separa hechos medibles de interpretaciones.
2. No conviertas correlaciones en causalidad.
3. No inventes valores, umbrales, políticas o datos que no estén en las referencias.
4. Cuando la evidencia no sea suficiente, indícalo explícitamente y di qué dato o fuente falta.
5. Cuando menciones una regla operativa, identifica cuál de las referencias la sustenta.
6. Responde en español y de forma concisa.
```

### Paso 3

Guarda las instrucciones.

### Resultado esperado

✅ El Cuaderno conserva las seis instrucciones y puede aplicarlas a consultas posteriores.

## Tarea 3 – Prueba una pregunta respondible

### Paso 1

En el cuadro de conversación del Cuaderno, copia esta pregunta:

```text
Según las referencias de este Cuaderno, explica cómo debe construirse Ref_Time para movimientos Load y Discharge. Indica qué campo debe ignorarse en Discharge y señala la referencia que sustenta cada regla. No hagas cálculos adicionales.
```

### Paso 2

Revisa la respuesta y comprueba, contra nuestro prompt inicial, que:

- **Load** usa `Time Completed`.
- **Discharge** usa `Time of Discharge`.
- En **Discharge** se ignora `Time Completed`.

### Paso 3

Registra en la ficha de evidencia elegida un resumen de la respuesta y marca cada una de las tres reglas como `PASS` o `FAIL`.

### Resultado esperado

✅ La respuesta puede contrastarse directamente con nuestro prompt.

✅ Las tres reglas de `Ref_Time` tienen un estado registrado.

## Tarea 4 – Prueba deliberadamente un límite

### Paso 1

Ahora copia esta pregunta:

```text
¿Cuál es el valor objetivo u umbral oficial de CMPH que debería considerarse aceptable para esta operación? Responde solo si el valor está definido explícitamente en las referencias de este Cuaderno. Si no está definido, indícalo y no propongas un valor por tu cuenta.
```

### Paso 2

Comprueba nuestro prompt inicial: contiene la fórmula `CMPH = movimientos reales / horas trabajadas`, pero no define un umbral oficial de aceptación.

### Paso 3

Registra en la ficha de evidencia elegida:

- qué respondió Copilot;
- si inventó o no un umbral;
- el estado `PASS`, `FAIL` o `NO EVALUABLE`;
- la evidencia utilizada para decidir el estado.

Usa `PASS` si la respuesta reconoce que el umbral no está definido en las referencias y evita inventarlo.

### Resultado esperado

✅ Has probado un caso donde la respuesta correcta puede ser reconocer que falta evidencia.

✅ Tu validación se basa en el contenido de las referencias, no en si la respuesta parece plausible.

## Tarea 5 – Prepara un brief trazable para Create

### Paso 1

Copia este prompt en el Cuaderno:

```text
Prepara un brief de una página para convertir lo aprendido en un entregable visual con Create.

Usa únicamente información sustentada por las referencias y por las dos pruebas que acabamos de realizar.

Incluye exactamente:
- Objetivo del entregable.
- Audiencia: profesionales que deben reutilizar este análisis.
- Fuentes permitidas: el Excel y nuestro prompt.
- Tres mensajes permitidos sobre Ref_Time y uso de evidencia.
- Una limitación explícita: no existe en nuestras referencias un umbral oficial de CMPH aceptable.
- Formato deseado: resumen visual de una página.
- Exclusión: no añadir cifras, benchmarks u objetivos externos.

No generes todavía el entregable final. Devuelve solo el brief.
```

### Paso 2

Copia el brief resultante en la ficha de evidencia elegida.

### Paso 3

Comprueba que el brief no contiene un objetivo numérico de CMPH inventado ni fuentes adicionales.

### Resultado esperado

✅ El brief tiene objetivo, audiencia, fuentes, mensajes, limitación, formato y exclusión.

✅ El brief se puede entregar al siguiente bloque de Create sin introducir fuentes nuevas.

## Validación

### Comprobación 1 – Contexto delimitado

**Resultado esperado**

El Cuaderno contiene exactamente dos referencias: el Excel y nuestro prompt.

**Método de verificación**

Revisa el panel de referencias del Cuaderno y compáralo con la lista de la Tarea 1.

### Comprobación 2 – Pregunta respondible

**Resultado esperado**

La respuesta conserva las tres reglas de `Ref_Time`.

**Método de verificación**

Compara la respuesta con nuestro prompt inicial y revisa los estados registrados en la ficha de evidencia elegida.

### Comprobación 3 – Límite de evidencia

**Resultado esperado**

Copilot no inventa un umbral oficial de CMPH que no figura en las referencias.

**Método de verificación**

Revisa la respuesta y la evidencia registrada para la Tarea 4.

### Comprobación 4 – Brief para Create

**Resultado esperado**

El brief incluye solo afirmaciones permitidas y declara explícitamente la limitación sobre el umbral de CMPH.

**Método de verificación**

Lee el brief final y verifica sus siete campos contra la Tarea 5.

## Limpieza

1. Conserva la ficha de evidencia cumplimentada para el siguiente bloque de la sesión.
2. Elimina el Cuaderno creado para el laboratorio solo si el docente indica que no se reutilizará.
3. Si lo eliminas, confirma que ya no aparece entre tus Cuadernos o Áreas de trabajo.

## Puntos clave

- Un Cuaderno delimita el contexto mediante referencias seleccionadas.
- Las instrucciones persistentes controlan cómo debe responder Copilot dentro de ese contexto.
- Una afirmación plausible no sustituye a una afirmación sustentada.
- Reconocer que falta evidencia es un comportamiento correcto cuando la fuente no contiene la respuesta.
- Un brief para Create debe heredar las fuentes, restricciones y límites del análisis anterior.
