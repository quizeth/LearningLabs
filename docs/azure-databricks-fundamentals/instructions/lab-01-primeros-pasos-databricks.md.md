## Lab 01 – Primeros pasos en Databricks

!!! warning "Entorno compartido"
    Trabaja únicamente en el catálogo y esquema asignados. No elimines, muevas ni modifiques recursos de otros participantes.

### Objetivos

Al finalizar este laboratorio, podrás:

- Crear un notebook en el workspace asignado.
- Ejecutar celdas Python y SQL sobre el compute disponible.
- Identificar el catálogo y esquema de trabajo asignados.

### Información del laboratorio

!!! info "Información del laboratorio"

    | Elemento | Valor |
    |---|---|
    | Tiempo estimado | 30 minutos; base: estimación |
    | Dificultad | Principiante |
    | Prerrequisitos | Acceso al workspace; conocimientos básicos de SQL |
    | Entorno | Azure Databricks; Unity Catalog; notebook; compute asignado |

### Escenario

El equipo de datos necesita confirmar que cada participante puede trabajar de forma independiente y segura antes de comenzar las transformaciones. Crearás un notebook, comprobarás la sesión de Spark y prepararás tu esquema personal.

### Información del entorno

!!! info "Información del entorno"

    | Elemento | Valor |
    |---|---|
    | Inicio de sesión | Cuenta formativa individual proporcionada por IT |
    | Herramientas | Workspace de Azure Databricks; notebook; compute asignado |
    | Recursos iniciales | Catálogo `[CATALOGO_CURSO]`; esquema personal `[ESQUEMA_ALUMNO]` |

### Convenciones

- Los bloques de código son texto para copiar y ejecutar en una celda del notebook.
- Sustituye todo lo escrito entre corchetes y en mayúsculas.
- Guarda el notebook como `lab01-primeros-pasos` dentro de tu carpeta personal.
- No sustituyas los nombres de columnas presentes en los ejemplos.

### Tarea 1 – Crear y conectar el notebook

#### Paso 1

En el workspace, crea un notebook nuevo en tu carpeta personal y asígnale el nombre `lab01-primeros-pasos`.

#### Paso 2

Selecciona Python como lenguaje predeterminado y conecta el notebook al compute asignado por IT.

Si el compute no aparece o no se inicia, no continúes. Comunícalo al instructor.

#### Paso 3

Ejecuta esta celda:

```python
print(spark.version)
spark.range(5).show()
```

#### Resultado esperado

✅ El notebook está conectado y muestra la versión de Spark.

✅ La salida contiene cinco filas con valores de `id` entre 0 y 4.

### Tarea 2 – Preparar el esquema personal

#### Paso 1

Crea una celda SQL y ejecuta:

```sql
USE CATALOG [CATALOGO_CURSO];
CREATE SCHEMA IF NOT EXISTS [ESQUEMA_ALUMNO];
USE SCHEMA [ESQUEMA_ALUMNO];
SELECT current_catalog(), current_schema(), current_user();
```

Si `CREATE SCHEMA` devuelve un error de permisos, no continúes. IT debe crear previamente el esquema o conceder `CREATE SCHEMA` en el catálogo.

#### Paso 2

Ejecuta:

```sql
CREATE OR REPLACE TABLE comprobacion_acceso AS
SELECT current_user() AS usuario, current_timestamp() AS fecha_comprobacion;

SELECT * FROM comprobacion_acceso;
```

#### Resultado esperado

✅ El catálogo y el esquema actuales coinciden con los asignados.

✅ Existe la tabla `comprobacion_acceso` y contiene una fila con tu usuario.

### Tarea 3 – Consultar la tabla desde PySpark

#### Paso 1

Crea una celda Python y ejecuta:

```python
tabla = "[CATALOGO_CURSO].[ESQUEMA_ALUMNO].comprobacion_acceso"
df = spark.table(tabla)
display(df)
```

#### Paso 2

Confirma que el resultado coincide con la consulta SQL anterior.

#### Resultado esperado

✅ PySpark puede leer la tabla creada mediante SQL.

✅ El notebook contiene celdas Python y SQL ejecutadas correctamente.

### Validación

#### Comprobación 1

**Resultado esperado:** existe un notebook conectado y ejecutado.

**Método de verificación:** todas las celdas muestran una ejecución correcta y no aparecen errores pendientes.

#### Comprobación 2

**Resultado esperado:** existe `[CATALOGO_CURSO].[ESQUEMA_ALUMNO].comprobacion_acceso`.

**Método de verificación:** `SELECT * FROM [CATALOGO_CURSO].[ESQUEMA_ALUMNO].comprobacion_acceso;` devuelve una fila.

### Limpieza

!!! warning "Realiza estos pasos únicamente cuando lo indique el instructor"

    1. Ejecuta `DROP TABLE IF EXISTS [CATALOGO_CURSO].[ESQUEMA_ALUMNO].comprobacion_acceso;`.
    2. No elimines el catálogo ni el esquema asignados.
    3. No elimines, muevas ni copies recursos compartidos.
    4. Desconecta el notebook del compute si IT utiliza compute con consumo por uso.

### Ideas clave

- Puedes combinar Python y SQL en un notebook de Databricks.
- El compute ejecuta el trabajo definido en el notebook.
- El catálogo y el esquema determinan dónde se crean los objetos.
