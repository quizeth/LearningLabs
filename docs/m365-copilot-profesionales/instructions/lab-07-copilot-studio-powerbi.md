# Laboratorio 07 – Conecta Copilot Studio con Power BI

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
| Prerrequisitos | Haber completado el Laboratorio 06; tener acceso al área de trabajo asignada, Power BI Desktop y Copilot Studio |
| Entorno | Power BI Desktop · Power BI Service/Fabric · Microsoft Copilot Studio |
| Excel de origen | `202620 - Elly Maersk.xlsx`, compartido por separado; hoja `Listado` |
| Plantilla | [Descargar `elly-maersk-analisis-minimo-v1.0.pbit`](../files/lab-07-powerbi/plantilla/elly-maersk-analisis-minimo-v1.0.pbit) |
| Especificación | [Consultar el modelo semántico](../files/lab-07-powerbi/modelo/modelo-semantico-especificacion-v1.0.md) |
| Habilidad DAX | <a href="../files/lab-07-powerbi/habilidad/elly-maersk-dax-skill-v1.0.md" download>Descargar archivo editable (.md)</a> |
| Pruebas | [Consultar la batería de pruebas](../files/lab-07-powerbi/pruebas/pruebas-agente-v1.0.md) |

> **Antes de empezar:** el área de trabajo de Power BI y el entorno de Copilot Studio son los asignados a tu cuenta para el curso; sus nombres pueden variar. El kit v1.0 debe abrirse y actualizarse con el Excel real antes de impartir el laboratorio. Si la plantilla no carga datos, detente y avisa a la persona instructora.

> **Alcance de la versión 1.0:** el modelo contiene movimientos, tipos, grúas y una ventana temporal global. No incluye CMPH, twins, ciclos, turnos ni causas de rendimiento. No calcules ni estimes esas métricas.

## Escenario

El agente del laboratorio anterior conoce reglas documentadas, pero conocer una definición no equivale a disponer del valor actual de una métrica. En este laboratorio, Power BI proporciona las cifras y Copilot Studio coordina la conversación y consulta el modelo semántico de solo lectura.

La especificación identifica el modelo como `Elly Maersk - Analisis minimo`. Los identificadores del área de trabajo y del modelo dependen de tu publicación; complétalos en la habilidad después de publicar y antes de añadirla al agente.

## Tarea 1 – Prepara y comprueba el modelo

### Paso 1

En Windows, crea la carpeta `C:\LABS`. Copia en ella el Excel compartido por el curso con el nombre exacto:

```text
C:\LABS\202620 - Elly Maersk.xlsx
```

Comprueba que el libro contiene la hoja `Listado`. No uses otro Excel ni cambies el nombre del archivo.

### Paso 2

Descarga y abre la plantilla [elly-maersk-analisis-minimo-v1.0.pbit](../files/lab-07-powerbi/plantilla/elly-maersk-analisis-minimo-v1.0.pbit) con Power BI Desktop. También puedes usar **Archivo > Importar > Plantilla de Power BI** si esa opción aparece en tu versión.

### Paso 3

Acepta la carga y actualiza los datos. Si Power BI solicita una ruta, selecciona `C:\LABS\202620 - Elly Maersk.xlsx`.

Si aparece un error, revisa la ruta, el nombre del Excel y la hoja `Listado`. No edites consultas, relaciones ni medidas para corregirlo; si el error persiste, avisa a la persona instructora.

### Paso 4

En la vista **Modelo**, confirma que aparecen las tablas `Movimientos` y `_Measures`. No modifiques sus relaciones ni las medidas gobernadas.

En el informe, abre la página `Resumen operativo` y comprueba que los visuales muestran datos. La medida principal es `[Total Movimientos]`; las medidas adicionales son `[Movimientos Load]`, `[Movimientos Discharge]`, `[Grúas distintas]`, `[Primer Ref Time]`, `[Último Ref Time]` y `[Ventana temporal (h)]`.

Comprueba que `[Total Movimientos]` coincide con la tarjeta del informe. Solo espera que sea igual a la suma de Load y Discharge cuando todos los registros pertenezcan a uno de esos dos tipos.

### Paso 5

Guarda una copia `.pbix` con un nombre que incluya el laboratorio y tu alias de curso, por ejemplo:

