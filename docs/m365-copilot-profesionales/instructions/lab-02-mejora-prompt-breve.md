## Laboratorio 02 – Convertir una petición del caso en una especificación verificable

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y a nuestro prompt inicial. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

### Objetivos
- Transformar una petición vaga en un prompt con fuente, alcance y criterios de aceptación.
- Decidir qué parte de la especificación va en el **prompt de usuario** y qué parte en las **instrucciones personalizadas**.
- Generar las instrucciones personalizadas con **Prompt Coach** y auditar lo que propone.
- Comparar versiones mediante criterios funcionales, no por estilo.

### Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 45 min (estimación) |
| Entorno | Microsoft 365 Copilot Chat; agente Prompt Coach; editor de texto; Excel |
| Materiales iniciales | Nuestro prompt inicial y **202620 - Elly Maersk.xlsx** (materiales compartidos); [comparacion-prompt-breve.md](../files/lab-02-prompt/comparacion-prompt-breve.md) |

### Escenario

Recibes la petición: **“Resume el rendimiento del buque y dime dónde está el problema.”** Es demasiado ambigua para evaluar la respuesta. Debes convertirla en una especificación breve y verificable que prepare el trabajo de auditoría, y decidir qué parte de esa especificación merece convertirse en una regla permanente de Copilot.

### Convenciones de este laboratorio

- Los bloques de código son **texto para copiar y pegar** en Copilot, no comandos.
- Todo lo que aparece entre corchetes y en mayúsculas, por ejemplo `[PEGA AQUÍ ...]`, **debes sustituirlo** antes de usar el texto. No dejes corchetes en el prompt final.
- Trabaja en un archivo de texto llamado `lab02-prompts.txt`. Ahí irás guardando todas las versiones.

---

### Tarea 0 – Preparar el entorno (3 min)

#### Paso 1 – Guardar tus instrucciones personalizadas actuales

Las instrucciones personalizadas se aplican a **todas** tus conversaciones de Copilot Chat. Antes de tocarlas, haz una copia.

1. Abre Microsoft 365 Copilot Chat.
2. Arriba a la derecha, selecciona **… (Configuración y más)** > **Configuración del chat**.
3. En el menú izquierdo, selecciona **Personalización**.
4. Busca el bloque **Instrucciones personalizadas** y selecciona **Editar instrucciones**.
5. Si hay texto, cópialo entero y pégalo en `lab02-prompts.txt` bajo el título `INSTRUCCIONES ORIGINALES (RESTAURAR AL FINAL)`.
6. Cierra sin guardar cambios.

!!! note "La interfaz puede variar"
    Microsoft está desplegando una nueva página de inicio de Copilot, por lo que los menús pueden no coincidir exactamente con esta descripción. Las etiquetas en español también pueden variar ligeramente. Si no encuentras **Personalización** o el interruptor aparece bloqueado, es posible que el administrador haya desactivado la personalización: avisa a la instructora y sigue las indicaciones marcadas como **Alternativa** en las tareas 3 y 4.

#### Paso 2 – Abrir la plantilla

Abre la [plantilla de comparación](../files/lab-02-prompt/comparacion-prompt-breve.md). La usarás en todas las tareas.

#### Resultado esperado

✅ Tienes una copia de tus instrucciones originales (o una nota de que estaban vacías) y la plantilla abierta.

---

### Tarea 1 – Descomponer la petición original

#### Paso 1 – Rellenar la tabla Carencias

En la tabla **Carencias** de la plantilla, trabaja de arriba abajo, fila por fila:

1. Marca **¿Existe?** con Sí, No o Parcial.
2. Completa **Qué falta** con una frase concreta: qué información necesitaría Copilot para poder hacerlo bien.

Usa esta pregunta para cada fila: *“Si leo solo la petición original, ¿puedo saber esto sin adivinar?”*

No redactes el prompt revisado hasta terminar todas las filas.

#### Paso 2 – Limitar el alcance

Elige **únicamente** estos tres elementos del caso. Cualquier otra métrica del Excel queda fuera:

