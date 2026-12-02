# Lab 01 – Decidir qué delegar a Copilot en el análisis APM

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso a nuestro prompt inicial y al Excel **202620 - Elly Maersk.xlsx**. Se comparten por separado y no están en `/files`; si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

## Objetivos

- Clasificar cinco salidas reales del análisis APM como cálculo, interpretación o recomendación.
- Asignar supervisión humana según consecuencia y reversibilidad.
- Diseñar controles verificables antes de aceptar una salida de Copilot.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 35 min; base: estimación |
| Dificultad | Intermedia |
| Nivel | 200 |
| Prerrequisitos | Demo de respuesta convincente frente a evidencia |
| Entorno | Editor Markdown, Excel y Copilot si está disponible |
| Materiales iniciales | Nuestro prompt inicial y **202620 - Elly Maersk.xlsx** (materiales compartidos); [matriz-decision.md](../files/matriz-decision.md) |

## Escenario

El equipo quiere reutilizar Copilot para analizar el Excel operativo del buque. El prompt pide cálculos, interpretación de patrones y acciones sugeridas. Antes de mejorar el prompt, debes separar lo que puede automatizarse de lo que exige contraste o aprobación humana.

## Task 1 – Localizar cinco decisiones del caso

### Step 1
Abre el prompt inicial en un editor. Usa Buscar (`Ctrl+F`) para localizar `Ref_Time`, `360`, `CMPH`, `correlaciones` y `acciones`. Abre también la [matriz-decision.md](../files/matriz-decision.md) y deja ambos archivos lado a lado.

Ahora vuelve a `prompt inicial` y localiza las reglas de `Ref_Time`, ciclos >360 min, `CMPH`, correlaciones/posibles causas y acciones sugeridas.

### Step 2
En la [matriz-decision.md](../files/matriz-decision.md), clasifica cada salida como **cálculo verificable**, **interpretación/correlación** o **recomendación/acción**. Añade la consecuencia concreta de equivocarse.

### Step 3
Abre `202620 - Elly Maersk.xlsx` en Excel y entra en la hoja `Listado`.

1. Activa el filtro en los encabezados si no está activo.
2. En `Unit Nbr`, filtra `FANU3408292`.
3. Anota `Move Kind` y `Time Completed`.
4. Quita el filtro y filtra `HAMU2763310`.
5. Anota `Move Kind`, `Time Completed` y `Time of Discharge`.
6. Contrasta cada registro con la regla de `Ref_Time` en nuestro `prompt inicial`.

Si una columna no existe con ese nombre, no sustituyas por otra: registra la incidencia.

En el Excel localiza `FANU3408292` y `HAMU2763310`. Anota `Move Kind` y el campo temporal que la regla obliga a usar.

### Expected Outcome
✅ Cinco decisiones clasificadas y dos registros reales vinculados a la regla temporal correcta.

## Task 2 – Asignar supervisión y control

### Step 1
Vuelve a la [matriz-decision.md](../files/matriz-decision.md). Para cada fila, completa primero **Consecuencia si falla** y **Justificación**. Después selecciona en **Supervisión** exactamente uno: `in-the-loop`, `on-the-loop` u `out-of-the-loop`.

Para cada decisión, selecciona **in-the-loop**, **on-the-loop** u **out-of-the-loop**, justificándolo por impacto y reversibilidad.

### Step 2
Define un control observable: muestra independiente de `Ref_Time`; recálculo de ciclos; reconciliación de `CMPH`; etiquetado de correlaciones; aprobación antes de actuar.

### Expected Outcome
✅ Cada decisión tiene supervisión, justificación y un control que podría comprobarse.

## Task 3 – Diseñar tres pruebas antes de ejecutar

### Step 1
En la [matriz-decision.md](../files/matriz-decision.md), baja hasta **Diseño de validación**. Completa las filas `Ref_Time`, `Ciclo por grúa` y `CMPH` en este orden: **Entrada → Esperado conceptual → Método de contraste → Evidencia → Revisión → Estado**. No empieces por el Estado.

Completa el bloque **Diseño de validación** para `Ref_Time`, ciclo por grúa y `CMPH`: entrada, resultado esperado conceptual, método de contraste, evidencia y revisión.

### Step 2
Para `FANU3408292`, define PASS si `Ref_Time` procede de `Time Completed`. Para `HAMU2763310`, define PASS si procede de `Time of Discharge`.

### Step 3
Para ciclo y `CMPH`, registra **NO EVALUABLE** mientras no exista referencia independiente ejecutada.

### Expected Outcome
✅ Tres planes de prueba separan cálculo, evidencia, estado y revisión.

## Task 4 – Trazar la frontera hecho → interpretación → acción

### Step 1
Si Copilot está disponible, abre un chat nuevo. Añade únicamente los archivos que el entorno permita y copia este prompt:

```text
Usando exclusivamente los materiales proporcionados, explica qué verificarías antes de afirmar que una grúa tiene peor rendimiento. Separa: (1) datos o cálculos necesarios, (2) patrones observados, (3) posibles causas que deben tratarse como correlaciones y (4) decisiones que requieren revisión humana. No inventes resultados numéricos.
```

Guarda los fragmentos necesarios en la [matriz-decision.md](../files/matriz-decision.md).

Si Copilot está disponible, usa solo los archivos autorizados y pregunta qué habría que verificar antes de afirmar que una grúa tiene peor rendimiento. Exige separar datos/cálculos, patrones, posibles causas y acciones.

### Step 2
Registra un ejemplo que aceptarías como hecho, uno como interpretación y uno que requeriría aprobación humana. Si no se ejecuta, marca la prueba NO EVALUABLE.

### Expected Outcome
✅ La matriz diferencia evidencia, interpretación y decisión operativa sin presentar causalidad no demostrada.

## Validation

### Validation Check 1
**Expected Result:** cinco decisiones con tipo, impacto, supervisión y control.

**Verification Method:** comprobar trazabilidad contra las reglas del `prompt inicial`.

### Validation Check 2
**Expected Result:** `FANU3408292` usa `Time Completed`; `HAMU2763310` usa `Time of Discharge`.

**Verification Method:** contrastar ambos contenedores en la hoja `Listado` y la regla de `Ref_Time`.

### Validation Check 3
**Expected Result:** ninguna recomendación o posible causa figura como hecho causal o acción automática.

**Verification Method:** revisar la última sección de la matriz y la justificación de supervisión.

## Key Takeaways

- Separar cálculo, interpretación y acción cambia el control necesario.
- Una salida confiable necesita una prueba definida antes de ejecutar.
- La supervisión se decide por consecuencias, no por fluidez de la respuesta.
- `NO EVALUABLE` es preferible a inventar evidencia.
