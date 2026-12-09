## Lab 03 – De datos raw a un pequeño lakehouse

!!! warning "Entorno compartido"
    Trabaja únicamente en el catálogo y esquema asignados. No elimines, muevas ni modifiques recursos de otros participantes.

### Objetivos

Al finalizar este laboratorio, podrás:

- Construir tablas Bronze, Silver y Gold con responsabilidades diferenciadas.
- Aplicar reglas de calidad al pasar de Bronze a Silver.
- Crear y validar un agregado Gold orientado al consumo.

### Información del laboratorio

!!! info "Información del laboratorio"

    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 65 minutos; base: estimación |
    | Dificultad | Principiante–intermedia |
    | Prerrequisitos | Labs 01 y 02 completados; DataFrames y tablas Delta |
    | Entorno | Azure Databricks; Unity Catalog; notebook; compute asignado |

### Escenario

El equipo de analítica necesita un flujo sencillo para conservar pedidos de entrada, producir datos fiables y entregar métricas diarias. Implementarás el patrón medallion dentro de tu esquema personal sin modificar recursos compartidos.

### Información del entorno

!!! info "Información del entorno"

    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta formativa individual |
    | Notebook | `lab03-lakehouse-medallion` |
    | Artefactos | `bronze_pedidos`, `silver_pedidos`, `gold_ventas_diarias` |

### Convenciones

- Copia los bloques en celdas Python o SQL según se indique.
- Sustituye `[CATALOGO_CURSO]` y `[ESQUEMA_ALUMNO]`.
- Guarda el notebook como `lab03-lakehouse-medallion`.
- Los nombres de tabla y los datos de entrada no deben cambiarse: forman parte de la validación.

### Tarea 1 – Crear la capa Bronze

#### Paso 1

Crea el notebook y ejecuta:

```python
from pyspark.sql import functions as F

filas_raw = [
    ("A-001", "2026-11-01", "ES", "completado", "120.50"),
    ("A-002", "2026-11-01", "ES", "cancelado", "40.00"),
    ("A-003", "2026-11-02", "PT", "completado", "89.90"),
    ("A-004", "2026-11-02", "ES", "completado", ""),
    ("A-005", "2026-11-03", "FR", "completado", "210.00"),
    ("A-006", "fecha_invalida", "PT", "completado", "55.25"),
    ("A-003", "2026-11-02", "PT", "completado", "89.90")
]
columnas = ["pedido_id", "fecha_raw", "pais", "estado", "importe_raw"]
df_raw = spark.createDataFrame(filas_raw, columnas)

catalogo = "[CATALOGO_CURSO]"
esquema = "[ESQUEMA_ALUMNO]"
spark.sql(f"CREATE SCHEMA IF NOT EXISTS {catalogo}.{esquema}")

(
    df_raw.write.format("delta").mode("overwrite")
    .saveAsTable(f"{catalogo}.{esquema}.bronze_pedidos")
)
```

#### Paso 2

Consulta la tabla y cuenta las filas.

#### Resultado esperado

✅ `bronze_pedidos` contiene siete filas y conserva las cadenas de entrada sin corrección.

### Tarea 2 – Crear la capa Silver

#### Paso 1

Ejecuta:

```python
bronze = spark.table(f"{catalogo}.{esquema}.bronze_pedidos")

silver = (
    bronze
    .withColumn("fecha", F.to_date("fecha_raw"))
    .withColumn("importe", F.col("importe_raw").cast("decimal(10,2)"))
    .filter(F.col("estado") == "completado")
    .filter(F.col("fecha").isNotNull() & F.col("importe").isNotNull())
    .dropDuplicates(["pedido_id"])
    .select("pedido_id", "fecha", "pais", "importe")
)

(
    silver.write.format("delta").mode("overwrite")
    .saveAsTable(f"{catalogo}.{esquema}.silver_pedidos")
)
display(silver.orderBy("pedido_id"))
```

#### Paso 2

Confirma qué registros se excluyeron: cancelado, importe vacío, fecha inválida y duplicado.

#### Resultado esperado

✅ `silver_pedidos` contiene tres filas únicas y válidas: A-001, A-003 y A-005.

✅ Las columnas `fecha` e `importe` tienen tipos adecuados.

### Tarea 3 – Crear la capa Gold

#### Paso 1

Ejecuta:

```python
gold = (
    silver
    .groupBy("fecha", "pais")
    .agg(
        F.count("*").alias("numero_pedidos"),
        F.sum("importe").alias("importe_total")
    )
    .orderBy("fecha", "pais")
)

(
    gold.write.format("delta").mode("overwrite")
    .saveAsTable(f"{catalogo}.{esquema}.gold_ventas_diarias")
)
display(gold)
```

#### Resultado esperado

✅ `gold_ventas_diarias` contiene tres agregados por fecha y país.

✅ El importe total general es 420,40.

### Tarea 4 – Validar el flujo completo

#### Paso 1

Ejecuta esta consulta SQL:

```sql
SELECT 'bronze' AS capa, COUNT(*) AS filas
FROM [CATALOGO_CURSO].[ESQUEMA_ALUMNO].bronze_pedidos
UNION ALL
SELECT 'silver', COUNT(*)
FROM [CATALOGO_CURSO].[ESQUEMA_ALUMNO].silver_pedidos
UNION ALL
SELECT 'gold', COUNT(*)
FROM [CATALOGO_CURSO].[ESQUEMA_ALUMNO].gold_ventas_diarias;
```

#### Paso 2

Ejecuta:

```sql
SELECT SUM(importe_total) AS importe_total
FROM [CATALOGO_CURSO].[ESQUEMA_ALUMNO].gold_ventas_diarias;
```

#### Resultado esperado

✅ Los recuentos son Bronze 7, Silver 3 y Gold 3.

✅ El importe total de Gold es 420,40.

### Validación

#### Comprobación 1

**Resultado esperado:** existen las tres tablas Delta.

**Método de verificación:** localízalas en Catalog Explorer o ejecuta `SHOW TABLES IN [CATALOGO_CURSO].[ESQUEMA_ALUMNO];`.

#### Comprobación 2

**Resultado esperado:** Silver contiene únicamente filas válidas y no duplicadas.

**Método de verificación:** confirma tres filas, tres identificadores distintos y ausencia de valores nulos.

#### Comprobación 3

**Resultado esperado:** Gold contiene datos agregados y el importe total es 420,40.

**Método de verificación:** ejecuta las consultas de la Tarea 4.

### Limpieza

!!! warning "Realiza estos pasos únicamente cuando lo indique el instructor"

    1. Elimina `gold_ventas_diarias`, `silver_pedidos` y `bronze_pedidos`, en ese orden.
    2. No elimines el catálogo ni el esquema asignados.
    3. No elimines, muevas ni copies recursos compartidos.
    4. Desconecta el notebook del compute. Esto detiene consumo futuro, pero no recupera consumo ya realizado.

### Ideas clave

- Bronze conserva la entrada y facilita trazabilidad.
- Silver aplica calidad, tipado, filtrado y deduplicación.
- Gold entrega resultados preparados para consumo.
- Cada transición requiere una validación observable.
