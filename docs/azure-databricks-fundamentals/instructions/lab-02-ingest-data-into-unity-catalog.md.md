# Lab 02 – Ingesta de datos en Unity Catalog (DP-750, Lab 07)

[**Abrir el Lab 07 oficial: Ingest Data into Unity Catalog**](https://microsoftlearning.github.io/DP-750T00-Implement-Data-Engineering-Solutions-using-Azure-Databricks/Instructions/Labs/07-ingest-data-into-unity-catalog.html)

Este laboratorio reutiliza las instrucciones y el notebook oficiales de Microsoft Learning. **Realiza únicamente los ejercicios indicados en esta página y aplica las adaptaciones del entorno antes de ejecutar las celdas.**

## Objetivos

Al finalizar podrás:

- Preparar un espacio aislado de Unity Catalog para archivos y tablas de prácticas.
- Cargar un CSV desde un volumen mediante PySpark y guardarlo como tabla Delta.
- Ingerir otro CSV mediante SQL `COPY INTO` y comprobar que repetir la carga no duplica sus filas.
- Crear una tabla de resumen con `CREATE TABLE AS SELECT` (CTAS).

## Información del laboratorio

!!! info "Información del laboratorio"

    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | **30 minutos** |
    | Prerrequisitos | Lab 01; conocimientos básicos de Python y SQL |
    | Entorno | Workspace Azure Databricks Premium, Unity Catalog, notebook con Serverless y permisos sobre un espacio aislado |
    | Origen | DP-750, Lab 07 de Microsoft Learning |

## Escenario

Trabajas en **Solaris Energy**, una empresa de energías renovables con plantas solares en España y Alemania e instalaciones eólicas en Países Bajos y Dinamarca. Necesitas centralizar lecturas de generación y eventos de mantenimiento. Prepararás archivos de origen, los cargarás en tablas Delta y crearás un resumen de producción consultable.

## Información del entorno

!!! warning "Tu entorno puede ser distinto al oficial"

    El notebook oficial usa el catálogo `solaris_lab`, los esquemas `bronze` y `silver` y el volumen `raw_files`. **No crees ni borres un catálogo compartido.** Utiliza exclusivamente el catálogo y los esquemas autorizados para tu cuenta. Si no tienes permisos para crear esquemas o volúmenes, solicita al instructor que los prepare; no continúes con un destino diferente por tu cuenta.

| Objeto del notebook oficial | En tu entorno |
|---|---|
| `solaris_lab` | `[CATALOGO_ASIGNADO]` |
| `solaris_lab.bronze` | `[CATALOGO_ASIGNADO].[ESQUEMA_BRONZE]` |
| `solaris_lab.silver` | `[CATALOGO_ASIGNADO].[ESQUEMA_SILVER]` |
| `solaris_lab.bronze.raw_files` | `[CATALOGO_ASIGNADO].[ESQUEMA_BRONZE].raw_files` |
| `/Volumes/solaris_lab/bronze/raw_files/` | `/Volumes/[CATALOGO_ASIGNADO]/[ESQUEMA_BRONZE]/raw_files/` |

Los esquemas deben ser **exclusivos del alumno** o estar aislados por otra configuración autorizada. Los nombres concretos los facilitará el instructor. No supongas que `bronze` y `silver` están disponibles para uso exclusivo en un catálogo compartido.

## Convenciones

- Sustituye todos los marcadores `[EN_MAYÚSCULAS]` por los nombres reales asignados, **sin los corchetes**.
- Los fragmentos de rutas son **referencias para editar el notebook**, no comandos que debas ejecutar.
- Guarda tu copia de trabajo como `07-ingest-data-into-unity-catalog` en tu carpeta personal de notebooks.
- No ejecutes **Run all**: el notebook original incluye un ejercicio de Auto Loader y una celda opcional de eliminación del catálogo que **no forman parte de esta práctica**.

## Task 1 – Importar el notebook y preparar los datos

### Step 1 – Importar el notebook oficial

1. Abre **Workspace** en Azure Databricks y entra en tu carpeta de trabajo.
2. Selecciona **Import → URL**.
3. Copia el enlace del notebook que figura en la sección **Importing the notebook** de la página oficial enlazada al inicio.
4. Abre el notebook y selecciona **Serverless**.

### Step 2 – Adaptar el Exercise 1 antes de ejecutarlo

1. En **Exercise 1**, **no ejecutes la celda Python que crea `solaris_lab` y hereda una ubicación de almacenamiento del catálogo predeterminado**. Esa operación no es necesaria si tienes un catálogo asignado y puede fallar o crear recursos fuera de tu espacio.
2. En su lugar, comprueba con el instructor que existen los esquemas personales `[ESQUEMA_BRONZE]` y `[ESQUEMA_SILVER]` dentro de `[CATALOGO_ASIGNADO]`, o créalos solo si se te ha autorizado y tienes permisos.
3. En la celda SQL de preparación del notebook, cambia los nombres de esquema y volumen por los asignados. Si el volumen `raw_files` ya existe y es tuyo, reutilízalo.
4. **Conserva y ejecuta** la celda proporcionada por Microsoft que genera los dos CSV de ejemplo: `solar_readings.csv` y `turbine_events.csv`. **Antes de ejecutarla**, sustituye las dos rutas `/Volumes/solaris_lab/bronze/raw_files/` por tu ruta personal.
5. En **Catalog**, comprueba que ambos archivos existen dentro de `raw_files`.

!!! warning "Punto de control"

    Si no puedes acceder a los dos archivos o no tienes permisos para crear las tablas en tus esquemas, **detente aquí**. Los ejercicios siguientes dependen de estos recursos.

#### Resultado esperado

- ✅ Dos archivos CSV disponibles en el volumen `raw_files` de tu espacio de trabajo.
- ✅ Esquemas de destino aislados y accesibles.

## Task 2 – Ingestar CSV con PySpark (Exercise 2 completo)

### Step 1 – Leer los datos

1. Ve a **Exercise 2: Batch Ingestion with PySpark DataFrames** del notebook oficial.
2. Completa **Task 2.1** para leer `solar_readings.csv` con `spark.read` desde la ruta personal del volumen.
3. Completa **Task 2.2** para inspeccionar esquema y filas. Comprueba que `power_kw`, `irradiance_w_m2` y `temperature_c` tienen tipos numéricos.

### Step 2 – Guardar y verificar la tabla Delta

1. Completa **Task 2.3** y cambia la tabla de destino `solaris_lab.bronze.solar_readings` por `[CATALOGO_ASIGNADO].[ESQUEMA_BRONZE].solar_readings`.
2. Completa **Task 2.4**. Adapta la referencia a la tabla en las consultas SQL y comprueba el recuento y los registros con estado `Fault`.

#### Resultado esperado

- ✅ La tabla Delta `solar_readings` existe en tu esquema Bronze.
- ✅ Puedes consultarla mediante SQL y localizar las lecturas con estado `Fault`.

## Task 3 – Ingestar mediante SQL y crear un resumen (Exercise 3 completo)

### Step 1 – Crear la tabla y cargar el CSV

1. Ve a **Exercise 3: SQL-Based Ingestion**.
2. Completa **Task 3.1**: crea la tabla Delta `turbine_events` en tu esquema Bronze, conservando las columnas y tipos indicados en el notebook.
3. Completa **Task 3.2**: utiliza `COPY INTO` desde tu ruta personal de `turbine_events.csv`.
4. Completa **Task 3.3**: consulta el recuento, ejecuta de nuevo la misma instrucción `COPY INTO` y verifica que no se insertan filas duplicadas por repetir la carga del mismo archivo.

### Step 2 – Crear la tabla de resumen

1. Completa **Task 3.4**: crea `daily_solar_production` mediante CTAS.
2. Sustituye `solaris_lab.silver.daily_solar_production` por `[CATALOGO_ASIGNADO].[ESQUEMA_SILVER].daily_solar_production`.
3. Sustituye la referencia a la tabla de origen `solaris_lab.bronze.solar_readings` por tu tabla Bronze.
4. Ejecuta la consulta de comprobación y revisa los resultados agrupados por fecha y emplazamiento.

#### Resultado esperado

- ✅ La tabla `turbine_events` está cargada y repetir `COPY INTO` con el mismo archivo no incrementa el recuento.
- ✅ La tabla `daily_solar_production` existe en tu esquema Silver y devuelve métricas agregadas.

## Validación

- [ ] `solar_readings.csv` y `turbine_events.csv` aparecen en tu volumen.
- [ ] `solar_readings` y `turbine_events` son tablas consultables en tu esquema Bronze.
- [ ] El recuento de `turbine_events` permanece igual tras repetir `COPY INTO` con el mismo archivo.
- [ ] `daily_solar_production` es consultable en tu esquema Silver y contiene datos agregados.

**Método de comprobación:** utiliza **Catalog Explorer** para comprobar la existencia de los objetos y ejecuta las consultas SQL de validación incluidas en los ejercicios 2 y 3 del notebook oficial, sustituyendo los nombres de catálogo y esquema.

## Ideas clave

- Puedes convertir un archivo CSV almacenado en un volumen de Unity Catalog en una tabla Delta mediante PySpark.
- `COPY INTO` permite cargar archivos con seguimiento de los ya procesados; volver a ejecutar la misma carga no debe duplicar sus registros.
- CTAS permite materializar el resultado de una consulta como una nueva tabla.
- Separar los datos de origen de los resultados agregados facilita la organización de un lakehouse.

## Limpieza

!!! warning "Realiza estos pasos solo cuando se te indique"

    **No ejecutes** la celda opcional `DROP CATALOG IF EXISTS solaris_lab CASCADE` del notebook original, ni la adaptes para borrar el catálogo asignado. No elimines archivos ni tablas compartidos. Conserva los resultados si se van a utilizar en laboratorios posteriores. Si el instructor autoriza la limpieza, elimina únicamente los objetos creados por ti y comprueba que han desaparecido; la eliminación de recursos evita consumo futuro, pero no recupera créditos ya gastados.

## Recursos adicionales

- [Lab 07 oficial de Microsoft Learning](https://microsoftlearning.github.io/DP-750T00-Implement-Data-Engineering-Solutions-using-Azure-Databricks/Instructions/Labs/07-ingest-data-into-unity-catalog.html)

!!! note "Alcance de esta versión"

    Se conservan los ejercicios **2 y 3 completos**, con el **Exercise 1 adaptado** para preparar datos y recursos personales. **No realices Exercise 4: Continuous File Ingestion with Auto Loader** ni la exploración opcional de Lakeflow Spark Declarative Pipelines. Esta es una selección didáctica de 40 minutos, pendiente de validación práctica en un entorno equivalente al del alumnado.
