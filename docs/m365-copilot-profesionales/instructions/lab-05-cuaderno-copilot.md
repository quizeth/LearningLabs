# Lab 05 – Trabajar con fuentes en Cuadernos de Copilot

## Objetivos

Al finalizar este laboratorio, podrás:

- Crear un Cuaderno de Copilot y añadir referencias de OneDrive.
- Configurar instrucciones personalizadas para delimitar las fuentes y evitar inferencias.
- Generar un mapa mental a partir del Excel compartido de los laboratorios anteriores.
- Actualizar un Excel en OneDrive y comprobar qué versión utiliza Copilot.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 45 minutos |
| Entorno | Microsoft 365 Copilot, Cuadernos, OneDrive y Excel para la Web |
| Materiales iniciales | [Seguimiento_operativo_demo.xlsx](../files/lab-05-cuaderno/Seguimiento_operativo_demo.xlsx), [guía de seguimiento operativo (.txt)](../files/lab-05-cuaderno/guia-seguimiento-operativo.txt) y **202620 - Elly Maersk.xlsx** (compartido en los laboratorios anteriores) |

## Escenario

Usarás el Excel compartido **202620 - Elly Maersk.xlsx**, conocido de los laboratorios anteriores, para crear contenido en un Cuaderno. También añadirás un Excel de práctica y una guía de campos; estos dos materiales permiten comprobar, en un ejercicio independiente, cómo se actualiza una fuente de OneDrive.

!!! warning "Acceso al Excel compartido"
    **202620 - Elly Maersk.xlsx** se comparte por separado y no está entre las descargas del curso. Si no tienes acceso al mismo archivo que usaste en los laboratorios anteriores, avisa a la persona instructora o a un compañero.

## Tarea 1 – Preparar los archivos en OneDrive

### Paso 1

Descarga [Seguimiento_operativo_demo.xlsx](../files/lab-05-cuaderno/Seguimiento_operativo_demo.xlsx) y [la guía de seguimiento operativo (.txt)](../files/lab-05-cuaderno/guia-seguimiento-operativo.txt). Abre el Excel y comprueba que contiene estas hojas:

- `Seguimiento`
- `Datos_modificados`
- `LEEME`

### Paso 2

Localiza **202620 - Elly Maersk.xlsx**, el mismo archivo compartido que usaste en los laboratorios anteriores. No descargues una copia distinta ni cambies su ubicación. Si no lo encuentras, pide acceso antes de continuar.

### Paso 3

En OneDrive, crea una carpeta llamada `Lab 05 - Fuentes en Cuadernos de Copilot` y carga en ella los dos archivos. Conserva sus nombres.

No copies a esta carpeta **202620 - Elly Maersk.xlsx**; se agregará al Cuaderno desde su ubicación compartida original, a menos que no tengas acceso a esta.

### Paso 4

Abre `Seguimiento_operativo_demo.xlsx` desde OneDrive con Excel para la Web y selecciona la hoja `Seguimiento`.

Comprueba estos marcadores iniciales:

- `OP-001` tiene estado `En curso` y bloqueo `Esperando confirmación del transportista`.
- `OP-005` tiene prioridad `Alta` y estado `En curso`.
- No existe ningún registro con ID `OP-009`.

!!! tip "Consejo"
    Los marcadores identifican la versión de la hoja `Seguimiento`. No uses la hoja `Datos_modificados` para responder sobre el estado actual.

### Resultado esperado

✅ El Excel de práctica y el archivo de texto están en la carpeta del laboratorio en OneDrive. También tienes acceso al Excel compartido de los laboratorios anteriores.

✅ La hoja `Seguimiento` contiene ocho registros y conserva los marcadores iniciales.

## Tarea 2 – Crear un Cuaderno y añadir las fuentes

### Paso 1

Abre Microsoft 365 Copilot y entra en **Cuadernos**. Si tu experiencia muestra **Áreas de trabajo**, abre esa opción equivalente.

### Paso 2

Crea un Cuaderno llamado:

```text
Seguimiento operativo
```

### Paso 3

En el Cuaderno, selecciona **Agregar referencias** o la opción equivalente para añadir archivos. Selecciona desde la carpeta de OneDrive del laboratorio:

1. `Seguimiento_operativo_demo.xlsx`
2. `guia-seguimiento-operativo.txt`

Después, agrega **202620 - Elly Maersk.xlsx** desde su ubicación compartida original. No agregues una copia local ni un duplicado.

### Paso 4

Comprueba que las tres fuentes aparecen como referencias del Cuaderno y que cada una corresponde a su ubicación correcta: los materiales de práctica en la carpeta de Lab 05 y el Excel de Elly Maersk en su ubicación compartida.

### Resultado esperado

✅ Existe el Cuaderno `Seguimiento operativo`.

✅ El Cuaderno incluye los dos Excel y la guía de campos en formato `.txt`.

## Tarea 3 – Configurar instrucciones personalizadas

### Paso 1