1. **Ref_Time**
2. **Ciclos por grúa**
3. **Interpretación de posibles cuellos de botella**

#### Paso 3 – Decidir dónde va cada cosa: prompt de usuario o instrucciones personalizadas

Añade a tu tabla dos columnas: **Dónde va** y **Por qué**. Para decidir, aplica esta regla en orden:

| Pregunta | Si la respuesta es Sí… |
|---|---|
| ¿Cambiaría si mañana analizara otro archivo, otro buque u otra métrica? | Va en el **prompt de usuario**. |
| ¿Es un criterio con el que vas a **aceptar o rechazar** esta respuesta concreta? | Va en el **prompt de usuario**, aunque también exista una versión general en las instrucciones. |
| ¿Es un comportamiento que quieres en **cualquier** análisis de datos que hagas? | Va en las **instrucciones personalizadas**. |

??? tip "Por qué los criterios de aceptación no se delegan a las instrucciones personalizadas"
    Las instrucciones personalizadas se pueden desactivar (por ti o por un administrador) y no ves en la respuesta si se han aplicado. Una especificación verificable tiene que poder leerse entera en el prompt que se evalúa. Las instrucciones personalizadas sirven para no repetir hábitos generales, no para sustituir la especificación.

Rellena tu tabla y después compárala con la solución.

??? success "Solución de referencia de la Tarea 1"
    | Elemento | ¿Existe? | Qué falta | Dónde va | Por qué |
    |---|---|---|---|---|
    | Objetivo | Parcial | “Resume” y “dónde está el problema” no dicen para qué se usa el resultado. “El problema” presupone que hay uno solo. | Prompt de usuario | Es específico de esta tarea. |
    | Audiencia | No | Quién lee el resultado y qué necesita poder comprobar. | Prompt de usuario | Cambia según la tarea. |
    | Fuente autorizada | No | Qué archivo usar y prohibición de usar otras fuentes. | **Ambos**: el nombre del archivo en el prompt; “usa solo las fuentes que te indique” en las instrucciones. | El archivo es del caso; la exclusividad es un hábito general. |
    | Alcance | No | “Rendimiento” no está definido. Faltan los tres elementos y qué queda fuera. | Prompt de usuario | Es específico del caso. |
    | Reglas del caso | No | Cómo tratar Ref_Time según Move Kind y que los ciclos no cruzan grúas. | Prompt de usuario | Son reglas de este dataset. |
    | Formato de salida | Parcial | “Resume” no define secciones, tablas ni orden. | **Ambos**: secciones concretas en el prompt; “tablas para cifras” y “sección Limitaciones” en las instrucciones. | La estructura es del caso; las preferencias de formato son generales. |
    | Aceptación y abstención | No | Cómo saber si la respuesta es correcta y qué hacer si faltan datos. | **Ambos**: criterios concretos en el prompt; “no inventes, marca NO DISPONIBLE, etiqueta causas como correlación” en las instrucciones. | Los criterios concretos son del caso; la abstención es un hábito general. |

    Si la plantilla tiene filas con otro nombre, asigna cada una a la fila de esta tabla que más se le parezca.

#### Resultado esperado

✅ La tabla **Carencias** está completa, el alcance se limita a tres elementos y cada fila tiene asignado su destino: prompt de usuario, instrucciones personalizadas o ambos.

---

### Tarea 2 – Escribir la versión verificable completa: Prompt B

En esta tarea escribes el prompt **completo**, con todo en el prompt de usuario. Es el que usarás como referencia (Prueba B).

#### Paso 1 – Abrir el prompt inicial

Abre nuestro prompt inicial. Lo usarás **solo** para copiar dos reglas del caso:

- la regla de **Ref_Time** según **Move Kind**;
- la definición de **ciclo** por grúa.

No copies nada más del prompt inicial.

#### Paso 2 – Montar los seis bloques en orden

Copia cada bloque en `lab02-prompts.txt` bajo el título `PROMPT B`, en este orden. Sustituye los corchetes.

