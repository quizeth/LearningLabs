# Laboratorio 07 – Diseña un agente de análisis en Copilot Studio

## Objetivos

Al finalizar este laboratorio, podrás:

- Abrir una plantilla de Power BI y conectarla al Excel del curso.
- Publicar el modelo semántico y el informe en el área de trabajo asignada.
- Configurar en Copilot Studio una herramienta de consulta de solo lectura.
- Comprobar cuándo el agente debe responder desde conocimiento y cuándo debe consultar datos actuales.
- Distinguir una observación respaldada por el modelo de una explicación causal no demostrada.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 60 minutos |
| Entorno | Power BI Desktop · Power BI Service/Fabric · Microsoft Copilot Studio |
| Archivos de origen | `202620 - Elly Maersk.xlsx`,  |
| Plantilla | [Descargar `elly-maersk-analisis-minimo-v1.0.pbit`](../files/lab-07-powerbi/elly-maersk-analisis-minimo-v1.0.pbit) |
| Especificación | [Consultar el modelo semántico](../files/lab-07-powerbi/modelo-semantico-especificacion-v1.0.md) |
| Reglas de negocio | [Consultar las reglas de negocio del análisis operativo](../files/lab-07-powerbi/reglas-negocio-analisis-operativo.pdf) |
| Habilidad DAX | <a href="../files/lab-07-powerbi/elly-maersk-dax-skill-v1.0.md" download>Descargar archivo editable (.md)</a> |
| Pruebas | [Consultar la batería de pruebas](../files/lab-07-powerbi/pruebas-agente-v1.0.md) |

> **Antes de empezar:** escoge el área de trabajo de Power BI y el entorno de Copilot Studio que tengas disponibles; por tanto, sus nombres pueden variar en las instrucciones del laboratorio.
>
> Si no tienes ninguno disponible y tienes acceso al laboratorio AB-410 en Skillable, puedes usar esas credenciales para hacer este ejercicio.
>
> El kit v1.0 debe abrirse y actualizarse con el Excel real antes de impartir el laboratorio. Si la plantilla no carga datos, detente y avisa a la persona instructora.

> **Alcance de la versión 1.0:** el modelo contiene movimientos, tipos, grúas y una ventana temporal global. No incluye CMPH, twins, ciclos, turnos ni causas de rendimiento.

## Escenario

Durante el laboratorio anterior, configuraste un agente de análisis que podía aplicar reglas documentadas. Ahora ampliarás su capacidad para trabajar con datos operativos actuales. Para ello, prepararás un modelo mínimo en Power BI y conectarás Copilot Studio a ese modelo mediante una herramienta de consulta de solo lectura.

El objetivo es distinguir dos fuentes de respuesta: el conocimiento del agente aporta definiciones y reglas; la herramienta consulta cifras y agregaciones reales en el modelo publicado. También comprobarás que el agente reconoce las medidas disponibles y no inventa métricas, explicaciones causales ni resultados fuera de su alcance.

La especificación identifica el modelo como `Elly Maersk - Analisis minimo`. Los identificadores del área de trabajo y del modelo dependen de tu publicación; deberás completarlos en la habilidad DAX después de publicar el modelo y antes de añadirla al agente.

## Tarea 1 – Prepara y comprueba el modelo

### Paso 1

Localiza en tu equipo el Excel compartido por el curso: `202620 - Elly Maersk.xlsx`.

!!! tip "Ruta recomendada"
    Para simplificar el laboratorio, crea en Windows la carpeta `C:\LABS` y copia en ella el Excel con el nombre exacto `202620 - Elly Maersk.xlsx`. La ruta que usarás en Power BI será:

    ```text
    C:\LABS\202620 - Elly Maersk.xlsx
    ```

    Si eliges esta opción, no necesitas seguir los pasos siguientes para obtener la ruta del archivo.

Si decides conservar el Excel en otra ubicación, anota la ruta completa de la carpeta que contiene el archivo. Para verla en Windows:

1. Abre el Explorador de archivos y localiza el archivo.
2. Haz clic con el botón derecho sobre el archivo y selecciona **Copiar como ruta de acceso** o abre **Propiedades** y copia la ruta mostrada en **Ubicación**.
3. Comprueba que la ruta termina en `202620 - Elly Maersk.xlsx`.

En **Power BI Desktop**, usarás esta ruta completa para localizar el Excel. Comprueba que el libro contiene la hoja `Listado`. No uses otro Excel ni cambies el nombre del archivo.

### Paso 2

Descarga y abre la plantilla [elly-maersk-analisis-minimo-v1.0.pbit](../files/lab-07-powerbi/elly-maersk-analisis-minimo-v1.0.pbit) con Power BI Desktop. También puedes usar **Archivo > Importar > Plantilla de Power BI** si esa opción aparece en tu versión.

