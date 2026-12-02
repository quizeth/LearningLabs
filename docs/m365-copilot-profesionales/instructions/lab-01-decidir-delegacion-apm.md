# Laboratorio 01 – Decidir qué delegar a Copilot en el análisis APM

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y al prompt maestro **APM Prompt.md**. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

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
| Prerrequisitos | Demostración sobre respuestas convincentes frente a evidencias |
| Entorno | Editor Markdown, Excel y Copilot si está disponible |
| Materiales iniciales | **APM Prompt.md** y **202620 - Elly Maersk.xlsx** (materiales compartidos); [matriz-decision.md](../files/matriz-decision.md) |

## Escenario

El equipo quiere reutilizar Copilot para analizar el Excel operativo del buque. El prompt pide cálculos, interpretación de patrones y acciones sugeridas. Antes de mejorar el prompt, debes separar lo que puede automatizarse de lo que exige contraste o aprobación humana.

## Tarea 1 – Localizar cinco decisiones del caso

### Paso 1
Abre **APM Prompt.md** en un editor. Usa Buscar (`Ctrl+F`) para localizar `Ref_Time`, `360`, `CMPH`, `correlaciones` y `acciones`. Abre también la [matriz-decision.md](../files/matriz-decision.md) y deja ambos archivos lado a lado.

### Paso 2
En la matriz, clasifica cada salida como **cálculo verificable**, **interpretación/correlación** o **recomendación/acción**. Añade la consecuencia concreta de equivocarse.

### Paso 3
Abre **202620 - Elly Maersk.xlsx** en Excel y entra en la hoja `Listado`.

1. Activa el filtro en los encabezados si no está activo.
2. En `Unit Nbr`, filtra `FANU3408292`.
3. Anota `Move Kind` y `Time Completed`.
4. Quita el filtro y filtra `HAMU2763310`.
5. Anota `Move Kind`, `Time Completed` y `Time of Discharge`.
6. Contrasta cada registro con la regla de `Ref_Time` en **APM Prompt.md**.

Si una columna no existe con ese nombre, no sustituyas por otra: registra la incidencia.

### Resultado esperado
✅ Cinco decisiones clasificadas y dos registros reales vinculados a la regla temporal correcta.

## Tarea 2 – Asignar supervisión y control

### Paso 1
Vuelve a la [matriz de decisión](../files/matriz-decision.md). Para cada fila, completa primero **Consecuencia si falla** y **Justificación**. Después selecciona en **Supervisión** exactamente una modalidad: `in-the-loop`, `on-the-loop` u `out-of-the-loop`.

### Paso 2
Define un control observable: muestra independiente de `Ref_Time`; recálculo de ciclos; reconciliación de `CMPH`; etiquetado de correlaciones; aprobación antes de actuar.

### Resultado esperado
✅ Cada decisión tiene supervisión, justificación y un control que podría comprobarse.

## Tarea 3 – Diseñar tres pruebas antes de ejecutar

### Paso 1
En la [matriz de decisión](../files/matriz-decision.md), baja hasta **Diseño de validación**. Completa las filas `Ref_Time`, `Ciclo por grúa` y `CMPH` en este orden: **Entrada → Esperado conceptual → Método de contraste → Evidencia → Revisión → Estado**. No empieces por el estado.

### Paso 2
Para `FANU3408292`, define APROBADO (PASS) si `Ref_Time` procede de `Time Completed`. Para `HAMU2763310`, define APROBADO (PASS) si procede de `Time of Discharge`.

### Paso 3
Para ciclo y `CMPH`, registra **NO EVALUABLE** mientras no exista referencia independiente ejecutada.

### Resultado esperado
✅ Tres planes de prueba separan cálculo, evidencia, estado y revisión.

## Tarea 4 – Trazar la frontera hecho → interpretación → acción

### Paso 1
Si Copilot está disponible, abre un chat nuevo. Añade únicamente los archivos que el entorno permita y copia este prompt:

```text
Usando exclusivamente los materiales proporcionados, explica qué verificarías antes de afirmar que una grúa tiene peor rendimiento. Separa: (1) datos o cálculos necesarios, (2) patrones observados, (3) posibles causas que deben tratarse como correlaciones y (4) decisiones que requieren revisión humana. No inventes resultados numéricos.
```

Guarda los fragmentos necesarios en la [matriz de decisión](../files/matriz-decision.md). Usa solo los archivos autorizados y exige separar datos/cálculos, patrones, posibles causas y acciones.

### Paso 2
Registra un ejemplo que aceptarías como hecho, uno como interpretación y uno que requeriría aprobación humana. Si no se ejecuta, marca la prueba NO EVALUABLE.

### Resultado esperado
✅ La matriz diferencia evidencia, interpretación y decisión operativa sin presentar causalidad no demostrada.

## Validación

### Comprobación 1
**Resultado esperado:** cinco decisiones APM con tipo, impacto, supervisión y control.

**Método de verificación:** comprobar trazabilidad contra las reglas de **APM Prompt.md**.

### Comprobación 2
**Resultado esperado:** `FANU3408292` usa `Time Completed`; `HAMU2763310` usa `Time of Discharge`.

**Método de verificación:** contrastar ambos contenedores en la hoja `Listado` y la regla de `Ref_Time`.

### Comprobación 3
**Resultado esperado:** ninguna recomendación o posible causa figura como hecho causal o acción automática.

**Método de verificación:** revisar la última sección de la matriz y la justificación de supervisión.

## Ideas clave

- Separar cálculo, interpretación y acción cambia el control necesario.
- Una salida confiable necesita una prueba definida antes de ejecutar.
- La supervisión se decide por consecuencias, no por fluidez de la respuesta.
- `NO EVALUABLE` es preferible a inventar evidencia.