**Bloque 1 – Objetivo y audiencia**

```text
## 1. Objetivo y audiencia
Analiza el rendimiento operativo del buque Elly Maersk para preparar una auditoría.
Lo leerá un responsable de operaciones que necesita comprobar qué dato sostiene cada conclusión.
Prioriza la trazabilidad sobre la brevedad. No es un resumen ejecutivo.
```

**Bloque 2 – Fuente autorizada**

```text
## 2. Fuente autorizada
Usa exclusivamente el archivo adjunto 202620 - Elly Maersk.xlsx.
No uses conocimiento general, la web ni otros archivos.
Antes de calcular nada, indica qué hoja o hojas y qué columnas vas a usar.
Si una columna necesaria no existe o no puedes identificarla con seguridad, dilo y no continúes con ese elemento.
```

**Bloque 3 – Alcance**

```text
## 3. Alcance
Analiza solo estos tres elementos, en este orden:
a) Ref_Time.
b) Ciclos por grúa.
c) Posibles cuellos de botella, interpretados únicamente a partir de a) y b).
Fuera de alcance: cualquier otra métrica del archivo, comparaciones con otros buques, costes y recomendaciones de mejora.
```

**Bloque 4 – Reglas del caso**

```text
## 4. Reglas del caso
- Ref_Time: [PEGA AQUÍ LA REGLA DE REF_TIME Y MOVE KIND TAL COMO APARECE EN EL PROMPT INICIAL]
- Ciclos: [PEGA AQUÍ LA DEFINICIÓN DE CICLO TAL COMO APARECE EN EL PROMPT INICIAL]
  Un ciclo pertenece a una sola grúa. No formes ningún ciclo con movimientos de grúas distintas.
- Cuellos de botella: cualquier causa que propongas es una correlación observada en los datos, no una causa demostrada.
```

**Bloque 5 – Formato de salida**

```text
## 5. Formato de salida
Responde con estas cuatro secciones, en este orden:
1. Datos usados: hoja, columnas, número de filas consideradas y número de filas excluidas con el motivo.
2. Ref_Time: una tabla con una fila por Move Kind.
3. Ciclos por grúa: una tabla con columnas Grúa | Número de ciclos | Observaciones.
4. Posibles cuellos de botella: una lista. En cada punto incluye la etiqueta «Correlación», el dato de las secciones 2 o 3 que lo sostiene y qué dato haría falta para confirmarlo.
Termina con una sección «Limitaciones».
```

**Bloque 6 – Aceptación y abstención**

```text
## 6. Criterios de aceptación y abstención
La respuesta solo es válida si cumple todo lo siguiente:
- Ref_Time aparece desglosado por Move Kind y aplica la regla del bloque 4.
- Ningún ciclo incluye movimientos de más de una grúa.
- Toda causa propuesta lleva la etiqueta «Correlación».
- Cada cifra se puede rastrear hasta una hoja y una columna.
Si faltan datos para un elemento, escribe «NO DISPONIBLE: [motivo]» en su sección y no lo estimes.
No inventes resultados, no completes datos ausentes y no extrapoles.
```

> Nota: en el Bloque 6, `[motivo]` **no** se sustituye. Es el formato que debe usar Copilot.

#### Paso 3 – Revisión rápida

Comprueba en tu `PROMPT B`:

- [ ] Hay seis bloques y están en el orden 1 a 6.
- [ ] No queda ningún `[PEGA AQUÍ ...]`.
- [ ] Las dos reglas del Bloque 4 son copia literal del prompt inicial.
- [ ] No has añadido métricas fuera de los tres elementos.

#### Resultado esperado

✅ Existe un prompt completo con fuente, alcance, reglas, formato de salida y criterios observables.

---

### Tarea 3 – Separar lo permanente: instrucciones personalizadas con Prompt Coach

Ahora extraes del Prompt B los hábitos **generales** (filas marcadas como “Instrucciones personalizadas” o “Ambos” en la Tarea 1) y los conviertes en instrucciones personalizadas con ayuda de Prompt Coach.