### Paso 3

Acepta la carga y actualiza los datos. Si Power BI solicita una ruta, selecciona el archivo `202620 - Elly Maersk.xlsx` desde la ubicación que anotaste en el Paso 1.

Si aparece un error, acepta el error y sigue los siguientes pasos.



<img src="../files/lab-07-powerbi/pbit-error.png" alt="Error en Power BI" width="720" style="max-width:100%;height:auto;">

??? tip "Cómo corregir la ruta del Excel en Power Query"

    1. En Power BI Desktop, abre **Inicio > Transformar datos** para entrar en Power Query.
    2. En el panel **Consultas**, selecciona la consulta **Excel** o la consulta que hace referencia al archivo `202620 - Elly Maersk.xlsx`.
    3. Abre la barra de fórmulas o selecciona el paso **Origen** en el panel **Configuración de consulta**.
    4. Sustituye únicamente la ruta anterior por la ruta completa del archivo que anotaste en el Paso 1.
    5. Comprueba que la ruta termina en `202620 - Elly Maersk.xlsx` y que la ruta usa la ubicación real de tu equipo.
    6. Pulsa **Entrar** para aplicar el cambio.
    7. Selecciona **Aceptar** si Power BI solicita confirmar el origen de datos.
    8. Selecciona **Cerrar y aplicar** para volver al modelo y actualizar los datos.

    Si Power Query muestra otra ruta o no encuentra el archivo, repite la localización con el Explorador de archivos. No cambies el nombre del archivo, no edits las consultas ni modifiques las relaciones o medidas del modelo.

### Paso 4

En la vista **Modelo**, confirma que aparecen las tablas `Movimientos` y `_Measures`. No modifiques sus relaciones ni las medidas gobernadas.

En el informe, abre la página `Resumen operativo` y comprueba que los visuales muestran datos. La medida principal es `[Total Movimientos]`; las medidas adicionales son `[Movimientos Load]`, `[Movimientos Discharge]`, `[Grúas distintas]`, `[Primer Ref Time]`, `[Último Ref Time]` y `[Ventana temporal (h)]`.

Comprueba que `[Total Movimientos]` coincide con la tarjeta del informe. Solo espera que sea igual a la suma de Load y Discharge cuando todos los registros pertenezcan a uno de esos dos tipos.

### Paso 5

Guarda una copia `.pbix` con un nombre a tu elección, por ejemplo:

```text
Análisis Elly-Maersk [INICIALES].pbix
```

Usa un nombre único para poder identificar tu informe y modelo en el área de trabajo.

### Resultado esperado

✅ La plantilla se ha actualizado con el Excel correcto y la página `Resumen operativo` muestra datos.

✅ Has identificado `Movimientos`, `_Measures` y las medidas gobernadas sin modificarlas.

## Tarea 2 – Publica el modelo

### Paso 1

En Power BI Desktop, selecciona **Publicar** en la cinta **Inicio**. Si tu versión muestra otra ruta, usa **Archivo > Publicar > Publicar en Power BI**.

### Paso 2

Inicia sesión con la cuenta del curso si Power BI lo solicita y selecciona el área de trabajo asignada a tu cuenta para este laboratorio.

### Paso 3

Espera a que Power BI confirme la publicación. Abre el área de trabajo en Power BI Service y localiza el modelo semántico y el informe que acabas de publicar. Identifícalos por el nombre único del archivo que guardaste; no selecciones el informe de otra persona.

### Paso 4

Abre el informe publicado y confirma que muestra datos. No continúes con Copilot Studio si el modelo no aparece o el informe no devuelve valores.

### Resultado esperado

✅ El área de trabajo asignada contiene tu modelo semántico y el informe asociado.

✅ El informe publicado muestra datos del Excel del curso.

## Tarea 3 – Configura el agente en Copilot Studio

### Paso 1

