# Lab 04 · Construir un lakehouse Bronze, Silver y Gold (DP-750, Lab 10)

[**Abrir el Lab 10 oficial: Design and implement data pipelines with Azure Databricks**](https://microsoftlearning.github.io/DP-750T00-Implement-Data-Engineering-Solutions-using-Azure-Databricks/Instructions/Labs/10-design-implement-data-pipelines.html)

En este laboratorio utilizarás **únicamente los ejercicios 1, 2 y 3 del notebook oficial**, adaptando los nombres de los objetos a tu entorno. Los ejercicios de orquestación, manejo de errores y parametrización quedan fuera de esta sesión.

## Introducción

Trabajas como profesional de ingeniería de datos en **GlobStay**, un grupo hotelero que gestiona reservas en varios establecimientos. El equipo necesita transformar registros de reservas procedentes de sus sistemas operativos en datos fiables y métricas de ingresos. Construirás un pequeño lakehouse con tres capas: **Bronze** (datos originales), **Silver** (datos limpios) y **Gold** (indicadores de negocio).

Al finalizar podrás:

- Guardar los datos de reservas originales como tabla Delta Bronze.
- Aplicar reglas de limpieza y validación para obtener una tabla Silver.
- Crear tablas Gold con métricas de rendimiento por hotel y canal de reservas.

**Duración estimada de esta selección: 45–55 minutos**, pendiente de una ejecución cronometrada con una cuenta equivalente a la del alumnado.

## Información del laboratorio

!!! info "Información del laboratorio"

    | Elemento | Valor |
    |---|---|
    | Duración estimada | 45–55 minutos; no validada |
    | Prerrequisitos | Experiencia previa en notebooks, PySpark, SQL y tablas Delta; completar las prácticas anteriores |
    | Entorno | Azure Databricks Premium, Unity Catalog y Serverless |
    | Modalidad | Práctica guiada individual |

## Información del entorno

El notebook oficial utiliza el catálogo `hospitality_lab` y los esquemas `bronze`, `silver` y `gold`. **No crees un catálogo por alumno ni utilices esquemas compartidos para escribir tus tablas.** El instructor facilitará los nombres aislados que debes usar.

| Referencia oficial | Sustitución para tu cuenta |
|---|---|
| `hospitality_lab` | `[CATALOGO_ASIGNADO]` |
| `hospitality_lab.bronze` | `[CATALOGO_ASIGNADO].[ESQUEMA_BRONZE]` |
| `hospitality_lab.silver` | `[CATALOGO_ASIGNADO].[ESQUEMA_SILVER]` |
| `hospitality_lab.gold` | `[CATALOGO_ASIGNADO].[ESQUEMA_GOLD]` |
| `hospitality_lab.bronze.bookings_bronze` | `[CATALOGO_ASIGNADO].[ESQUEMA_BRONZE].bookings_bronze` |
| `hospitality_lab.silver.bookings_silver` | `[CATALOGO_ASIGNADO].[ESQUEMA_SILVER].bookings_silver` |
| `hospitality_lab.gold.property_performance` | `[CATALOGO_ASIGNADO].[ESQUEMA_GOLD].property_performance` |
| `hospitality_lab.gold.channel_performance` | `[CATALOGO_ASIGNADO].[ESQUEMA_GOLD].channel_performance` |

!!! note "Convenciones"

    Sustituye los marcadores `[EN_MAYÚSCULAS]` por los valores facilitados por el instructor, sin corchetes. Los nombres de la tabla anterior son referencias para editar el notebook, **no comandos que debas ejecutar**. Guarda una copia del notebook importado en tu carpeta personal.

## Tarea 1 · Importar el notebook y preparar los datos

1. Abre el [Lab 10 oficial](https://microsoftlearning.github.io/DP-750T00-Implement-Data-Engineering-Solutions-using-Azure-Databricks/Instructions/Labs/10-design-implement-data-pipelines.html).
2. En la sección **Part 1: Notebook exercises**, importa el notebook mediante **Workspace → Import → URL**, utilizando el enlace oficial indicado allí.
3. Abre el notebook y selecciona **Serverless**.
4. En **Exercise 1**, **no ejecutes** la celda que busca un catálogo `adb_dp750*` y obtiene su `Storage Root`: está diseñada para el entorno de preparación oficial.
5. **No ejecutes** la celda `CREATE CATALOG ... MANAGED LOCATION` ni las instrucciones que crean esquemas compartidos. Utiliza los esquemas personales asignados, que deben existir y permitir crear tablas.
6. **Sí ejecuta** la celda proporcionada por Microsoft que define el esquema de los datos y crea `raw_df`, el DataFrame de reservas de ejemplo. No modifiques los registros ni las columnas.

!!! warning "Punto de control"

    Antes de continuar, comprueba que `raw_df` se ha creado y que tienes permisos de escritura sobre los esquemas Bronze, Silver y Gold asignados. Si no es así, detén la práctica y consulta al instructor.

### Resultado esperado

✅ Dispones del DataFrame original `raw_df` y de los tres esquemas autorizados.

## Tarea 2 · Crear Bronze (Exercise 1)

1. En el notebook, completa **Challenge: Write raw data to a Bronze table**.
2. Guarda `raw_df` como tabla Delta `bookings_bronze` dentro de tu esquema Bronze, utilizando `overwrite` para que la operación pueda repetirse.
3. Comprueba que el número de registros guardados coincide con el del DataFrame original.

### Resultado esperado

✅ La tabla `bookings_bronze` conserva los registros de origen, incluidos los problemas de calidad intencionados.

## Tarea 3 · Crear Silver (Exercise 2)

1. Completa **Exercise 2: Clean and Validate Booking Data (Silver Layer)**.
2. Lee los datos desde tu tabla `bookings_bronze`.
3. Aplica las **cuatro reglas del notebook oficial**: eliminar reservas duplicadas por `booking_id`, excluir `room_type` nulos, fechas de salida no posteriores a entrada y tarifas no positivas.
4. **No excluyas automáticamente `guest_email` nulos**: el notebook oficial indica que esos valores son aceptables.
5. Guarda el resultado como tabla Delta `bookings_silver` dentro de tu esquema Silver y compara los recuentos Bronze/Silver.

### Resultado esperado

✅ `bookings_silver` contiene las reservas válidas y no duplicadas según las reglas del ejercicio.

## Tarea 4 · Crear Gold (Exercise 3)

1. Completa **Challenge 3a: Property performance table** con Spark SQL. Crea `property_performance` en tu esquema Gold.
2. Utiliza únicamente reservas `confirmed` y calcula número de reservas, noches vendidas e ingresos por establecimiento.
3. Completa **Challenge 3b: Booking channel performance table**. Crea `channel_performance` en tu esquema Gold.
4. Calcula volumen de reservas e ingresos por canal; revisa la agregación y el redondeo definidos en el notebook.
5. Consulta ambas tablas y comprueba que las métricas se obtienen a partir de Silver.

### Resultado esperado

✅ Existen las tablas `property_performance` y `channel_performance`, con métricas de negocio calculadas a partir de `bookings_silver`.

## Validación

- [ ] Existe la tabla Delta `bookings_bronze` y conserva el número de registros del DataFrame original.
- [ ] Existe `bookings_silver` y cumple las cuatro reglas de calidad.
- [ ] Existe `property_performance` con métricas de reservas, noches e ingresos por hotel.
- [ ] Existe `channel_performance` con métricas por canal.
- [ ] Todas las tablas se encuentran en los esquemas asignados, sin modificar recursos de otros alumnos.

**Cómo comprobarlo:** utiliza Catalog Explorer y las consultas de verificación propuestas en los ejercicios 1–3 del notebook oficial, cambiando las referencias de catálogo y esquema.

## Ideas clave

- Bronze conserva los datos originales y sus problemas de calidad.
- Silver aplica reglas de negocio para obtener datos fiables.
- Gold prepara agregaciones orientadas al análisis y la toma de decisiones.

## Limpieza

!!! warning "Solo cuando lo indique el instructor"

    No borres el catálogo ni los esquemas compartidos. Si el instructor autoriza la limpieza, elimina únicamente las tablas que has creado y comprueba su desaparición. Detén el compute de pago que hayas iniciado, si corresponde.

## Fuera del alcance

- **Exercise 4:** manejo de errores y `dbutils.notebook.exit()`.
- **Exercise 5:** widgets y paso de parámetros entre tareas.
- **Part 2:** creación de Lakeflow Jobs, dependencias, reintentos, notificaciones y flujos condicionales.

!!! note "Estado de validación"

    **DRAFT.** La selección y las dependencias se han contrastado con el notebook oficial. La ejecución y el tiempo real aún deben validarse en un entorno equivalente al del alumnado. No ejecutes **Run all**, ya que el notebook contiene ejercicios fuera de esta selección.