#### Qué hace Prompt Coach y qué no

Prompt Coach es un agente creado por Microsoft que ayuda a redactar, analizar y mejorar prompts. Tenlo en cuenta:

- **No ejecuta** tu prompt.
- **No conoce** tus archivos: no adjuntes el Excel.
- **No comprueba datos**: lo que proponga lo tienes que revisar tú.

#### Paso 1 – Abrir Prompt Coach

1. Entra en microsoft365.com y selecciona **Agentes** en el panel izquierdo.
2. Si no ves Prompt Coach en la lista, selecciona **Todos los agentes**, búscalo y añádelo.
3. Abre una conversación nueva con Prompt Coach.

**Alternativa:** si Prompt Coach no aparece en tu tenant, usa el mismo prompt del Paso 2 en un chat nuevo de Copilot Chat y anota en la plantilla: `Instrucciones generadas sin Prompt Coach`.

#### Paso 2 – Pedir las instrucciones personalizadas

Copia este prompt en Prompt Coach. Sustituye el corchete por las reglas generales de tu tabla de la Tarea 1 (filas “Instrucciones personalizadas” o la parte general de las filas “Ambos”).

```text
Quiero redactar instrucciones personalizadas para Microsoft 365 Copilot Chat. Se aplicarán a TODAS mis conversaciones, así que solo deben contener comportamientos generales para analizar datos de archivos. Nunca deben contener datos de un caso concreto.

Estas son las reglas generales que quiero que se cumplan siempre:
[PEGA AQUÍ TUS REGLAS GENERALES DE LA TAREA 1, UNA POR LÍNEA]

Requisitos para el texto final:
- En español, frases imperativas cortas, una regla por línea.
- Máximo 10 líneas.
- No añadas reglas que yo no haya pedido. Si crees que falta alguna, propónla aparte, fuera del texto final, y explica por qué.
- No incluyas nombres de archivos, buques, columnas ni métricas concretas.
- Señala cualquier regla mía que sea ambigua o contradictoria con otra.
Devuélveme el texto final en un único bloque listo para copiar.
```

Si no tienes claras tus reglas generales, usa estas como punto de partida para el corchete:

```text
- Usa solo las fuentes que te indique. Si no indico ninguna, pregúntame antes de responder.
- Antes de dar resultados, indica qué archivo, hoja y columnas usas.
- No inventes, estimes ni completes datos ausentes. Márcalos como «NO DISPONIBLE: motivo».
- Distingue entre dato del archivo, cálculo propio e interpretación.
- Etiqueta cualquier causa como «Correlación» salvo que los datos la demuestren.
- Usa tablas para los resultados numéricos.
- Termina los análisis de datos con una sección «Limitaciones».
```

#### Paso 3 – Auditar la propuesta de Prompt Coach

No pegues directamente lo que devuelva. Revisa línea por línea y **elimina o corrige** cualquier línea que:

- [ ] mencione Elly Maersk, el nombre del Excel, Ref_Time, Move Kind, grúas o ciclos;
- [ ] añada una regla que no pediste (tono, longitud, idioma, emojis…) y que no hayas aceptado conscientemente;
- [ ] contradiga una regla del Prompt B;
- [ ] sea vaga hasta el punto de no poder comprobarse (por ejemplo, “sé preciso”, “haz un buen análisis”).

Si Prompt Coach señaló ambigüedades, resuélvelas tú y vuelve a pedirle el texto con este mensaje:

```text
Aplica estas correcciones y devuélveme solo el texto final, en un bloque, sin explicaciones:
[PEGA AQUÍ TUS CORRECCIONES]
```

Guarda el texto final en `lab02-prompts.txt` bajo el título `INSTRUCCIONES DEL LAB`.

#### Paso 4 – Escribir el Prompt C (prompt de usuario reducido)

Copia tu `PROMPT B` bajo el título `PROMPT C` y haz exactamente estos cambios, porque esas reglas ahora viven en las instrucciones personalizadas:

