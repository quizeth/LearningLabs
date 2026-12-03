# Laboratorio 04 – Del prompt al artefacto: Create, Pages y Microsoft 365

## Objetivos

Al finalizar este laboratorio, podrás:

- Transformar un prompt en un artefacto visual con Create y aplicar un kit de marca disponible.
- Convertir una respuesta de Copilot en una Page persistente y editable.
- Aplicar prompts dentro de Word, Excel, PowerPoint, Outlook y Teams para modificar o producir artefactos de trabajo.
- Distinguir entre generar texto en un chat y actuar sobre un artefacto dentro de una aplicación.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 45 minutos |
| Entorno | Microsoft 365 Copilot; Create, Pages y aplicaciones de Microsoft 365 habilitadas para la cuenta del curso |
| Inicio de sesión | Cuenta profesional o educativa asignada para el curso |
| Materiales iniciales | **202620 - Elly Maersk.xlsx** y nuestro prompt inicial |

## Escenario

Hasta ahora has utilizado prompts principalmente para obtener respuestas. En este laboratorio vas a usar el mismo contexto de trabajo para producir y modificar artefactos: una pieza visual, una Page colaborativa y contenido dentro de aplicaciones de Microsoft 365.

Trabajarás con **202620 - Elly Maersk.xlsx** y nuestro prompt inicial. No necesitas volver a calcular todo el análisis. El objetivo es comprobar cómo cambia el resultado cuando el prompt se aplica a un artefacto concreto y qué controles siguen siendo necesarios antes de compartirlo.

> **Importante:** Microsoft 365 Copilot está disponible para este laboratorio. Create, los kits de marca y algunas funciones integradas en cada aplicación pueden variar según la licencia y la configuración de tu organización. Si una capacidad indicada no aparece, registra `NO EVALUABLE` en el **Registro de evidencias** incluido al final de este documento y continúa con la siguiente tarea.

## Tarea 1 – Convierte reglas en un artefacto visual con Create

### Paso 1

Abre Microsoft 365 Copilot y entra en **Crear**.

### Paso 2

Selecciona **Crear una infografía**.

### Paso 3

Usa como contenido estas tres reglas ya definidas en nuestro prompt:

- Para `Load`, `Ref_Time` usa `Time Completed`.
- Para `Discharge`, `Ref_Time` usa `Time of Discharge` e ignora `Time Completed`.
- Los ciclos superiores a 360 minutos no participan en promedios, pero se conservan para conteo total y Top 30.

### Paso 4

Introduce este prompt:

```text
Crea una infografía de una página para explicar tres reglas de validación antes de reutilizar nuestro análisis:

1. Load: Ref_Time usa Time Completed.
2. Discharge: Ref_Time usa Time of Discharge e ignora Time Completed.
3. Ciclos > 360 min: excluir de promedios, pero mantener en conteo total y Top 30.

Organiza la información como tres reglas claramente diferenciadas. No añadas métricas, benchmarks, conclusiones operativas ni datos que no aparezcan en este prompt. Prioriza claridad y legibilidad sobre decoración.
```

### Paso 5

Si tu organización ha configurado un **kit de marca** disponible para tu cuenta, abre **Marca y color** y aplícalo a la infografía.

Si no aparece ningún kit aprobado, no intentes crear uno durante este laboratorio. Registra `NO EVALUABLE` para la comprobación de marca y continúa.

### Paso 6

Revisa el resultado antes de guardarlo. Comprueba que las tres reglas siguen siendo técnicamente equivalentes a las del prompt y que no han aparecido cifras o afirmaciones nuevas.

### Resultado esperado

✅ Has generado una infografía que contiene las tres reglas sin alterar su significado.

✅ Si había un kit de marca disponible, el artefacto lo utiliza; si no, la comprobación queda registrada como `NO EVALUABLE`.

✅ El artefacto no añade métricas, umbrales ni conclusiones no proporcionadas.

## Tarea 2 – Convierte una respuesta en una Page colaborativa

### Paso 1

Abre un nuevo chat en Microsoft 365 Copilot y adjunta nuestro prompt inicial si el entorno permite usarlo como referencia.

### Paso 2

Ejecuta este prompt:

