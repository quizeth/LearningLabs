# Laboratorio 03 – Reutiliza y programa un prompt

## Objetivos

Al finalizar este laboratorio podrás:

- Convertir una instrucción útil en un prompt guardado y recuperable.
- Distinguir la instrucción reutilizable de la entrada que cambia en cada ejecución.
- Reutilizar el prompt con el Excel proporcionado sin perder sus restricciones clave.
- Decidir, con criterios verificables, si el análisis debe convertirse en una tarea programada.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 25 minutos |
| Entorno | Aplicación Microsoft 365 Copilot; cuenta asignada para el curso |

> **Importante:** Microsoft está desplegando cambios de nombre y navegación. En algunas experiencias verás **Tareas programadas** donde antes aparecían **indicaciones programadas**. Si la navegación de tu entorno difiere, conserva el objetivo de cada paso y usa la opción equivalente disponible.

## Escenario

Dispones de dos activos: un Excel con los movimientos de un buque y **nuestro prompt**, que contiene reglas precisas para analizar esos datos. El análisis puede repetirse con datos actualizados, pero copiar y pegar manualmente toda la instrucción introduce fricción y riesgo de cambios accidentales.

Tu objetivo es convertir una parte estable de esa forma de trabajo en un activo reutilizable, comprobar que puede recuperarse y decidir si también es adecuado ejecutarlo de forma recurrente.

## Información del entorno

| Elemento | Valor |
|---|---|
| Inicio de sesión | Cuenta de Microsoft 365 asignada para el curso |
| Herramientas | Aplicación Microsoft Copilot y Copilot Chat |
| Activos iniciales | **202620 - Elly Maersk.xlsx** y nuestro prompt inicial |
| Ficha de evidencia | [Formato Markdown](../files/lab-03-evidence.md) · [Formato Excel](../files/lab-03-evidence.xlsx) |

## Tarea 1 – Identifica qué debe persistir

### Paso 1

Abre nuestro prompt inicial y localiza estas reglas:

1. El Excel es la única fuente válida de información.
2. No se deben inventar, inferir ni asumir datos que no estén explícitamente presentes.
3. Para **Load**, `Ref_Time` usa `Time Completed`.
4. Para **Discharge**, `Ref_Time` usa `Time of Discharge` e ignora `Time Completed`.
5. Los ciclos mayores de 360 minutos no entran en promedios, pero sí en el conteo total y en el Top 30 de ciclos.
6. Los hechos medibles deben quedar separados de interpretaciones o correlaciones no causales.

### Paso 2

Abre la ficha de evidencia en el formato que prefieras y completa la tabla **Partes estables y variables**.

Clasifica como:

- **Estable:** una regla que debe mantenerse cuando repitas el análisis.
- **Variable:** una entrada o condición que puede cambiar en la siguiente ejecución.

### Resultado esperado

✅ Has identificado al menos cuatro reglas estables.

✅ Has marcado el Excel como entrada variable de la ejecución, aunque su estructura pueda mantenerse.

## Tarea 2 – Ejecuta y guarda un prompt reutilizable

### Paso 1

Abre la aplicación Microsoft Copilot y entra en **Chat**.

### Paso 2

Adjunta **202620 - Elly Maersk.xlsx** a la conversación.

### Paso 3

Copia y ejecuta exactamente este prompt:

```text
Analiza únicamente el archivo adjunto `202620 - Elly Maersk.xlsx`. Este prompt contiene todas las reglas necesarias: no dependas de otros prompts, mensajes ni documentos.

Aplica estas reglas:
1. Construye `Ref_Time` según `Move Kind`: para `Load`, usa `Time Completed`; para `Discharge`, usa `Time of Discharge` e ignora `Time Completed`.
2. Para calcular ciclos, ordena los movimientos de cada grúa por `Ref_Time` ascendente y usa `Unit Nbr` para resolver empates.
3. Calcula cada ciclo como el tiempo entre dos movimientos consecutivos de la misma grúa. No calcules ciclos entre grúas distintas.
4. Excluye los ciclos superiores a 360 minutos de los promedios, pero inclúyelos en el conteo total y en el Top 30 de ciclos.
5. Distingue los hechos medibles de las interpretaciones y correlaciones; no presentes correlaciones como causas.
6. No inventes datos ni reglas, y señala cualquier limitación o dato ausente que impida aplicar estas reglas.

En esta ejecución no realices el análisis completo ni calcules resultados. Devuelve únicamente:
- una lista numerada que explique cómo aplicarías cada regla;
- los nombres exactos de las columnas necesarias para construir `Ref_Time` y calcular los ciclos;
- cualquier impedimento para aplicar las reglas con el archivo adjunto.
```

### Paso 4

Comprueba que la respuesta diferencia correctamente **Load** y **Discharge** y que no asigna los ciclos de más de 360 minutos a los promedios.

Si alguna de esas dos condiciones falla, no continúes con el guardado. Corrige la conversación hasta que ambas reglas aparezcan correctamente.

### Paso 5

Una vez que el prompt se haya ejecutado correctamente, pasa el cursor sobre **tu prompt** y selecciona la opción para **guardar el prompt** mediante el icono de marcador.