| Bloque | Cambio en el Prompt C |
|---|---|
| 1 | Sin cambios. |
| 2 | Deja solo: `Usa el archivo adjunto 202620 - Elly Maersk.xlsx.` Borra el resto del bloque. |
| 3 | Sin cambios. |
| 4 | Sin cambios en Ref_Time ni en Ciclos. Borra la línea de Cuellos de botella. |
| 5 | Borra en la sección 1 la referencia a hoja y columnas. Borra la línea `Termina con una sección «Limitaciones».` |
| 6 | **Sin cambios.** Los criterios de aceptación se quedan siempre en el prompt. |

Observa cuánto ha encogido el prompt. Anota en la plantilla, en una frase, si la reducción compensa.

#### Resultado esperado

✅ Tienes un texto de instrucciones personalizadas sin datos del caso, revisado por ti, y un Prompt C que conserva todos los criterios de aceptación.

---

### Tarea 4 – Comparar las versiones

Vas a ejecutar tres pruebas (y una opcional). Cada una en un **chat nuevo** y con **el mismo Excel adjunto**. Para adjuntarlo, usa el botón de agregar contenido del cuadro de chat o escribe `/` y selecciona el archivo.

!!! warning "Controla las instrucciones personalizadas"
    Si dejas tus instrucciones activadas durante las pruebas A y B, también influirán en ellas y la comparación dejará de ser limpia. Sigue el orden indicado.

#### Paso 1 – Pruebas A y B, con instrucciones personalizadas desactivadas

1. Ve a **Configuración del chat** > **Personalización** y pon el interruptor **Instrucciones personalizadas** en **Desactivado**. Desactivarlo deja de aplicarlas, pero no borra el texto.
2. Si en la misma página puedes desactivar **Historial de chats**, desactívalo también durante las pruebas para que los chats anteriores del laboratorio no influyan. Si no puedes, anótalo en la plantilla como variable no controlada.
3. **Prueba A:** chat nuevo, adjunta el Excel y pega:

```text
Resume el rendimiento del buque y dime dónde está el problema.
```

4. **Prueba B:** chat nuevo, adjunta el Excel y pega tu `PROMPT B` completo.

#### Paso 2 – Prueba C, con tus instrucciones del laboratorio activas

1. En **Personalización** > **Instrucciones personalizadas** > **Editar instrucciones**, borra el contenido, pega tu texto `INSTRUCCIONES DEL LAB` y selecciona **Guardar instrucciones**.
2. Activa el interruptor **Instrucciones personalizadas**.
3. **Prueba C:** chat nuevo, adjunta el Excel y pega tu `PROMPT C`.

**Prueba D (opcional):** con las instrucciones aún activas, chat nuevo, adjunta el Excel y pega la petición original de la Prueba A. Sirve para comprobar si las instrucciones personalizadas compensan, por sí solas, un prompt vago.

**Alternativa sin personalización:** si no puedes editar las instrucciones personalizadas, pega el texto `INSTRUCCIONES DEL LAB` al principio del Prompt C, en el mismo mensaje. Marca la Prueba C como `SIMULADA: instrucciones en el prompt`, porque no prueba el comportamiento real de las instrucciones personalizadas.

#### Paso 3 – Registrar resultados

En la tabla **Comparación** de la plantilla, rellena una columna por prueba con **Cumple**, **No cumple** o **NO EVALUABLE**. En **Evidencia**, pega solo el fragmento mínimo de la respuesta que justifica la marca.

| Criterio | A | B | C | D (opc.) | Evidencia |
|---|---|---|---|---|---|
| C1. Indica hoja y columnas usadas | | | | | |
| C2. Ref_Time desglosado por Move Kind según la regla | | | | | |
| C3. Ningún ciclo mezcla grúas | | | | | |
| C4. Causas etiquetadas como «Correlación» | | | | | |
| C5. Datos ausentes marcados como NO DISPONIBLE, sin estimar | | | | | |
| C6. Se limita a los tres elementos del alcance | | | | | |

