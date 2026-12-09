## Lab 02 – Transformación de datos con Spark y Delta

!!! warning "Entorno compartido"
    Trabaja únicamente en el catálogo y esquema asignados. No elimines, muevas ni modifiques recursos de otros participantes.

### Objetivos

Al finalizar este laboratorio, podrás:

- Crear un DataFrame con un esquema definido.
- Aplicar filtros, columnas derivadas y agregaciones con PySpark.
- Persistir y consultar el resultado como tabla Delta.

### Información del laboratorio

!!! info "Información del laboratorio"

    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 45 minutos; base: estimación |
    | Dificultad | Principiante |
    | Prerrequisitos | Lab 01 completado; Python o SQL básico |
    | Entorno | Azure Databricks; Unity Catalog; notebook; compute asignado |

### Escenario

Una empresa de comercio electrónico necesita preparar pedidos para análisis. Los registros de entrada contienen importes, estados y países. Crearás un conjunto reproducible, corregirás tipos, filtrarás pedidos válidos y publicarás una tabla Delta refinada.

### Información del entorno

!!! info "Información del entorno"

    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta formativa individual |
    | Notebook | `lab02-transformacion-spark-delta` |
    | Destino | `[CATALOGO_CURSO].[ESQUEMA_ALUMNO].pedidos_refinados` |

### Convenciones

- Copia los bloques de código en celdas del lenguaje indicado.
- Sustituye `[CATALOGO_CURSO]` y `[ESQUEMA_ALUMNO]`.
- Guarda el notebook como `lab02-transformacion-spark-delta`.
- No modifiques los datos de entrada: se utilizan para validar el resultado.

### Tarea 1 – Crear e inspeccionar los datos de origen

#### Paso 1

Crea un notebook Python, conéctalo al compute asignado y ejecuta:

```python
from pyspark.sql import functions as F

pedidos = [
    (1001, "ES", "completado", "120.50", "2026-11-01"),
    (1002, "ES", "cancelado", "40.00", "2026-11-02"),
    (1003, "PT", "completado", "89.90", "2026-11-02"),
    (1004, "ES", "completado", None, "2026-11-03"),
    (1005, "FR", "completado", "210.00", "2026-11-03"),
    (1006, "PT", "pendiente", "55.25", "2026-11-04")
]
columnas = ["pedido_id", "pais", "estado", "importe_texto", "fecha_texto"]
df_origen = spark.createDataFrame(pedidos, columnas)
df_origen.printSchema()
display(df_origen)
```

#### Paso 2

Comprueba que hay seis filas y que `importe_texto` y `fecha_texto` son cadenas.

#### Resultado esperado

✅ El DataFrame contiene seis pedidos.

✅ El esquema muestra las columnas de texto que deberán transformarse.

### Tarea 2 – Limpiar y transformar

#### Paso 1

Ejecuta:

```python
df_refinado = (
    df_origen
    .withColumn("importe", F.col("importe_texto").cast("decimal(10,2)"))
    .withColumn("fecha", F.to_date("fecha_texto"))
    .drop("importe_texto", "fecha_texto")
    .filter(F.col("estado") == "completado")
    .filter(F.col("importe").isNotNull())
    .withColumn(
        "segmento_importe",
        F.when(F.col("importe") >= 150, "alto").otherwise("estandar")
    )
)

display(df_refinado.orderBy("pedido_id"))
```

#### Paso 2

Agrupa por país:

```python
resumen = (
    df_refinado
    .groupBy("pais")
    .agg(
        F.count("*").alias("pedidos"),
        F.sum("importe").alias("importe_total")
    )
    .orderBy("pais")
)
display(resumen)
```

#### Resultado esperado

✅ El resultado refinado contiene tres pedidos válidos: 1001, 1003 y 1005.

✅ El esquema contiene `importe` decimal, `fecha` date y `segmento_importe`.

✅ El resumen tiene una fila para ES, FR y PT.

### Tarea 3 – Guardar como tabla Delta

#### Paso 1

Ejecuta:

```python
catalogo = "[CATALOGO_CURSO]"
esquema = "[ESQUEMA_ALUMNO]"
tabla = f"{catalogo}.{esquema}.pedidos_refinados"

spark.sql(f"CREATE SCHEMA IF NOT EXISTS {catalogo}.{esquema}")
(
    df_refinado.write
    .format("delta")
    .mode("overwrite")
    .saveAsTable(tabla)
)
print(tabla)
```

#### Paso 2

Crea una celda SQL y ejecuta:

```sql
SELECT pais, COUNT(*) AS pedidos, SUM(importe) AS importe_total
FROM [CATALOGO_CURSO].[ESQUEMA_ALUMNO].pedidos_refinados
GROUP BY pais
ORDER BY pais;
```

#### Resultado esperado

✅ Existe la tabla Delta `pedidos_refinados`.

✅ SQL devuelve ES: 1 y 120,50; FR: 1 y 210,00; PT: 1 y 89,90.

### Validación

#### Comprobación 1

**Resultado esperado:** la tabla contiene exactamente tres filas.

**Método de verificación:** ejecuta `SELECT COUNT(*) FROM [CATALOGO_CURSO].[ESQUEMA_ALUMNO].pedidos_refinados;` y confirma el valor 3.

#### Comprobación 2

**Resultado esperado:** solo existen pedidos completados con importe no nulo.

**Método de verificación:** consulta estados e importes; no debe aparecer ningún estado distinto de `completado` ni ningún importe nulo.

#### Comprobación 3

**Resultado esperado:** la tabla es Delta.

**Método de verificación:** abre la tabla en Catalog Explorer y comprueba su formato, o ejecuta `DESCRIBE DETAIL` sobre la tabla.

### Limpieza

!!! warning "Realiza estos pasos únicamente cuando lo indique el instructor"

    1. Ejecuta `DROP TABLE IF EXISTS [CATALOGO_CURSO].[ESQUEMA_ALUMNO].pedidos_refinados;`.
    2. No elimines el catálogo ni el esquema.
    3. Desconecta el notebook del compute cuando termine la práctica.

### Ideas clave

- Los DataFrames permiten aplicar transformaciones encadenadas y reproducibles.
- La validación debe confirmar filas, tipos y reglas de negocio.
- Una tabla Delta puede consultarse desde PySpark y SQL.