### Paso 6

Ponle este nombre si la experiencia te permite editar el título:

```text
Validación de reglas de entrada
```

### Resultado esperado

✅ El prompt se ha ejecutado con el Excel adjunto.

✅ La respuesta conserva las dos reglas de `Ref_Time` y la exclusión de ciclos > 360 minutos de los promedios.

✅ El prompt aparece entre tus prompts guardados.

## Tarea 3 – Recupera el prompt sin reescribirlo

### Paso 1

Abre la galería de prompts de Copilot y entra en la sección de **tus prompts guardados**.

### Paso 2

Localiza `Validación de reglas de entrada` y ábrelo.

### Paso 3

Confirma que el texto recuperado contiene las seis reglas del ejercicio.

### Paso 4

Inicia una nueva conversación y vuelve a usar el prompt guardado.

Si el Excel no está presente en el contexto de la nueva conversación, vuelve a adjuntar **202620 - Elly Maersk.xlsx** antes de ejecutarlo.

### Paso 5

Registra en la ficha de evidencia elegida:

- si el texto del prompt se recuperó correctamente;
- si el Excel tuvo que aportarse de nuevo;
- cualquier diferencia observada entre ambas ejecuciones.

### Resultado esperado

✅ Has reutilizado el prompt sin reescribir su contenido.

✅ Has comprobado de forma explícita qué se conserva y qué debes volver a aportar.

## Tarea 4 – Evalúa la programación antes de activarla

### Paso 1

Vuelve a la conversación donde ejecutaste correctamente el prompt.

### Paso 2

Busca la opción **Programar** o **Programar esto** asociada al prompt. Si tu experiencia ya utiliza el nuevo modelo de tareas, abre el área de **Tareas** o **Centro de tareas** y localiza **Programado**.

### Paso 3

Antes de guardar ninguna programación, responde en la ficha de evidencia elegida a estas cinco preguntas:

1. ¿Qué objetivo concreto se repetiría?
2. ¿Con qué frecuencia tendría sentido ejecutarlo?
3. ¿Qué Excel necesita cada ejecución?
4. ¿Qué debe ocurrir si el Excel no está disponible o no está actualizado?
5. ¿Quién revisará el resultado antes de usarlo?

### Paso 4

Aplica esta regla de decisión:

- **PROGRAMAR:** la ejecución puede acceder de forma fiable a la entrada necesaria, el resultado tiene revisor y existe criterio de parada.
- **CONDICIONAR:** la recurrencia sería útil, pero todavía falta resolver una dependencia, por ejemplo cómo garantizar el Excel correcto en cada ejecución.
- **DESCARTAR:** la ejecución no es realmente recurrente o programarla añade más riesgo que valor.

### Paso 5

Solo si tu entorno permite configurar la ejecución **sin perder la referencia necesaria al Excel**, crea una tarea programada con la frecuencia indicada por el docente y confirma que aparece en la sección de tareas programadas.

Si esa condición no se cumple, **no programes una tarea incompleta**. Registra `CONDICIONAR` y explica la dependencia pendiente.

### Resultado esperado

✅ Has tomado una decisión usando criterios explícitos, no porque la opción de programación exista.

✅ Si has creado una tarea programada, puedes localizarla en el área de tareas programadas.

✅ Si no la has creado, has documentado la dependencia que impide una ejecución fiable.

## Validación

### Comprobación 1 – Reutilización

**Resultado esperado**

Existe un prompt guardado denominado `Validación de reglas de entrada` y su contenido conserva las seis reglas indicadas.

**Método de verificación**

Ábrelo desde tus prompts guardados y compara su texto con el bloque de la Tarea 2.

### Comprobación 2 – Entrada variable

**Resultado esperado**

Tu evidencia indica si el Excel tuvo que aportarse otra vez al recuperar el prompt.

**Método de verificación**

Revisa la sección **Reutilización** de la ficha de evidencia elegida.

### Comprobación 3 – Decisión de programación

**Resultado esperado**

La decisión final es `PROGRAMAR`, `CONDICIONAR` o `DESCARTAR` y contiene una justificación basada en entrada, frecuencia, fallo, revisión y parada.

**Método de verificación**

Revisa la sección **Decisión de programación** del archivo de evidencia.

## Limpieza

1. Si has creado una tarea programada para el laboratorio, abre el área de tareas programadas.
2. Pausa o elimina la tarea para evitar futuras ejecuciones no deseadas.
3. Conserva el prompt guardado solo si el docente lo indica.
4. Confirma que no queda ninguna ejecución recurrente activa creada únicamente para este laboratorio.

## Puntos clave

- Guardar un prompt reutiliza la instrucción; no debes asumir que también conserva todas las entradas de una ejecución.
- Antes de programar un análisis, debes verificar la disponibilidad de sus datos, permisos y revisión.
- Una dependencia no resuelta convierte una automatización aparentemente útil en una ejecución frágil.
- `CONDICIONAR` es una decisión válida cuando el patrón es adecuado pero falta una condición operativa.
