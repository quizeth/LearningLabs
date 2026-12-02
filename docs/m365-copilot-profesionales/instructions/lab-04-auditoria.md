# Laboratorio 04 – Auditar reglas críticas de nuestro prompt inicial

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y a nuestro prompt inicial. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

## Objetivos

- Convertir las reglas de nuestro prompt inicial en requisitos trazables.
- Vincular cada requisito a columnas y registros concretos del Excel.
- Diseñar pruebas positivas y negativas antes de modificar el prompt.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 35 min; base: estimación |
| Dificultad | Intermedia |
| Nivel | 200 |
| Prerrequisitos | Haber completado el laboratorio sobre prompts verificables |
| Entorno | Editor y Excel |
| Materiales iniciales | Nuestro prompt inicial y **202620 - Elly Maersk.xlsx** (materiales compartidos); [matriz-auditoria.md](../files/matriz-auditoria.md) |

## Escenario

Antes de refactorizar un prompt largo necesitas saber qué reglas no pueden cambiar. Auditarás cuatro requisitos que condicionan las transformaciones posteriores.

## Tarea 1 – Crear trazabilidad para cuatro reglas

### Paso 1
Abre la [matriz de auditoría](../files/matriz-auditoria.md) y nuestro prompt inicial. Completa una fila cada vez. Orden obligatorio: **Regla → Columnas → Transformación → Entrada de prueba → Esperado → Evidencia → Riesgo → Estado**. En Excel, copia los nombres de columnas exactamente como aparecen.

Documenta R-001 (fuente única e integridad), R-003 (formato de fecha), R-005 (`Ref_Time` Load) y R-006 (`Ref_Time` Discharge).

### Paso 2
Para cada requisito registra: regla fiel, columnas implicadas, transformación, dato de entrada, resultado esperado y riesgo si falla.

### Resultado esperado
✅ Cuatro requisitos tienen una cadena regla → dato → transformación → esperado.

## Tarea 2 – Inspeccionar datos reales

### Paso 1
Abre el Excel, hoja `Listado`. Filtra `Unit Nbr = FANU3408292`. Copia en R-005 `Unit Nbr`, `Move Kind` y `Time Completed`. Quita el filtro antes de continuar.

### Paso 2
Filtra `Unit Nbr = HAMU2763310`. Copia en R-006 `Move Kind`, `Time Completed` y `Time of Discharge`. Conserva ambos tiempos en la evidencia; la prueba debe demostrar cuál se ignora.

### Paso 3
Registra qué campo debe producir `Ref_Time` en cada caso y el formato final esperado `DD-MMM-YY HH:MM`.

### Resultado esperado
✅ La matriz contiene un caso Load y un caso Discharge que discriminan correctamente la fuente temporal.

## Tarea 3 – Diseñar pruebas negativas

### Paso 1
En **Pruebas negativas**, empieza por `Discharge con ambos tiempos`. Escribe la regla que resuelve el conflicto y el esperado: `Ref_Time` usa `Time of Discharge`; `Time Completed` no participa.

### Paso 2
Define un caso de dato temporal ausente. No inventes el comportamiento: documenta el resultado esperado como **error/limitación a gestionar** y marca la ejecución **POR CONFIRMAR**.

### Paso 3
Para R-001, especifica qué comprobarías antes de afirmar que el Excel está íntegro. No reduzcas la integridad a “el archivo abre”.

### Resultado esperado
✅ Existen pruebas positivas y negativas que pueden ejecutarse en M4 sin reinterpretar la regla.

## Tarea 4 – Revisar auditabilidad

### Paso 1
Entrega la matriz a otra persona sin explicación verbal. La persona debe poder decir, leyendo una fila: qué dato usar, qué transformación aplicar y qué esperado buscar. Marca cualquier celda que requiera una aclaración oral y reescríbela.

### Resultado esperado
✅ La matriz puede utilizarse como especificación de prueba por otra persona.

## Validación

### Comprobación 1
**Resultado esperado:** cuatro reglas auditadas y vinculadas a datos.

**Método de verificación:** comprobar R-001/003/005/006 con nuestro prompt inicial y las columnas reales.

### Comprobación 2
**Resultado esperado:** para `FANU3408292`, el tiempo esperado es `26-May-16 02:33`; para `HAMU2763310`, `26-May-15 15:10`.

**Método de verificación:** aplicar literalmente la regla de selección de fuente y conversión del formato.

### Comprobación 3
**Resultado esperado:** las pruebas negativas no inventan comportamientos no definidos.

**Método de verificación:** comprobar que los vacíos de especificación estén marcados POR CONFIRMAR o NO EVALUABLE.

## Ideas clave

- Auditar significa convertir texto en comportamiento comprobable.
- Un buen caso de prueba distingue entre reglas similares.
- Los datos reales revelan ambigüedades que el prompt por sí solo no muestra.
- Los huecos deben registrarse, no completarse por intuición.
