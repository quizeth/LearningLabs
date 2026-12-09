# Lab 03 · Limpieza y transformación de datos (DP-750, Lab 08)

[**Abrir el laboratorio oficial: Lab 08 — Cleanse, transform, and load data into Unity Catalog**](https://microsoftlearning.github.io/DP-750T00-Implement-Data-Engineering-Solutions-using-Azure-Databricks/Instructions/Labs/08-cleanse-transform-load-data-into-unity-catalog.html)

Este documento complementa el laboratorio oficial de Microsoft Learning. **Utiliza las instrucciones y el notebook oficiales**, pero sigue el alcance reducido y las adaptaciones de entorno que se indican aquí.

## Introducción

Trabajas como profesional de ingeniería de datos en **Pristine Properties**, una inmobiliaria que opera en varias ciudades neerlandesas. La empresa ha recibido anuncios de propiedades procedentes de distintas oficinas y sistemas, pero los datos contienen precios con tipos inadecuados, registros duplicados y campos incompletos. Tu objetivo es preparar información fiable para futuros análisis de precios y del mercado inmobiliario.

Al finalizar, podrás:

- Examinar la estructura y calidad de una tabla de anuncios inmobiliarios.
- Elegir tipos de datos apropiados para las columnas.
- Identificar y tratar duplicados y valores ausentes.

**Duración estimada de esta selección: 30 minutos.** Es una estimación didáctica, no una medición ni la duración oficial del laboratorio completo.

## Información del laboratorio

!!! info "Información del laboratorio"

    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 30 minutos, pendiente de prueba real |
    | Prerrequisitos | Lab 01 y práctica de ingesta con PySpark; SQL y Python básicos |
    | Entorno | Azure Databricks Premium, Unity Catalog y compute Serverless habilitado |
    | Modalidad | Práctica guiada individual |

## Escenario y alcance

El laboratorio oficial tiene seis ejercicios. **En esta sesión realizarás el 1 adaptado y los ejercicios 2, 3 y 4**. Los ejercicios 5 (joins) y 6 (`PIVOT`/`UNPIVOT`) quedan fuera de esta selección para no sobrecargar el bloque práctico. Podrás realizarlos posteriormente por tu cuenta.

No es necesario realizar la tarea adicional de **Data Quality Monitoring** en Catalog Explorer. Esta funcionalidad no forma parte de los objetivos de la práctica y puede requerir permisos o recursos adicionales.

## Información del entorno

!!! warning "No utilices los nombres del entorno oficial sin comprobarlos"

    El laboratorio oficial utiliza `realestate_lab.bronze.listings`. En este curso, cada participante debe trabajar exclusivamente en los recursos autorizados para su cuenta. El instructor facilitará los nombres concretos y los permisos. **No crees ni elimines catálogos compartidos.**

| En las instrucciones oficiales | En tu entorno |
|---|---|
| `realestate_lab` | `[CATALOGO_ASIGNADO]` |
| `realestate_lab.bronze` | `[CATALOGO_ASIGNADO].[ESQUEMA_BRONZE]` |
| `realestate_lab.bronze.listings` | `[CATALOGO_ASIGNADO].[ESQUEMA_BRONZE].listings` |
| Otros esquemas o tablas `realestate_lab.*` | Equivalentes personales indicados por el instructor |

!!! note "Convenciones"

    Sustituye los marcadores `[EN_MAYÚSCULAS]` por los valores reales, sin corchetes. Los nombres de esta tabla son ejemplos de sustitución, **no comandos**. Guarda una copia del notebook oficial en tu carpeta personal.

## Tarea 1 · Importar el notebook y preparar el entorno (Exercise 1 adaptado)

1. Abre el [Lab 08 oficial](https://microsoftlearning.github.io/DP-750T00-Implement-Data-Engineering-Solutions-using-Azure-Databricks/Instructions/Labs/08-cleanse-transform-load-data-into-unity-catalog.html).
2. Sigue la sección **Importing the Notebook** y utiliza el enlace al notebook oficial que figura allí.
3. Importa el notebook en tu carpeta personal y selecciona **Serverless**.
4. Localiza **Exercise 1: Set up the Pristine Properties Platform**.
5. **Antes de ejecutar celdas**, revisa todas las referencias a `realestate_lab`, esquemas, volúmenes y tablas. Adáptalas al catálogo y esquemas asignados.
6. Si alguna celda intenta **crear o borrar un catálogo**, no la ejecutes sin autorización. El instructor debe proporcionar una preparación alternativa o confirmar el cambio.
7. Ejecuta únicamente las celdas de preparación necesarias para disponer de los datos que utilizarán los ejercicios 2–4.

!!! warning "Punto de control"

    No continúes si la tabla de anuncios `listings` no existe o no puedes consultarla en tu esquema. Los ejercicios siguientes dependen de ella.

### Resultado esperado

✅ La tabla de anuncios del laboratorio está disponible y puede consultarse en el espacio autorizado.

## Tarea 2 · Examinar los datos (Exercise 2)

1. Localiza **Exercise 2: Profile the listings data** en el notebook.
2. Completa las celdas de inspección y perfilado incluidas en el ejercicio.
3. Comprueba el esquema, las filas y la presencia de valores ausentes o inesperados.
4. No habilites monitores adicionales de calidad de datos: utiliza únicamente las comprobaciones del notebook.

### Resultado esperado

✅ Puedes describir las columnas, identificar valores ausentes y señalar posibles problemas de calidad.

## Tarea 3 · Seleccionar los tipos adecuados (Exercise 3)

1. Localiza **Exercise 3: Choose the right data types**.
2. Completa las transformaciones de tipado propuestas en el notebook.
3. Comprueba que las columnas de precios y los demás campos relevantes tienen los tipos previstos.
4. Revisa los resultados antes de persistir cualquier tabla.

### Resultado esperado

✅ Los campos seleccionados tienen tipos adecuados y el resultado puede inspeccionarse sin errores.

## Tarea 4 · Tratar duplicados y valores ausentes (Exercise 4)

1. Localiza **Exercise 4: Handle duplicates and missing values**.
2. Ejecuta las operaciones de detección y tratamiento de registros duplicados previstas en el notebook.
3. Aplica las reglas propuestas para valores ausentes.
4. Compara el resultado con los datos de entrada y comprueba qué filas o campos han cambiado.

### Resultado esperado

✅ Dispones de un conjunto de datos refinado conforme a las reglas del ejercicio y puedes justificar los cambios realizados.

## Validación

- [ ] La tabla de entrada `listings` es accesible en el esquema autorizado.
- [ ] Se han identificado problemas de tipos, duplicados y valores ausentes.
- [ ] Las transformaciones de los ejercicios 3 y 4 se ejecutan sin errores.
- [ ] Se pueden comprobar los resultados de limpieza mediante las consultas o visualizaciones del notebook.

## Limpieza

!!! warning "Solo cuando lo indique el instructor"

    No ejecutes instrucciones de limpieza que borren el catálogo asignado o recursos compartidos. Si se autoriza, elimina exclusivamente los objetos que hayas creado y comprueba su desaparición. Detén cualquier recurso de ejecución con consumo por uso al finalizar.

## Ideas clave

- Perfilar los datos antes de transformarlos permite identificar problemas reales.
- Elegir tipos adecuados evita errores de cálculo y comparación.
- Deduplicar y tratar valores ausentes son pasos fundamentales para producir datos fiables.

## Fuera del alcance de esta sesión

- **Exercise 5:** unir anuncios con datos de agentes y ventas.
- **Exercise 6:** transformar estadísticas con `PIVOT` y `UNPIVOT`.
- **Data Quality Monitoring** desde Catalog Explorer.

!!! note "Estado de validación"

    **DRAFT.** La página oficial describe los seis ejercicios, pero la adaptación concreta de todas las celdas debe comprobarse en el notebook importado. Los nombres y resultados exactos de las tablas derivadas están pendientes de esa revisión. No se ha realizado una ejecución cronometrada en una cuenta equivalente a la del alumnado.