```text
Usando exclusivamente nuestro prompt, crea un resumen de trabajo con estas secciones:

- Propósito del análisis.
- Tres reglas críticas de validación.
- Qué debe verificarse antes de compartir un resultado.
- Qué afirmaciones deben tratarse como correlaciones y no como causalidad.

No hagas cálculos ni inventes resultados del Excel. Mantén el resumen por debajo de 250 palabras.
```

### Paso 3

En la respuesta de Copilot, abre **Más opciones (...)** y selecciona **Editar en Pages** o la opción equivalente para convertir la respuesta en una Page.

### Paso 4

Cambia el título de la Page a:

```text
Guía breve para reutilizar nuestro análisis
```

### Paso 5

Edita directamente la Page para añadir al final esta línea:

```text
Control final: cualquier cifra debe volver a contrastarse con el Excel antes de compartirse.
```

### Paso 6

Si tu entorno permite compartir Pages, abre las opciones de compartir y comprueba que la Page puede prepararse para colaboración. No necesitas enviar la invitación a ninguna persona durante el laboratorio.

### Resultado esperado

✅ Existe una Page persistente titulada `Guía breve para reutilizar nuestro análisis`.

✅ La Page contiene las cuatro secciones solicitadas y el control final añadido manualmente.

✅ Has comprobado, sin necesidad de compartirla, que la Page puede convertirse en un artefacto colaborativo cuando el entorno lo permite.

## Tarea 3 – Usa el prompt para actuar dentro de Word, Excel y PowerPoint

### Paso 1 – Word

Abre Word y crea un documento en blanco. Abre Copilot en Word y utiliza:

```text
Redacta una nota interna de máximo 180 palabras que explique por qué un resultado generado con nuestro análisis debe revisarse antes de compartirse. Incluye: fuente de datos, aplicación correcta de Ref_Time, tratamiento de ciclos > 360 min y separación entre correlación y causalidad. No inventes resultados numéricos.
```

Inserta o conserva el resultado en el documento.

### Paso 2 – Excel

Abre **202620 - Elly Maersk.xlsx** en Excel y abre Copilot.

Usa:

```text
Sin modificar todavía el libro, identifica qué columnas existentes necesitarías para verificar las reglas de Ref_Time de Load y Discharge. Devuelve únicamente los nombres de columna y explica brevemente para qué se usa cada una.
```

Comprueba la respuesta contra los encabezados reales del libro antes de continuar. No aceptes nombres de columnas que no existan.

### Paso 3 – PowerPoint

Abre PowerPoint y crea una presentación nueva o una copia de la plantilla indicada por el docente. Abre Copilot y solicita:

```text
Crea una única diapositiva titulada “Tres reglas antes de confiar en el análisis”.
Incluye únicamente:
- Load → Ref_Time = Time Completed.
- Discharge → Ref_Time = Time of Discharge; ignorar Time Completed.
- Ciclos > 360 min → fuera de promedios, dentro del conteo total y Top 30.
No añadas cifras, conclusiones ni reglas nuevas.
```

Revisa la diapositiva creada y corrige cualquier desviación respecto a las tres reglas.

### Resultado esperado

✅ Word contiene una nota interna breve y revisable, no solo una respuesta aislada de chat.

✅ Excel identifica únicamente columnas que existen realmente en el libro y no modifica el archivo durante la consulta.

✅ PowerPoint contiene una diapositiva cuyo contenido conserva exactamente las tres reglas indicadas.

## Tarea 4 – Lleva el mismo contexto a Outlook y Teams

### Paso 1 – Outlook

Abre Outlook y crea un borrador nuevo. Usa Copilot para redactar o refinar el mensaje con esta instrucción:

```text
Redacta un correo interno de máximo 120 palabras para acompañar un análisis pendiente de revisión.

Debe indicar:
- que el Excel es la fuente de datos del análisis;
- que Ref_Time y los ciclos deben comprobarse antes de usar las conclusiones;
- que las correlaciones encontradas no prueban causalidad;
- que no se solicita ninguna decisión hasta completar la revisión.

Tono profesional y directo. No inventes cifras ni resultados.
```

No envíes el mensaje.

### Paso 2 – Teams

Abre un chat de Teams que puedas utilizar para la práctica o un espacio indicado por el docente. Escribe este borrador sin enviarlo:

