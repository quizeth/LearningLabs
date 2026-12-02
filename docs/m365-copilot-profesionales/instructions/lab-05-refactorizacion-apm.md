# Laboratorio 05 – Refactorizar el APM Prompt con equivalencia y regresión

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y al prompt maestro **APM Prompt.md**. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

## Objetivos

- Reorganizar reglas complejas sin cambiar su semántica operativa.
- Demostrar equivalencia mediante una matriz de reglas y pruebas.
- Preparar regresiones sobre ordenación, ciclos y exclusiones para el Día 2.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 40 min; base: estimación |
| Dificultad | Intermedia |
| Nivel | 200 |
| Prerrequisitos | Haber completado la auditoría APM |
| Entorno | Editor y Excel |
| Materiales iniciales | **APM Prompt.md** y **202620 - Elly Maersk.xlsx** (materiales compartidos); [plantilla-equivalencia-apm.md](../files/plantilla-equivalencia-apm.md) y [matriz-auditoria-apm.md](../files/matriz-auditoria-apm.md) |

## Escenario

El prompt actual agrupa rol, reglas, transformaciones, métricas y entregables en un único bloque. Necesitas una versión mantenible, pero una redacción más limpia no sirve si cambia el comportamiento. Refactorizarás solo la parte de ordenación y ciclos y demostrarás equivalencia.

## Tarea 1 – Extraer invariantes

### Paso 1
Abre **APM Prompt.md** y la [plantilla de equivalencia](../files/plantilla-equivalencia-apm.md). Busca `Crane CHE Name`, `Cycle_min_raw`, `Cycle_min_for_avg` y `360`. Completa primero **Invariantes**. No escribas la versión modular hasta haber documentado las condiciones originales.

### Paso 2
Copia esas invariantes en la plantilla y etiqueta cada una con un ID local APM-008/010/011/012 para esta práctica.

### Resultado esperado
✅ La plantilla contiene las condiciones que la refactorización no puede alterar.

## Tarea 2 – Modularizar sin cambiar reglas

### Paso 1
En **Sección modular revisada**, escribe solo dentro de estos cinco encabezados:

- **Entradas**: columnas requeridas.
- **Ordenación**: claves y precedencia.
- **Cálculo**: ciclo y derivados.
- **Validación**: frontera de grúa y regla >360.
- **Salida**: campos que deben conservarse.

No borres la tabla de invariantes mientras reescribes.

### Paso 2
Mantén la precedencia exacta de las claves y la frontera entre grúas. No añadas nuevas reglas ni simplifiques `Cycle_min_for_avg`.

### Resultado esperado
✅ Existe una sección modular que conserva todas las invariantes identificadas.

## Tarea 3 – Diseñar tres regresiones

### Paso 1
En **Regresiones**, empieza por `Movimiento normal`. Describe dos movimientos consecutivos de la misma grúa e identifica los dos `Ref_Time`. Escribe que el resultado esperado conceptual es la diferencia temporal y deja el valor numérico como NO EVALUABLE hasta ejecutarlo.

### Paso 2
Cambio de grúa: el primer movimiento de una nueva grúa no debe heredar el movimiento anterior de otra grúa.

### Paso 3
Ciclo >360 min: debe permanecer en conteo total y Top 30, pero no en `Cycle_min_for_avg`.

### Resultado esperado
✅ Tres regresiones indican entrada, regla, esperado conceptual y evidencia necesaria.

## Tarea 4 – Revisar equivalencia

### Paso 1
En **Equivalencia** de la plantilla, trabaja una fila cada vez. Copia la condición original, localiza su equivalente en la nueva versión y explica en **Evidencia de equivalencia** qué comportamiento permanece igual. Solo después asigna APROBADO (PASS), FALLIDO (FAIL) o NO EVALUABLE.

### Paso 2
Si Copilot está disponible, pídele que señale diferencias semánticas entre ambas versiones, pero utiliza la plantilla como criterio final, no la opinión del modelo.

### Paso 3
Registra como FALLIDO (FAIL) cualquier diferencia que pudiera alterar cálculos futuros y corrige la sección revisada.

### Resultado esperado
✅ Cada invariante tiene evidencia de equivalencia o un estado explícito; no se confía en similitud textual.

## Validación

### Comprobación 1
**Resultado esperado:** la versión revisada mantiene el orden `Crane CHE Name` → `Ref_Time` → `Unit Nbr`.

**Método de verificación:** localizar las tres claves en el bloque Ordenación y comprobar su precedencia.

### Comprobación 2
**Resultado esperado:** no hay ciclos entre grúas y los valores >360 no se incluyen en los promedios.

**Método de verificación:** comprobar las regresiones de cambio de grúa y exclusión.

### Comprobación 3
**Resultado esperado:** se conservan `Cycle_min_raw`, `Cycle_min` y `Cycle_min_for_avg`.

**Método de verificación:** revisar los bloques Cálculo y Salida y la matriz de equivalencia.

## Ideas clave

- Refactorizar reglas exige demostrar equivalencia, no solo mejorar redacción.
- Las invariantes convierten un prompt largo en una especificación mantenible.
- Los casos de regresión protegen contra cambios silenciosos.
- En el Día 2 se podrán ejecutar estas pruebas en lugar de volver a diseñarlas.
