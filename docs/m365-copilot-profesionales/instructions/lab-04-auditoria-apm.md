# Laboratorio 04 – Auditar reglas del APM Prompt

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y al prompt maestro **APM Prompt.md**, que se utilizarán en los labs APM. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

## Objetivos

Al finalizar este laboratorio, podrás:

- Convertir instrucciones en requisitos trazables.
- Relacionar reglas con columnas y casos de prueba.
- Detectar dependencias, ambigüedades y ausencia de evidencia.

## Información del laboratorio

!!! info "Información del laboratorio"
    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 30 minutos (estimación) |
    | Dificultad | Intermedia |
    | Nivel de audiencia | 200 |
    | Requisitos previos | Haber completado el laboratorio de mejora de prompt breve |
    | Entorno | Editor de texto; APM Prompt y Excel original |

## Escenario

Antes de modificar el APM Prompt, necesitas saber qué reglas dependen del Excel y cómo podrían comprobarse. Auditarás cuatro requisitos sin ejecutar todavía todo el análisis.

## Información del entorno

!!! info "Información del entorno"
    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Usa la cuenta asignada para el curso |
    | Herramientas y versiones | Experiencia de Microsoft 365 Copilot disponible en el entorno del curso; interfaz exacta por confirmar |
    | Materiales iniciales | **APM Prompt.md** y **202620 - Elly Maersk.xlsx** (materiales compartidos; consulta la nota de acceso), y [matriz-auditoria-apm.md](../files/matriz-auditoria-apm.md) |

## Tarea 1 – Trazar cuatro requisitos

### Paso 1

Abre **APM Prompt.md**, **202620 - Elly Maersk.xlsx** y [matriz-auditoria-apm.md](../files/matriz-auditoria-apm.md).
### Paso 2

Documenta APM-001 (fuente e integridad), APM-003 (formato de fecha), APM-005 (Ref_Time Load) y APM-006 (Ref_Time Discharge).
### Paso 3

Para cada requisito registra: texto literal o resumen fiel, columnas implicadas, transformación, caso de prueba, evidencia necesaria y riesgo si falla.
### Resultado esperado

✅ Las cuatro filas están completas.
✅ Cada regla está vinculada a columnas reales del Excel.
## Tarea 2 – Comprobar casos de referencia

### Paso 1

En la hoja **Listado**, localiza el contenedor `FANU3408292` (Load/carga) y el contenedor `HAMU2763310` (Discharge/descarga).
### Paso 2

Para Load/carga, comprueba que la fuente temporal esperada es **Time Completed**. Para Discharge/descarga, comprueba que la fuente esperada es **Time of Discharge**, sin usar **Time Completed** como Ref_Time.
### Paso 3

Registra los valores observados, pero no marques como APROBADO (PASS) ningún cálculo que no hayas ejecutado.
### Resultado esperado

✅ La matriz contiene un caso Load y un caso Discharge con fila identificada.
✅ La fuente temporal coincide con la regla documentada.

## Validación

### Comprobación 1

**Resultado esperado**

Casos de referencia correctos.

**Método de verificación**

Para `FANU3408292`, la fila muestra Move Kind=Load y Time Completed=`26-May-16 0233`. Para `HAMU2763310`, muestra Move Kind=Discharge y Time of Discharge=`26-May-15 1510`.
### Comprobación 2

**Resultado esperado**

Estados coherentes.

**Método de verificación**

APROBADO (PASS) solo se asigna cuando coinciden la regla, el dato y la observación; la ausencia de datos o de ejecución se registra como NO EVALUABLE.

## Ideas clave

Al completar este laboratorio, podrás:

- Trazar una instrucción hasta su dato.
- Diseñar casos normales y límite.
- Distinguir auditoría documental de ejecución validada.