Abre las opciones del Cuaderno y selecciona **Instrucciones**.

### Paso 2

Añade estas instrucciones:

```text
Usa únicamente las referencias de este Cuaderno y no mezcles la información de los dos Excel.

- Para el contenido sobre el caso Elly Maersk, consulta 202620 - Elly Maersk.xlsx, hoja Listado.
- Para comprobar la actualización de la práctica, consulta Seguimiento_operativo_demo.xlsx, hoja Seguimiento.
- No uses las hojas Datos_modificados ni LEEME como fuente del estado actual de la práctica.
- Usa guia-seguimiento-operativo.txt solo para interpretar los nombres de campos de Seguimiento_operativo_demo.xlsx; no la uses para inferir valores de registros.
- Distingue los datos observados de cualquier interpretación. No inventes valores, relaciones ni causas.
- Cuando generes el mapa mental de este laboratorio, usa solo la hoja Listado de 202620 - Elly Maersk.xlsx e identifica las unidades indicadas en la petición.
- Si una respuesta no se puede fundamentar en estas fuentes, indícalo expresamente.
```

### Paso 3

Guarda las instrucciones y vuelve a abrirlas para comprobar que se conservaron.

### Resultado esperado

✅ Las instrucciones personalizadas distinguen el uso de cada Excel y limitan la guía `.txt` a explicar los campos.

## Tarea 4 – Generar un mapa mental del contenido

### Paso 1

En el Cuaderno, selecciona **Crear contenido** y elige **Mapa mental**. Si esa opción no aparece en tu experiencia, pide a Copilot que genere el mapa mental directamente desde el Cuaderno.

### Paso 2

Usa este prompt:

```text
Crea un mapa mental basado en la hoja Listado del archivo 202620 - Elly Maersk.xlsx.

- Nodo central: Registros operativos del buque Elly Maersk.
- Incluye ramas para las unidades FANU3408292 y HAMU2763310.
- Para cada unidad, muestra únicamente los valores disponibles de Unit Nbr, Move Kind, Time Completed y Time of Discharge.
- No consultes Seguimiento_operativo_demo.xlsx ni la guía de campos para completar el mapa.
- No inventes datos, relaciones causales ni recomendaciones. Si una unidad o un campo no aparece en Listado, indícalo.
```

### Paso 3

Revisa el mapa mental contra las filas correspondientes de la hoja `Listado` del Excel **202620 - Elly Maersk.xlsx**. Corrige cualquier dato que no esté respaldado y conserva el mapa en el Cuaderno.

### Resultado esperado

✅ El mapa mental representa los datos de las dos unidades indicadas en la hoja `Listado` y no mezcla información del Excel de práctica.

✅ Los valores de `Unit Nbr`, `Move Kind`, `Time Completed` y `Time of Discharge` se pueden contrastar con el Excel.

## Tarea 5 – Comprobar el estado inicial del Excel

### Paso 1

En el Cuaderno, envía este prompt:

```text
Usa únicamente la hoja Seguimiento del archivo Seguimiento_operativo_demo.xlsx.

1. Indica el estado y el bloqueo de OP-001.
2. Indica la prioridad y el estado de OP-005.
3. Confirma si existe el registro OP-009.
4. Termina con una línea: VERSION DETECTADA = INICIAL, MODIFICADA o NO CONCLUYENTE.

Clasifica la versión como INICIAL solo si OP-001 está En curso y tiene el bloqueo Esperando confirmación del transportista, OP-005 tiene prioridad Alta y estado En curso, y OP-009 no existe.
Clasifícala como MODIFICADA solo si OP-001 está Resuelta y tiene el bloqueo Sin bloqueo, OP-005 tiene prioridad Media y estado Resuelta, y OP-009 existe con prioridad Alta, centro Algeciras e incidencia Cambio de atraque de última hora.
Si los datos no encajan completamente con una versión, responde VERSION DETECTADA = NO CONCLUYENTE.
No uses información de otras hojas.
```

### Paso 2

Si no coincide con los marcadores iniciales, revisa las referencias del Cuaderno y repite la consulta antes de modificar el archivo.

### Resultado esperado

✅ La línea base identifica `OP-001` como `En curso`, `OP-005` como `Alta / En curso` y `OP-009` como inexistente.

✅ Copilot clasifica la versión como `INICIAL`.

## Tarea 6 – Actualizar el mismo archivo en OneDrive

### Paso 1

En Excel para la Web, abre la hoja `Datos_modificados` y copia el rango `A4:K12`.

### Paso 2

Ve a la hoja `Seguimiento`, selecciona `A4` y pega los datos. El rango contiene los nueve registros y no incluye los encabezados de la fila 3.

### Paso 3

Comprueba estos marcadores modificados:

- `OP-001` tiene estado `Resuelta` y bloqueo `Sin bloqueo`.
- `OP-005` tiene prioridad `Media` y estado `Resuelta`.
- `OP-008` tiene estado `En curso`.
- `OP-009` existe con prioridad `Alta`, centro `Algeciras` e incidencia `Cambio de atraque de última hora`.