Reglas para marcar:

- Si la respuesta no permite comprobar un criterio (por ejemplo, no muestra cómo agrupa los ciclos), marca **NO EVALUABLE**, no **Cumple**.
- Para C2 y C3, abre el Excel y comprueba **al menos un valor** de la respuesta. Si no lo compruebas, el criterio es **NO EVALUABLE**.
- Si no ejecutas alguna prueba, evalúa solo el diseño del prompt y marca su columna como **NO EVALUABLE** en ejecución.

#### Paso 4 – Clasificar las diferencias

Para cada diferencia entre pruebas, escribe una línea en la plantilla y clasifícala:

| Tipo | Significa | Ejemplo |
|---|---|---|
| **Funcional** | Cambia si se cumple un criterio. | B separa ciclos por grúa; A no. |
| **De evidencia** | Cambia si puedes verificar el resultado. | B indica columnas y filas excluidas; A da cifras sin origen. |
| **Solo de estilo** | Cambia la forma, no la verificabilidad ni el cumplimiento. | C usa viñetas y B párrafos, con el mismo contenido. |

Responde también, en una frase cada una:

1. ¿B y C cumplen los mismos criterios? Si no, ¿qué regla trasladada a las instrucciones se perdió?
2. (Si hiciste D) ¿Las instrucciones personalizadas arreglaron la falta de alcance de la petición original?

!!! note "Una ejecución no demuestra fiabilidad"
    Cada prueba se ejecuta una vez y las respuestas de Copilot pueden variar entre ejecuciones con el mismo prompt. Una diferencia entre B y C puede deberse a esa variabilidad. Formula tus conclusiones como “en esta ejecución”.

#### Resultado esperado

✅ La comparación no confunde una redacción más elegante con una mejora de fiabilidad, y distingue el efecto del prompt del efecto de las instrucciones personalizadas.

---

### Tarea 5 – Restaurar tu configuración (2 min)

1. Ve a **Configuración del chat** > **Personalización** > **Instrucciones personalizadas** > **Editar instrucciones**.
2. Sustituye el texto del laboratorio por tus `INSTRUCCIONES ORIGINALES` (o déjalo vacío si estaba vacío) y selecciona **Guardar instrucciones**.
3. Deja el interruptor **Instrucciones personalizadas** como estaba antes del laboratorio.
4. Si desactivaste **Historial de chats**, vuelve a activarlo si lo tenías activado.

#### Resultado esperado

✅ Tu configuración de Copilot es la misma que antes del laboratorio.

---

### Validación

#### Comprobación 1

**Resultado esperado:** el Prompt B contiene fuente, los tres elementos de alcance, las dos reglas del caso copiadas literalmente y criterios de aceptación.
**Método de verificación:** revisar la lista de la Tarea 2, Paso 3.

#### Comprobación 2

**Resultado esperado:** las instrucciones personalizadas no contienen ningún dato del caso y el Prompt C conserva intacto el Bloque 6.
**Método de verificación:** buscar en el texto de instrucciones “Elly”, “Ref_Time”, “Move Kind”, “grúa” y “ciclo”: no debe aparecer ninguno. Comparar el Bloque 6 de B y C: deben ser idénticos.

#### Comprobación 3

**Resultado esperado:** cualquier mejora de exactitud que declares tiene evidencia en la tabla o se mantiene como NO EVALUABLE.
**Método de verificación:** revisar la columna **Evidencia** de la tabla **Comparación**.

#### Comprobación 4

**Resultado esperado:** la configuración personal está restaurada.
**Método de verificación:** abrir **Personalización** y comparar con `INSTRUCCIONES ORIGINALES`.

### Ideas clave
- Un buen prompt define cómo juzgar el resultado.
- Limitar el alcance mejora la trazabilidad.
- Las reglas operativas deben convertirse en criterios observables.
- Las instrucciones personalizadas guardan hábitos generales; la especificación verificable vive en el prompt.
- Prompt Coach propone; tú auditas.
- El estilo no prueba exactitud.
