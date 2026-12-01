# Laboratorio 05 – Refactorizar reglas APM sin cambiar su significado

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y al prompt maestro **APM Prompt.md**, que se utilizarán en los laboratorios APM. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

## Objetivos

Al finalizar este laboratorio, podrás:

- Separar entradas, transformación, cálculo, validación y salida.
- Demostrar equivalencia para ordenación y ciclos.
- Preparar casos de regresión para M4.

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 30 minutos (estimación) |
    | Dificultad | Intermedia |
    | Nivel de audiencia | 200 |
    | Requisitos previos | Haber completado la auditoría APM |
    | Entorno | Editor de texto; APM Prompt y Excel original |

## Escenario

El APM Prompt mezcla reglas de negocio, decisiones técnicas, formato y entregables. Debes reorganizar una sección para que pueda probarse y mantenerse sin cambiar las reglas operativas.

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Usa la cuenta asignada para el curso |
    | Herramientas y versiones | Experiencia de Microsoft 365 Copilot disponible en el entorno del curso; interfaz exacta por confirmar |
    | Materiales iniciales | **APM Prompt.md** y **202620 - Elly Maersk.xlsx** (materiales compartidos; consulta la nota de acceso), y [plantilla-equivalencia-apm.md](../files/plantilla-equivalencia-apm.md) |

## Tarea 1 – Modularizar

### Paso 1

Abre **APM Prompt.md** y [plantilla-equivalencia-apm.md](../files/plantilla-equivalencia-apm.md).
### Paso 2

Refactoriza únicamente las reglas de ordenación y ciclo en cinco bloques: **Entradas**, **Ordenación**, **Cálculo**, **Validación** y **Salida**.
### Paso 3

Conserva literalmente estas condiciones: ordenar por Crane CHE Name, Ref_Time y Unit Nbr; calcular ciclo solo respecto al movimiento anterior de la misma grúa; conservar Cycle_min_raw, Cycle_min y Cycle_min_for_avg.
### Resultado esperado

✅ La sección revisada tiene cinco bloques.
✅ No se ha alterado el orden de claves ni la frontera entre grúas.
## Tarea 2 – Demostrar equivalencia

### Paso 1

Completa APM-008, APM-010 y APM-011 en la plantilla de equivalencia.
### Paso 2

Define un caso normal, un caso de cambio de grúa y un caso de ciclo superior a 360 minutos.
### Paso 3

Para cada caso, indica qué debe conservarse y qué estado usarás si no se ejecuta.
### Resultado esperado

✅ La tabla vincula regla original, regla revisada y prueba.
✅ Los tres casos de regresión están definidos sin inventar resultados.

## Validación

### Comprobación 1

**Resultado esperado**

Equivalencia semántica.

**Método de verificación**

Comprueba que APM-008 mantiene las tres claves en el mismo orden; APM-010 usa movimientos consecutivos; APM-011 bloquea ciclos entre grúas.
### Comprobación 2

**Resultado esperado**

Pruebas preparadas.

**Método de verificación**

Cada caso especifica entrada, resultado esperado conceptual, evidencia y estado; los valores no calculados quedan NO EVALUABLE.

## Ideas clave

Al completar este laboratorio, podrás:

- Modularizar sin cambiar reglas.
- Documentar equivalencia.
- Preparar regresiones antes de modificar instrucciones.