```text
Elly-Maersk-L07-cquijano.pbix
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

Abre Microsoft Copilot Studio con la misma cuenta del curso. Entra en el entorno de Copilot Studio asignado por la persona instructora.

### Paso 2

Crea un agente para este laboratorio o abre el agente inicial que haya proporcionado la persona instructora. Si creas uno, usa este nombre:

```text
Asistente de análisis operativo - Power BI
```

### Paso 3

Configura las instrucciones del agente para que:

```text
1. Responda en español y de forma concisa.
2. Use las fuentes de conocimiento para explicar reglas y definiciones documentadas.
3. Use la herramienta de Power BI para cualquier cifra actual solicitada.
4. Base cada cifra exclusivamente en el resultado devuelto por la herramienta; nunca la estime.
5. Distinga observaciones cuantitativas de interpretaciones.
6. No presente una diferencia o correlación como una causa demostrada.
7. Indique que la versión 1.0 no contiene CMPH, twins, ciclos ni turnos.
8. Rechace solicitudes fuera del alcance del análisis.
```

Añade como fuentes de conocimiento el prompt inicial del curso y la [especificación del modelo semántico](../files/lab-07-powerbi/modelo/modelo-semantico-especificacion-v1.0.md). Así el agente podrá explicar reglas y definiciones sin usar la herramienta para inventar valores.

### Paso 4

Añade la herramienta **Power BI: Ejecutar una consulta en un conjunto de datos** o su equivalente de consulta de solo lectura. No añadas acciones que escriban o actualicen datos.

Si la herramienta no está disponible, detente y avisa a la persona instructora. No la sustituyas por una acción de escritura ni por otra fuente no aprobada.

### Paso 5

En la configuración de la herramienta, selecciona el área de trabajo asignada y el modelo semántico que publicaste en la Tarea 2. Usa el modelo procedente de `elly-maersk-analisis-minimo-v1.0.pbit`, identificado en la especificación como `Elly Maersk - Analisis minimo`.

Anota los identificadores reales del área de trabajo y del modelo que vas a usar. Si no puedes identificarlos desde Power BI Service, pide ayuda a la persona instructora; no uses identificadores de ejemplo ni de otra persona.

### Paso 6

Descarga el archivo [elly-maersk-dax-skill-v1.0.md](../files/lab-07-powerbi/habilidad/elly-maersk-dax-skill-v1.0.md) y completa los campos `ID del área de trabajo` e `ID del modelo semántico` con los identificadores que anotaste en el paso anterior. Añádelo como habilidad DAX en **Habilidades (Skills)** o usa la opción de importación de habilidades disponible en tu entorno.

Si el entorno no permite importar este archivo como habilidad, detente y avisa a la persona instructora. La habilidad usa las medidas y columnas aprobadas; no cambies sus nombres ni añadas consultas sobre métricas que no existan en la versión 1.0.

### Paso 7

Guarda los cambios y abre el panel de pruebas del agente.

### Resultado esperado

✅ El agente usa conocimiento para explicar reglas y definiciones, y una herramienta de solo lectura para consultar cifras actuales.

✅ La herramienta está conectada a tu modelo publicado y la habilidad DAX está disponible.

## Tarea 4 – Prueba conocimiento, datos y límites

Realiza las pruebas de la [batería del agente](../files/lab-07-powerbi/pruebas/pruebas-agente-v1.0.md) en conversaciones nuevas. Comprueba estos comportamientos:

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

## Limpieza

> **Realiza estos pasos solo si te lo indica la persona instructora.**

1. Conserva el agente y el modelo si se utilizarán en otra actividad.
2. Si se solicita limpieza, elimina únicamente el agente creado para este laboratorio.
3. Elimina del área de trabajo solo tu informe y tu modelo semántico, identificados por el nombre único que usaste al guardar el archivo.
4. No elimines el Excel original ni los archivos compartidos del kit.

## Ideas clave

- El conocimiento explica reglas; el modelo semántico proporciona cifras actuales.
- Las medidas gobernadas ayudan a que el agente no improvise cálculos.
- Una diferencia observada en Power BI no demuestra por sí sola su causa.
- La versión 1.0 excluye CMPH, twins, ciclos, turnos y causalidad.

## Recursos adicionales

- [Guía del kit del Laboratorio 07](../files/lab-07-powerbi/guia-del-kit.md)
- [Especificación del modelo semántico](../files/lab-07-powerbi/modelo/modelo-semantico-especificacion-v1.0.md)
- [Pruebas mínimas del agente](../files/lab-07-powerbi/pruebas/pruebas-agente-v1.0.md)