### Paso 4

Espera a que Excel para la Web indique que los cambios se han guardado. Cierra la pestaña del libro y vuelve a abrir el mismo archivo desde la carpeta del laboratorio en OneDrive.

### Paso 5

Comprueba de nuevo los cuatro marcadores en la hoja `Seguimiento`. No cambies el nombre ni la ubicación del archivo.

### Resultado esperado

✅ El mismo archivo de OneDrive contiene nueve registros en `Seguimiento`, incluido `OP-009`.

✅ Los cuatro marcadores coinciden con la versión modificada.

## Tarea 7 – Comprobar la actualización desde el Cuaderno

### Paso 1

Vuelve al Cuaderno y envía de nuevo el prompt de la Tarea 5. Compara la respuesta con el estado actual de la hoja `Seguimiento`, sin atribuirle todavía una causa.

### Paso 2

Actualiza la referencia del Excel en el Cuaderno. Si existe una opción para actualizar o sincronizarla, úsala. Si no, quita únicamente la referencia del Excel y vuelve a agregar el archivo desde la carpeta del laboratorio en OneDrive. No uses la copia local.

### Paso 3

Envía el mismo prompt en el Cuaderno.

### Paso 4

Compara la respuesta con los marcadores de la hoja `Seguimiento` y clasifica el resultado:

- **Actualización confirmada:** la respuesta posterior a actualizar la referencia identifica `OP-001` como `Resuelta / Sin bloqueo`, `OP-005` como `Media / Resuelta` y confirma `OP-009` con sus datos.
- **Resultado no concluyente:** alguna respuesta mezcla versiones, omite marcadores o no permite clasificar los datos.
- **Actualización no confirmada:** la respuesta posterior a actualizar la referencia sigue mostrando marcadores iniciales.

### Paso 5

Si la respuesta no muestra la versión modificada, abre el archivo desde OneDrive y confirma `OP-009`. Comprueba que la referencia del Cuaderno apunta al archivo correcto y repite la consulta una vez. Si el resultado sigue sin coincidir, clasifícalo como `ACTUALIZACIÓN NO CONFIRMADA` sin especular sobre la causa.

### Resultado esperado

✅ La respuesta detecta la versión `MODIFICADA` después de actualizar la referencia del Excel en el Cuaderno.

✅ La conclusión se basa en los marcadores observados y no presupone por qué una respuesta anterior pudo diferir.

## Validación

### Comprobación 1 – Configuración del Cuaderno

**Resultado esperado**

El Cuaderno contiene los dos Excel y el archivo `.txt`, y conserva las instrucciones personalizadas.

**Método de verificación**

Abre la lista de referencias y las instrucciones del Cuaderno. Comprueba que el Excel de Elly Maersk procede de la ubicación compartida y que los otros dos archivos están en la carpeta del laboratorio.

### Comprobación 2 – Mapa mental fundamentado

**Resultado esperado**

El mapa mental presenta únicamente las dos unidades solicitadas de la hoja `Listado` del Excel **202620 - Elly Maersk.xlsx**.

**Método de verificación**

Contrasta los valores del mapa con las filas de FANU3408292 y HAMU2763310 en la hoja `Listado`.

### Comprobación 3 – Persistencia en OneDrive

**Resultado esperado**

El archivo de OneDrive contiene nueve registros en `Seguimiento`, incluido `OP-009`.

**Método de verificación**

Cierra y vuelve a abrir el mismo archivo desde la carpeta del laboratorio; confirma los marcadores modificados.

### Comprobación 4 – Actualización de la referencia

**Resultado esperado**

La respuesta posterior a actualizar la referencia coincide con la versión modificada en los tres registros de control: `OP-001`, `OP-005` y `OP-009`.

**Método de verificación**

Compara la respuesta con las celdas del Excel. Una coincidencia parcial no cuenta como actualización confirmada.

## Limpieza

!!! warning "Realiza estos pasos solo cuando se te indique"
    1. Elimina de la carpeta del laboratorio en OneDrive únicamente `Seguimiento_operativo_demo.xlsx` y `guia-seguimiento-operativo.txt`.
    2. Elimina la carpeta `Lab 05 - Fuentes en Cuadernos de Copilot` solo si ha quedado vacía.
    3. No vacíes la papelera de OneDrive como parte de esta práctica.
    4. No elimines ni muevas el archivo compartido `202620 - Elly Maersk.xlsx`.
    5. Quita las referencias y elimina el Cuaderno solo si la persona instructora lo indica.

## Conclusiones clave

Después de completar este laboratorio, deberías poder:

- Crear un Cuaderno, añadir fuentes e instrucciones personalizadas.
- Generar contenido verificable, como un mapa mental basado en los archivos del Cuaderno.
- Actualizar un Excel en OneDrive sin cambiar su nombre ni ubicación.
- Comprobar qué versión sustenta una respuesta de Copilot sin atribuir causas no demostradas.
