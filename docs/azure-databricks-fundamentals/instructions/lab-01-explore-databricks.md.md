# Lab 01 · Explorar Azure Databricks (DP-750)

> **Laboratorio oficial:** [Lab 01: Explore Azure Databricks](https://microsoftlearning.github.io/DP-750T00-Implement-Data-Engineering-Solutions-using-Azure-Databricks/Instructions/Labs/01-explore-azure-databricks.html)
>
> Sigue las instrucciones originales de Microsoft Learning y aplica **únicamente las sustituciones y comprobaciones indicadas aquí**. Este documento no reproduce el laboratorio oficial.

## Introducción

En este laboratorio darás tus primeros pasos con **Azure Databricks** en el contexto de **CityMoves Transit**, una autoridad regional de transporte público que gestiona servicios de autobús, tranvía y tren en un área metropolitana. Como profesional de ingeniería de datos que acaba de incorporarse al equipo, tu objetivo es familiarizarte con el workspace de Azure Databricks antes de profundizar en los pipelines de datos y el análisis en los siguientes laboratorios.

Al finalizar este laboratorio, habrás:

- Navegado por las principales áreas de la interfaz de Azure Databricks.
- Cargado un conjunto de datos de ejemplo mediante la interfaz de ingesta de datos.
- Explorado las funcionalidades de los notebooks, incluidas las celdas Python, los comandos mágicos SQL y la documentación Markdown.

**Duración estimada: 30 minutos.**

## Antes de empezar

Necesitas acceso a un workspace **Azure Databricks Premium** habilitado para **Unity Catalog**, con un recurso de compute **Serverless** disponible y permisos para trabajar en el catálogo y esquema asignados. El entorno y sus nombres concretos dependen de la cuenta de cada participante. No es necesario repetir el Lab 00 si el equipo de formación ya ha preparado el entorno.

| Elemento | Valor del laboratorio oficial | En tu entorno |
|---|---|---|
| Workspace | Workspace preparado en el Lab 00 | El workspace asignado por el instructor |
| Catálogo | `adb-dp750` | `[CATALOGO_ASIGNADO]` |
| Esquema | `default` | `[ESQUEMA_ASIGNADO]` |
| Volumen | `lab_data` | `lab_data` |
| Compute | Serverless | Serverless habilitado para tu cuenta |

!!! info "Convenciones"
    Sustituye los marcadores entre corchetes por los valores que te hayan facilitado, sin conservar los corchetes. **No utilices nombres de catálogos o esquemas de otros participantes.**

## Task 1 · Explore the workspace sidebar

**Sin cambios.** Sigue el laboratorio oficial y familiarízate con el menú, la búsqueda y los recursos disponibles.

## Task 2 · Explore Genie Code

**Sin cambios.** Utiliza el prompt incluido en el laboratorio oficial y observa la respuesta. No es necesario cambiar ninguna configuración del workspace.

## Task 3 · Upload a sample transportation dataset

Esta es la principal adaptación.

1. Abre **Catalog**.
2. Expande el catálogo **`[CATALOGO_ASIGNADO]`**.
3. Expande el esquema **`[ESQUEMA_ASIGNADO]`**.
4. En el menú **⋮** del esquema asignado, selecciona **Create → Volume**.
5. Crea un volumen de tipo **Managed** llamado **`lab_data`**.
6. Continúa con la descarga de **`routes.csv`** desde el enlace proporcionado en el laboratorio oficial.
7. En **+ New → Add or upload data → Upload files**, selecciona el CSV descargado.
8. Como destino, elige **`[CATALOGO_ASIGNADO] → [ESQUEMA_ASIGNADO] → lab_data`**.
9. Regresa a **Catalog** y comprueba que `routes.csv` aparece dentro del volumen.

**Ruta esperada del archivo:**

```text
/Volumes/[CATALOGO_ASIGNADO]/[ESQUEMA_ASIGNADO]/lab_data/routes.csv
```

!!! note "Qué no debes hacer"
    No crees el catálogo `adb-dp750` ni utilices su esquema `default` si no son los que te han asignado. El CSV y el nombre del volumen no necesitan modificarse. En este punto el objetivo es **subir y localizar** el archivo, no consultarlo ni cargarlo como tabla.

!!! warning "Si no aparece Create → Volume"
    Detente y comprueba los permisos sobre el esquema. Poder crear tablas Delta no demuestra por sí solo que puedas crear volúmenes.

## Task 4 · Import the lab notebook

La importación sigue el procedimiento oficial, con estas precisiones:

1. En **Workspace**, crea o utiliza la carpeta `Labs/01-explore-azure-databricks`.
2. Selecciona **Import → URL**.
3. Utiliza **exactamente el enlace del notebook oficial** que aparece en el apartado *Import the lab notebook* del Lab 01. No hace falta crear ni editar un notebook propio para esta importación.
4. Abre `01-explore-azure-databricks.ipynb`.
5. Selecciona **Serverless** como compute.

**Antes de ejecutar las celdas del notebook**, comprueba si contienen referencias literales al catálogo o volumen del entorno oficial:

| Referencia que debes buscar | Sustitución, solo si aparece |
|---|---|
| `adb-dp750.default` | `[CATALOGO_ASIGNADO].[ESQUEMA_ASIGNADO]` |
| `/Volumes/adb-dp750/default/lab_data/` | `/Volumes/[CATALOGO_ASIGNADO]/[ESQUEMA_ASIGNADO]/lab_data/` |

!!! warning "No hagas sustituciones a ciegas"
    El contenido completo del notebook no está reproducido en la página del laboratorio. Estas sustituciones son **condicionales**: comprueba primero el código importado y modifica únicamente las referencias que existan. No cambies nombres de columnas, lógica ni ejercicios sin una razón comprobada.

## Comprobación antes de continuar

- [ ] El workspace `dbw-mioti-training` se abre correctamente.
- [ ] Serverless está disponible.
- [ ] Existe `[CATALOGO_ASIGNADO].[ESQUEMA_ASIGNADO].lab_data` como volumen gestionado.
- [ ] `routes.csv` aparece en el volumen.
- [ ] El notebook oficial está importado en tu carpeta de trabajo.
- [ ] El notebook tiene Serverless seleccionado.
- [ ] Las rutas del notebook, si las hubiera, apuntan al catálogo y esquema correctos.

**Fuente:** Microsoft Learning, *Lab 01: Explore Azure Databricks* (DP-750T00).