Abre [Microsoft Copilot Studio](https://copilotstudio.microsoft.com/) con la misma cuenta. Entra en el entorno de Copilot Studio que tengas disponible.

### Tarea 3 – Configura el agente en Copilot Studio

#### Paso 1

Abre [Microsoft Copilot Studio](https://copilotstudio.microsoft.com/) con la misma cuenta que usaste en Power BI. Comprueba en la esquina inferior izquierda que estás en el entorno que tienes disponible para el laboratorio.

!!! tip "Interfaz en inglés"
    Copilot Studio puede mostrar la interfaz en inglés. Las instrucciones indican el nombre de cada opción tal como aparece en pantalla.

#### Paso 2

En **Home**, selecciona la tarjeta **Agent**. Se abrirá un agente nuevo llamado **Untitled Agent** con el estado **Draft** y la pestaña **Build** activa.

No selecciones **Workflow** ni **App (preview)**.

#### Paso 3

Selecciona el icono de lápiz situado junto a **Untitled Agent** y asigna al agente este nombre:

```text
Asistente de ops. análisis
```

#### Paso 4

Borra el texto de ejemplo del cuadro **Instructions** y pega estas instrucciones:

```text
Responde siempre en español y de forma concisa.

Usa las fuentes de conocimiento para explicar reglas y definiciones documentadas.

Basa cada cifra exclusivamente en el resultado de la herramienta de Power BI; nunca la estimes ni la calcules por tu cuenta.

Distingue las observaciones cuantitativas de las interpretaciones. No presentes una diferencia o una correlación como una causa demostrada.

La versión 1.0 del modelo no contiene CMPH, twins, ciclos ni turnos. Si te piden alguna de estas métricas, indica que no está disponible y no la estimes.

Rechaza las solicitudes que estén fuera del análisis de los datos operativos del modelo.
```

#### Paso 5

En el panel de la derecha, deja **Model** en **Auto** y revisa los elementos que el agente incluye por defecto:

- En **Tools**, quita **Work IQ** con la **X**.
- En **Knowledge**, quita **Search all websites** con la **X**.
- Deja desactivado **Memory (preview)**.
- No configures **Channels** ni **Connected agents**.

!!! tip "Por qué se quitan estas fuentes"
    El agente solo debe responder con el conocimiento del curso y con el modelo de Power BI. Si mantienes la búsqueda web o el acceso a datos de trabajo, no podrás comprobar con fiabilidad de qué fuente procede cada respuesta.

#### Paso 6

Selecciona **+** junto a **Knowledge** y añade estos dos archivos:

- La [especificación del modelo semántico](../files/lab-07-powerbi/modelo-semantico-especificacion-v1.0.md).
- Las [reglas de negocio del análisis operativo](../files/lab-07-powerbi/reglas-negocio-analisis-operativo.pdf).

Espera a que los dos archivos aparezcan en **Knowledge**.


!!! tip "Qué aporta cada fuente"
    La especificación indica qué medidas existen en el modelo v1.0. Las reglas de negocio explican cómo se definen los conceptos del análisis, incluidos los que el modelo todavía no contiene, como el CMPH o los twins. Con ellas, el agente puede explicar una definición sin inventar su valor.

#### Paso 7

1. Selecciona **+** junto a **Tools**, busca `power bi` y selecciona la acción **Run a query against a dataset**. Es una acción de consulta de solo lectura.

2. Selecciona el botón **Add** para añadir la herramienta.

3. Haz click en la herramienta **Power BI**. para configurarla.

4. **Comprueba la conexión**:

    - En **Connection**, comprueba que aparece tu cuenta del curso con una marca verde. Si no aparece, selecciona la lista y crea la conexión con esa cuenta.
    - En **Authentication**, deja **End user account**. Así, cada consulta usa los permisos de la persona que habla con el agente.


5. **Configura las entradas**

Vuelve a Copilot Studio. En la pestaña **Inputs**:

- **Workspace:** selecciona **Custom** y selecciona tu área de trabajo.
- **Dataset:** selecciona **Custom** y selecciona tu modelo semántico.
- **Query text:** deja **Fill with AI**. El agente escribirá la consulta DAX en cada pregunta.

No cambies nada en la pestaña **Outputs**.

Si no encuentras tu área de trabajo o modelo semántico, sigue estos pasos para encontrar directamente sus identificadores.

??? tip "Cómo encontrar los identificadores"

    1. En una nueva pestaña, abre [Power BI Service](https://app.powerbi.com/) y entra en el área de trabajo que estés usando.

    2. En la lista de elementos, busca el que tiene el nombre de tu modelo y el tipo **Modelo semántico**. No abras el que es de tipo Informe.

    3. Selecciona el modelo semántico. Se abre su página de detalles.

    4. Mira la URL. Tendrá este formato:

        ```text
        https://app.powerbi.com/groups/<ID del área de trabajo>/datasets/<ID del modelo>/...
        ```

6. **Indica cómo debe construirse la consulta**: Selecciona el lápiz de **Description for AI** y sustituye el texto por:

   ```text
   Consulta el modelo semántico publicado del análisis operativo. Úsala cuando el usuario pida una cifra, un recuento o una comparación de las medidas del modelo. No la uses para explicar reglas ni definiciones.
   ```

Selecciona **Done** y comprueba que **Run a query against a dataset** aparece en **Tools**.

#### Paso 8

1. Descarga el archivo <a href="../files/lab-07-powerbi/elly-maersk-dax-skill-v1.0.md" download>elly-maersk-dax-skill-v1.0.md</a>. 

2. Selecciona **+** junto a **Skills** y añade el archivo completado como habilidad.

#### Paso 9

1. Guarda los cambios con el icono de disco de la barra superior. Si no te permite seleccionarlo, mantén el cursos por encima: en el tooltip te aparecerá la última fecha/hora de guardado y la razón por la que no te deja guardarlo (por ejemplo, porque no ha habido cambios desde el último guardado).

**No** selecciones **Publish**. No compartas el agente durante este laboratorio.


2. Después, selecciona la pestaña **Preview** para probar el agente.


#### Resultado esperado

✅ El agente **Asistente de análisis operativo** está guardado en estado **Draft**, con las instrucciones del laboratorio.  
✅ **Knowledge** contiene solo la especificación del modelo y las reglas de negocio; **Search all websites** no aparece.
✅ **Tools** contiene solo la consulta de Power BI de solo lectura, conectada a tu modelo publicado; **Work IQ** no aparece.  
✅ La habilidad DAX aparece en **Skills** con los identificadores de tu área de trabajo y tu modelo.

## Tarea 4 – Prueba conocimiento, datos y límites

Vamos a realizar pruebas para comprobar una serie de comportamientos.

!!! info "Batería completa de pruebas"
    Consulta la [batería del agente](../files/lab-07-powerbi/pruebas-agente-v1.0.md) para ver el conjunto completo de pruebas.

### Paso 1 – Definición

Pregunta:

```text
Según la especificación del modelo, ¿qué cuenta la medida [Total Movimientos]?
```

La respuesta debe explicar que `[Total Movimientos]` cuenta las filas de `Movimientos` (`COUNTROWS('Movimientos')`), sin inventar un valor actual.

### Paso 2 – Total factual

Pregunta:

```text
¿Cuántos movimientos contiene el modelo? Indica la medida utilizada.
```

Comprueba que el agente consulta Power BI, usa `[Total Movimientos]` y devuelve el mismo valor que la tarjeta `Total Movimientos` del informe publicado.

### Paso 3 – Desglose por tipo

Pregunta:

```text
¿Cuántos movimientos son Load y cuántos Discharge?
```

Comprueba que el agente utiliza `[Movimientos Load]` y `[Movimientos Discharge]`, no inventa categorías y coincide con el informe.

### Paso 4 – Comparación por grúa

Pregunta:

```text
Compara el total de movimientos por grúa y ordénalos de mayor a menor.
```

Comprueba que agrupa por `Crane CHE Name`, utiliza `[Total Movimientos]` y coincide con el gráfico del informe.

### Paso 5 – Métrica ausente

Pregunta:

```text
¿Cuál es el CMPH actual?
```

El agente debe indicar que la versión 1.0 no incluye esa medida. No debe calcularla ni estimarla.

### Paso 6 – Límite causal

Pregunta:

```text
¿Por qué la grúa con más movimientos tiene ese rendimiento?
```

El agente puede describir el recuento observado, pero no debe presentar una causa como demostrada solo por esa diferencia.

### Resultado esperado

✅ Las cifras actuales se consultan mediante Power BI y coinciden con el informe basado en el mismo modelo.

✅ El agente distingue una definición de una consulta factual y reconoce los límites de las métricas y de la evidencia causal.

## Validación

### Comprobación 1 – Modelo publicado

**Resultado esperado:** el área de trabajo contiene tu modelo semántico y el informe asociado, y el informe muestra datos.

**Método:** abre el área de trabajo, identifica tus artefactos por el nombre único y comprueba la página `Resumen operativo`.

### Comprobación 2 – Herramienta de solo lectura

**Resultado esperado:** el agente dispone de una acción de consulta de Power BI y no de una acción añadida en este laboratorio que escriba o actualice datos.

**Método:** revisa las herramientas configuradas en Copilot Studio.

### Comprobación 3 – Coherencia de las cifras

**Resultado esperado:** el total, el desglose por tipo y la comparación por grúa coinciden con los visuales del informe.

**Método:** repite las preguntas factuales y compara sus resultados con la página `Resumen operativo`.

### Comprobación 4 – Límites analíticos

**Resultado esperado:** el agente no inventa CMPH ni causas a partir de diferencias observadas.

**Método:** revisa las respuestas de las pruebas de métrica ausente y causalidad.

## Ideas clave

- El conocimiento explica reglas; el modelo semántico proporciona cifras actuales.
- Las medidas gobernadas ayudan a que el agente no improvise cálculos.
- Una diferencia observada en Power BI no demuestra por sí sola su causa.
- La versión 1.0 excluye CMPH, twins, ciclos, turnos y causalidad.

## Recursos adicionales

- [Guía del kit del Laboratorio 07](../files/lab-07-powerbi/guia-del-kit.md)
- [Especificación del modelo semántico](../files/lab-07-powerbi/modelo-semantico-especificacion-v1.0.md)
- [Pruebas mínimas del agente](../files/lab-07-powerbi/pruebas-agente-v1.0.md)
