# Laboratorio 01 · Explorar Azure Synapse Analytics

**Curso:** Azure Synapse & Microsoft Fabric · MIOTI  
**Nivel:** introductorio · **Tiempo reservado:** 45 minutos de práctica (orientativo, no ensayado)  
**Origen:** adaptación de [Explore Azure Synapse Analytics, Microsoft Learning](https://github.com/MicrosoftLearning/mslearn-synapse/blob/master/Instructions/Labs/01-Explore-Azure-Synapse.md). El laboratorio original incluye otros motores y aprovisionamiento, que aquí se excluyen.  
**Estado:** enlaces externos comprobados; queda pendiente la validación práctica en el workspace real del curso.

## Objetivos

Al finalizar podrás:
1. Entrar en un workspace existente y orientarte por Synapse Studio.
2. Copiar un CSV desde una fuente HTTP a Azure Data Lake Storage Gen2 con un pipeline.
3. Supervisar la ejecución y comprobar el archivo de destino.
4. Consultar ese archivo con el SQL serverless integrado.

## Escenario y condiciones de partida

Trabajaremos con un catálogo de productos de Adventure Works. El **workspace de Azure Synapse ya está creado** y asignado por la organización. **No crees otro workspace, resource group ni pools. No ejecutes `setup.ps1` completo.**

Necesitas acceso al portal de Azure, permiso para abrir Synapse Studio, leer/escribir en la ruta de destino de ADLS Gen2, crear/publicar pipelines y scripts, ejecutar pipelines y consultar con SQL serverless. Si alguna operación está bloqueada, pide ayuda al instructor: no eleves permisos ni modifiques recursos compartidos.

> **Nombres personales:** `rg_clasescarmela`, `stgclasescarmela` y `fscarmela` son ejemplos de la configuración de la instructora, **no** nombres obligatorios. Usa los nombres que IT te haya asignado. Si te han pedido recursos personales, sustituye `carmela` por tu identificador, respetando las reglas de nombres de Azure. No cambies nombres de recursos compartidos del curso.

## 0. Preparación opcional: Azure Cloud Shell por primera vez

**Cloud Shell no es necesario para ejecutar las actividades principales** si el workspace y el almacenamiento están listos. Úsalo únicamente si el instructor te indica que necesitas comprobar algo por línea de comandos.

1. Abre [Azure Portal](https://portal.azure.com) e inicia sesión con tu cuenta del curso.
2. Pulsa el icono de terminal **Cloud Shell** (`>_`) en la barra superior. Elige **PowerShell** si se te pregunta.
3. En la primera configuración, selecciona la suscripción asignada. La interfaz puede ofrecer:
   - **No storage account required**: sesión sin almacenamiento persistente. Adecuada para comprobaciones puntuales, si está disponible.
   - **Mount storage account**: para conservar archivos entre sesiones. Solo si se necesita persistencia.
4. Si eliges montar almacenamiento, selecciona una cuenta existente **autorizada para ti** o solicita al instructor que habilite una. En el asistente pueden aparecer las opciones **Select existing storage account**, **We will create a storage account for you** e **I want to create a storage account**. No crees recursos por tu cuenta si no tienes autorización.
5. Si se te ha asignado almacenamiento personal, selecciona suscripción, grupo de recursos, cuenta de almacenamiento y recurso compartido de archivos. Ejemplo **solo ilustrativo**: `rg_clasescarmela` / `stgclasescarmela` / `fscarmela`. Confirma con **Select** o **Apply**, según la pantalla.
6. Comprueba que aparece el prompt de PowerShell. Si no aparece, revisa la suscripción y los permisos con el instructor.

> El almacenamiento usado para persistir Cloud Shell **no es necesariamente** el ADLS Gen2 asociado a Synapse. No reutilices ni modifiques la cuenta compartida del laboratorio para configurar Cloud Shell sin autorización.

**Resultado esperado:** puedes abrir Cloud Shell si lo necesitas, sin alterar los recursos del laboratorio.

## 1. Verificar la preparación equivalente a `setup.ps1`

El script original [setup.ps1](https://github.com/MicrosoftLearning/mslearn-synapse/blob/master/Allfiles/Labs/01/setup.ps1) automatizaba mucho más que este laboratorio: grupo de recursos, workspace, ADLS Gen2, configuración de acceso, datos de ejemplo y componentes adicionales (Spark, SQL dedicado y Data Explorer/KQL). **No necesitamos reproducirlo íntegramente.**

Marca las comprobaciones antes de continuar:

| Elemento | Cómo comprobarlo | Necesario aquí |
|---|---|---|
| Suscripción y workspace asignados | Portal de Azure → **Azure Synapse Analytics** → workspace → **Open Synapse Studio** | Sí |
| ADLS Gen2 asociado y accesible | Synapse Studio → **Data** → **Linked** → almacenamiento; localizar sistema de archivos `files` o el destino asignado | Sí |
| Permisos sobre ADLS | Poder listar el destino y, más adelante, escribir `product_data/products.csv` | Sí |
| Integración/pipelines | **Integrate** y **Manage** → conexiones/linked services disponibles; posibilidad de crear un pipeline | Sí |
| SQL serverless | En un script SQL, selector **Connect to: Built-in** | Sí |
| Archivos `sales_data/*.csv` precargados por `setup.ps1` | En **Data**, comprobar si existen en el contenedor `files` | Solo si el instructor quiere reproducir el estado íntegro del script; **no se usan** en el recorrido principal |
| Spark pool, SQL dedicado, Data Explorer/KQL y tablas de ejemplo | **Manage** → pools / recursos del workspace | No: **no desplegar** para este laboratorio |

Si falta algo necesario, abre únicamente el apartado correspondiente. **No ejecutes el script original**, ya que puede aprovisionar recursos adicionales y generar costes.

<details>
<summary>Falta acceso al workspace o a Synapse Studio</summary>

1. En el portal, confirma la suscripción y abre el workspace asignado.
2. En la página del recurso, selecciona **Open Synapse Studio** (o el acceso equivalente).
3. Si no aparece o recibes acceso denegado, solicita a IT acceso al workspace y los roles adecuados en Synapse. No crees otro workspace.
4. Vuelve a entrar y comprueba que aparecen **Data**, **Develop**, **Integrate**, **Monitor** y **Manage**.

</details>

<details>
<summary>Falta la conexión a ADLS Gen2 o el destino de archivos</summary>

1. Confirma con IT el nombre de la cuenta ADLS Gen2 y el filesystem autorizado (en el original, `files`).
2. En **Data → Linked**, busca la cuenta asociada. Si no existe, pide al instructor/administrador que cree o autorice el linked service a **Azure Data Lake Storage Gen2** en **Manage → Linked services**.
3. Verifica los permisos de lectura y escritura en el destino, y que el servicio de integración pueda acceder al almacenamiento.
4. Si el filesystem `files` no existe, solicita a IT que lo cree o utiliza el filesystem **ya asignado**; no crees contenedores en cuentas compartidas sin permiso.
5. La carpeta `product_data` podrá crearse como destino del pipeline si tu cuenta tiene permisos. No es necesario cargar productos de antemano.

</details>

<details>
<summary>Faltan permisos de pipeline, integración o SQL serverless</summary>

1. Abre **Integrate** y comprueba si puedes iniciar **Copy Data**.
2. En **Manage → Linked services**, confirma que puedes seleccionar una conexión al Data Lake; si no, solicita al administrador que la configure.
3. En **Develop**, abre un script SQL y comprueba que existe **Built-in** como motor de ejecución.
4. Si falla la publicación o ejecución, comunica el mensaje de error al instructor. Los permisos de Synapse y los de acceso al almacenamiento son independientes; ambos deben estar configurados.

</details>

<details>
<summary>Faltan los CSV que cargaba `setup.ps1` (solo para reproducir la preparación original)</summary>

1. **No bloquea este laboratorio**: el CSV de productos se descargará mediante Copy Data.
2. Si el instructor necesita también los datos originales de ventas, puede obtenerlos de la carpeta [`Allfiles/Labs/01`](https://github.com/MicrosoftLearning/mslearn-synapse/tree/master/Allfiles/Labs/01) del repositorio, bajo `files/`.
3. Un administrador puede subir los CSV al filesystem `files`, ruta `sales_data/`, desde el portal de Azure (cuenta de almacenamiento → **Containers** → filesystem → **Upload**) o una herramienta autorizada.
4. Comprobar que aparecen en **Data → Linked → files → sales_data**. No sobrescribir datos existentes.

</details>

**Resultado esperado:** el workspace, el destino ADLS Gen2, las conexiones y SQL serverless están operativos. Los componentes no utilizados pueden permanecer ausentes.

## 2. Recorrido por Synapse Studio

1. Desde el portal de Azure, abre tu workspace y selecciona **Open Synapse Studio**.
2. Identifica estas áreas del menú lateral (los nombres pueden mostrarse en inglés):
   - **Home:** acceso rápido.
   - **Data:** almacenamiento, bases de datos y archivos.
   - **Develop:** scripts SQL y notebooks.
   - **Integrate:** pipelines y Copy Data.
   - **Monitor:** estado de ejecuciones.
   - **Manage:** conexiones y configuración.
3. En **Data → Linked**, localiza el ADLS Gen2 que utilizarás y anota el nombre de la cuenta y del filesystem de destino.

**Resultado esperado:** localizas la cuenta ADLS y puedes navegar por las secciones principales de Studio.

## 3. Ingestar productos con Copy Data

**Origen CSV:** `https://raw.githubusercontent.com/MicrosoftLearning/mslearn-synapse/master/Allfiles/Labs/01/adventureworks/products.csv`  
**Destino esperado:** filesystem `files` (o el asignado), carpeta `product_data`, archivo `products.csv`.

1. En **Home → Ingest** abre **Copy Data**. Si ese acceso no aparece, prueba **Integrate → Copy Data** o **Integrate → + → Copy Data**; los menús pueden variar según la versión.
2. Selecciona **Built-in copy task** y **Run once now** cuando aparezcan.
3. En **Source**, crea una conexión de tipo **HTTP** (categoría **File**) con:
   - Nombre: `Products`.
   - Base URL: la dirección CSV indicada arriba.
   - Authentication: **Anonymous**.
   - Integration runtime: **AutoResolveIntegrationRuntime**.
   - Server certificate validation: **Enable**, si aparece.
4. En la configuración del origen, deja **Relative URL** vacío, usa **GET** y desactiva **Binary copy**. Previsualiza los datos cuando el asistente lo permita.
5. Formato de origen: **DelimitedText**, separador coma, fin de línea `\n`, **First row as header** activado, sin compresión.
6. En **Destination**, elige **Azure Data Lake Storage Gen2** y la conexión al almacenamiento **asignado**. Selecciona el filesystem `files` (o el que corresponda), carpeta `product_data` y archivo `products.csv`.
7. Formato de destino: **DelimitedText**, coma como separador, fin de línea `\n`, incluir encabezados, sin compresión. Mantén los demás valores predeterminados salvo indicación del instructor.
8. Asigna a la tarea el nombre **Copy products**. Revisa el resumen y finaliza la creación/publicación del pipeline. Si se solicita, ejecuta o desencadena la ejecución **una sola vez**.
9. Ve a **Monitor → Pipeline runs** y actualiza hasta ver **Succeeded**. Si falla, abre el detalle de la actividad y registra el error antes de repetir.
10. En **Integrate**, localiza el pipeline **Copy products**.

> Si el archivo ya existe por una ejecución previa, consulta al instructor antes de sobrescribirlo. En un workspace compartido, usa una carpeta de destino personal autorizada si así se ha configurado; adapta después la URL SQL a esa carpeta.

**Resultado esperado:** aparece una ejecución `Succeeded` y un pipeline `Copy products` en Synapse Studio.

## 4. Comprobar los datos ingeridos

1. Ve a **Data → Linked** y expande la cuenta ADLS y el filesystem de destino.
2. Abre la carpeta `product_data` y localiza `products.csv`.
3. En el menú contextual del archivo, selecciona **Preview** para ver sus columnas y registros. Cierra la vista previa.
4. Anota el nombre **real** de la cuenta de almacenamiento y el filesystem. Los necesitarás para SQL.

**Resultado esperado:** el archivo `products.csv` existe y su vista previa muestra los campos `ProductID`, `ProductName`, `Category` y `ListPrice`.

## 5. Consultar los datos con SQL serverless

1. Desde **Data**, abre el menú contextual de `products.csv` → **New SQL script → Select TOP 100 rows** (o crea un script en **Develop → + → SQL script**).
2. En **Connect to**, selecciona **Built-in**. No selecciones un pool SQL dedicado.
3. Ejecuta la consulta generada. Si necesitas escribirla manualmente, utiliza el siguiente ejemplo y **sustituye** `NOMBRE_CUENTA` y `NOMBRE_FILESYSTEM` por los reales. Cambia también la carpeta si utilizaste una personal.

```sql
SELECT TOP 100 *
FROM OPENROWSET(
    BULK 'https://NOMBRE_CUENTA.dfs.core.windows.net/NOMBRE_FILESYSTEM/product_data/products.csv',
    FORMAT = 'CSV',
    PARSER_VERSION = '2.0'
) AS filas;
```

4. Observa que, sin indicar encabezados, pueden aparecer columnas genéricas (`C1`, `C2`, etc.) y la primera fila puede contener los nombres de campo.
5. Corrige la lectura del encabezado y ejecuta:

```sql
SELECT TOP 100 *
FROM OPENROWSET(
    BULK 'https://NOMBRE_CUENTA.dfs.core.windows.net/NOMBRE_FILESYSTEM/product_data/products.csv',
    FORMAT = 'CSV',
    PARSER_VERSION = '2.0',
    HEADER_ROW = TRUE
) AS productos;
```

6. Agrupa los productos por categoría:

```sql
SELECT Category, COUNT(*) AS ProductCount
FROM OPENROWSET(
    BULK 'https://NOMBRE_CUENTA.dfs.core.windows.net/NOMBRE_FILESYSTEM/product_data/products.csv',
    FORMAT = 'CSV',
    PARSER_VERSION = '2.0',
    HEADER_ROW = TRUE
) AS productos
GROUP BY Category
ORDER BY ProductCount DESC;
```

7. Comprueba que se devuelven categorías con recuentos. Si la vista de resultados permite **Chart**, prueba una gráfica de columnas con `Category` y `ProductCount`.
8. Cambia el nombre del script a **Count Products by Category** y pulsa **Publish** si tienes permisos. Comprueba en **Develop** que se ha guardado.

**Resultado esperado:** la consulta devuelve productos con nombres de columnas correctos, la agregación produce un recuento por categoría y el script queda publicado si los permisos lo permiten.

## 6. Validación final

- [ ] He entrado en el workspace existente, sin aprovisionar otro.
- [ ] He identificado el almacenamiento ADLS Gen2 y el filesystem asignado.
- [ ] El pipeline **Copy products** se ha ejecutado correctamente.
- [ ] He comprobado el archivo `product_data/products.csv`.
- [ ] He ejecutado una consulta con SQL **Built-in**.
- [ ] He obtenido recuentos de productos por categoría.
- [ ] No he creado pools ni eliminado recursos compartidos.

### Si algo falla

| Síntoma | Comprobación y recuperación |
|---|---|
| No aparece el workspace | Suscripción, acceso al recurso y permisos con IT. |
| No aparece Data Lake o no permite escribir | Linked service, filesystem, ruta y permisos de identidad/integration runtime. |
| Falla Copy Data | Abre **Monitor → Pipeline runs → Activity runs**, lee el error y corrige solo la configuración implicada. |
| SQL devuelve acceso denegado | Comprueba la URL, el acceso al archivo y los permisos de SQL serverless sobre almacenamiento. |
| SQL devuelve archivo no encontrado | Verifica nombre de cuenta, filesystem, carpeta, archivo y estado del pipeline. |
| No puedes publicar | Guarda temporalmente el texto de la consulta y pide al instructor que revise permisos de publicación. |

## Limpieza segura y cierre

**No elimines** el resource group, workspace, ADLS, linked services ni pools. No borres el archivo ni el pipeline si son compartidos. Si el instructor confirma que creaste un pipeline o carpeta exclusivamente personal, sigue sus instrucciones para retirarlos; de lo contrario, déjalos intactos.

**Conclusión:** has realizado una ingesta sencilla con un pipeline de Synapse y has consultado el archivo resultante con SQL serverless, sin necesidad de aprovisionar motores adicionales.

---

## Referencias y límites de validación

- [Laboratorio original Microsoft Learning](https://github.com/MicrosoftLearning/mslearn-synapse/blob/master/Instructions/Labs/01-Explore-Azure-Synapse.md).
- [Script original de preparación `setup.ps1`](https://github.com/MicrosoftLearning/mslearn-synapse/blob/master/Allfiles/Labs/01/setup.ps1).
- [Documentación de Azure Cloud Shell](https://learn.microsoft.com/azure/cloud-shell/overview).
- [Documentación de Azure Synapse Analytics](https://learn.microsoft.com/azure/synapse-analytics/).

**Validación pendiente antes de impartir:** confirmar nombres exactos de workspace, cuenta y filesystem; permisos de publicación, ejecución y escritura; acceso al CSV público; ubicación final por alumno; botones disponibles en el tenant; y tiempo real de ejecución. Los enlaces externos han sido comprobados, pero esta adaptación **todavía no se ha ejecutado de extremo a extremo** en el workspace del curso.
