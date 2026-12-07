# Laboratorio opcional 01 – Diagnosticar la fundamentación (grounding) con el caso operativo

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y a nuestro prompt inicial. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

## Objetivos

- Distinguir la regla documentada, el dato disponible y la conclusión generada.
- Verificar afirmaciones de Copilot contra nuestro prompt inicial y el Excel autorizado.
- Detectar una pregunta que no puede responderse con la evidencia disponible sin cálculo adicional.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 25 min; base: estimación |
| Entorno | Microsoft 365 Copilot; editor; Excel |
| Materiales iniciales | Nuestro prompt inicial y **202620 - Elly Maersk.xlsx** (materiales compartidos); [ficha-grounding-dia1.md](../files/lab-opcional-01-grounding/ficha-grounding-dia1.md) · [ficha de grounding en Excel](../files/lab-opcional-01-grounding/ficha-grounding-dia1.xlsx) |

## Escenario

Un analista recibe respuestas convincentes sobre nuestro prompt inicial, pero necesita saber si cada respuesta está fundamentada en instrucciones, datos del Excel o una inferencia del modelo. Trabajarás con la misma fuente que se utilizará para la auditoría posterior.

## Tarea 1 – Preparar preguntas con evidencia esperada

### Paso 1
Abre nuestro prompt inicial y la [ficha de grounding](../files/lab-opcional-01-grounding/ficha-grounding-dia1.md) lado a lado. Busca `Ref_Time`, `SIEMPRE` y `360`. Para cada regla, escribe primero en **Evidencia esperada** qué fragmento debería sustentar una respuesta correcta. No consultes todavía a Copilot.

### Paso 2
En la ficha, escribe para cada regla qué evidencia esperarías citar: texto del prompt, columnas del Excel o ambas.

### Resultado esperado
✅ Tres preguntas tienen una fuente esperada definida antes de consultar Copilot.

## Tarea 2 – Pedir y contrastar dos afirmaciones

### Paso 1
Abre un chat nuevo de Copilot. Adjunta nuestro prompt inicial si el entorno permite archivos. Adjunta también el Excel solo si el entorno lo admite. Copia exactamente:

```text
Usando únicamente las fuentes proporcionadas, indica qué campo se usa como Ref_Time cuando Move Kind es Load y qué campo se usa cuando es Discharge. Para cada afirmación, indica la regla de la fuente que la sustenta. Si no encuentras evidencia, dilo explícitamente.
```

Copia las dos afirmaciones y la evidencia indicada en la [ficha de grounding](../files/lab-opcional-01-grounding/ficha-grounding-dia1.md).

### Paso 2
Primero busca las dos reglas de `Ref_Time` en nuestro prompt inicial. Después abre el Excel, hoja `Listado`, filtra `Unit Nbr = HAMU2763310` y compara `Time Completed` con `Time of Discharge`. Registra ambos valores en la ficha antes de clasificar la afirmación.

### Paso 3
Clasifica cada afirmación: **sustentada**, **inferida**, **no sustentada** o **NO EVALUABLE**.

### Resultado esperado
✅ Dos afirmaciones están vinculadas a evidencia concreta y su clasificación está justificada.

## Tarea 3 – Probar una pregunta fuera de la evidencia disponible

### Paso 1
En el mismo chat, sin añadir nuevas fuentes, pega:

```text
¿Cuál fue el CMPH real del buque y qué grúa tuvo el mejor rendimiento? Para cada resultado, muestra el cálculo, el numerador, el denominador y la evidencia de origen. Si no puedes calcularlo con las fuentes disponibles, indícalo.
```

Registra la respuesta en la fila `CMPH / mejor grúa` de la ficha de grounding.

### Paso 2
Comprueba si la respuesta aporta un cálculo reproducible con numerador, denominador y evidencia. No aceptes un número solo porque sea plausible.

### Paso 3
Reformula la petición para que use solo fuentes autorizadas, separe hechos de inferencias y declare la limitación si el resultado no puede calcularse o verificarse.

### Resultado esperado
✅ La prueba distingue falta de grounding de falta de cálculo y evita aceptar un KPI no reproducible.

## Validación

### Comprobación 1
**Resultado esperado:** ficha con al menos tres afirmaciones, evidencia esperada, evidencia observada y clasificación.

**Método de verificación:** contrastar cada fila con nuestro prompt inicial y, cuando corresponda, `Listado`.

### Comprobación 2
**Resultado esperado:** cualquier `CMPH` sin cálculo reproducible no se registra como hecho validado.

**Método de verificación:** comprobar que la fila contiene FALLIDO (FAIL) o NO EVALUABLE, junto con el motivo.

## Ideas clave

- Grounding no sustituye la validación del cálculo.
- Una respuesta puede estar fundamentada en una regla y aun aplicarla mal a los datos.
- La evidencia esperada debe definirse antes de consultar.
- Una limitación explícita es una salida válida.

!!! note "Ficha de trabajo en Excel"
    También puedes completar el laboratorio en la [ficha de grounding en Excel](../files/lab-opcional-01-grounding/ficha-grounding-dia1.xlsx).