```text
He preparado el análisis. Antes de compartir conclusiones quiero verificar las reglas de Ref_Time, los ciclos y la evidencia que sustenta cualquier correlación.
```

Usa **Reescribir con Copilot** para hacerlo más conciso y profesional.

No envíes el mensaje.

### Paso 3

En la tabla **Aplicaciones de Microsoft 365** del **Registro de evidencias** al final de este documento, compara los cinco contextos de aplicación usados durante el laboratorio:

- Word
- Excel
- PowerPoint
- Outlook
- Teams

Para cada uno, escribe en una frase **qué hizo el prompt sobre el artefacto**: crear, consultar, editar, estructurar o comunicar.

### Resultado esperado

✅ Outlook contiene un borrador no enviado que conserva las cuatro condiciones indicadas.

✅ Teams contiene un borrador refinado con Copilot y no enviado.

✅ La tabla de evidencia distingue el efecto del prompt en cada aplicación de Microsoft 365.

## Registro de evidencias

Completa estas tablas directamente en este documento. No necesitas una plantilla ni un archivo de evidencia aparte. Usa `PASS`, `FAIL` o `NO EVALUABLE` y añade una observación breve que permita comprobar cada resultado.

### Create y Page

| Comprobación | Estado | Evidencia u observaciones |
|---|---|---|
| Infografía: aparecen las tres reglas sin cambios ni datos añadidos | | |
| Kit de marca aplicado; si no está disponible, `NO EVALUABLE` | | |
| Page: título, cuatro secciones y control final | | |
| Page: opciones de colaboración revisadas, si están disponibles | | |

### Aplicaciones de Microsoft 365

| Aplicación | Acción del prompt sobre el artefacto | Estado | Evidencia u observaciones |
|---|---|---|---|
| Word | | | |
| Excel | | | |
| PowerPoint | | | |
| Outlook | | | |
| Teams | | | |

## Validación

### Comprobación 1 – Create y marca

**Resultado esperado**

Existe una infografía con las tres reglas correctas y sin afirmaciones añadidas. La aplicación del kit de marca tiene estado `PASS` o `NO EVALUABLE`.

**Método de verificación**

Compara cada regla visible con el bloque de la Tarea 1 y registra el estado en **Registro de evidencias · Create y Page**.

### Comprobación 2 – Page persistente

**Resultado esperado**

Existe una Page titulada `Guía breve para reutilizar nuestro análisis` con el control final añadido.

**Método de verificación**

Abre la Page desde la biblioteca o desde el acceso disponible en tu experiencia y comprueba título y contenido.

### Comprobación 3 – Artefactos de Microsoft 365

**Resultado esperado**

Word, Excel y PowerPoint producen resultados coherentes con su tipo de artefacto; Outlook y Teams contienen borradores sin enviar.

**Método de verificación**

Revisa los cinco resultados y completa la tabla **Aplicaciones de Microsoft 365** del **Registro de evidencias**.

### Comprobación 4 – Fidelidad a la fuente

**Resultado esperado**

Ningún artefacto modifica las reglas de `Ref_Time`, el tratamiento de ciclos > 360 minutos o la distinción correlación/causalidad.

**Método de verificación**

Contrasta los artefactos con nuestro prompt inicial. Si una afirmación cambia de significado, marca `FAIL` aunque el resultado sea visualmente correcto.

## Limpieza

!!! warning "Realiza estos pasos solo si te lo indica la persona instructora"
    1. No envíes los borradores creados en Outlook o Teams.
    2. Elimina los borradores de Outlook y Teams si se crearon únicamente para la práctica.
    3. Conserva la Page, la infografía y los archivos de Word/PowerPoint solo si el docente indica que se reutilizarán.
    4. Confirma que no queda ningún mensaje enviado, publicación externa o recurso compartido accidentalmente.

## Ideas clave

Después de completar este laboratorio, deberías poder:

- Usar un prompt para generar un artefacto visual, no solo una respuesta de texto.
- Aplicar la identidad visual aprobada cuando exista un kit de marca disponible.
- Convertir una respuesta en una Page persistente y colaborativa.
- Usar Copilot dentro de Word, Excel, PowerPoint, Outlook y Teams según el tipo de trabajo.
- Validar el contenido después de cambiar de superficie o formato: transformar una salida no valida automáticamente sus afirmaciones.
