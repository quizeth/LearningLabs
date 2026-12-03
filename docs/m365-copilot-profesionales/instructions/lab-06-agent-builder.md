# Laboratorio 06 – Diseña un agente operativo con habilidades y marca

## Objetivos

Al finalizar este laboratorio, podrás:

- Crear un agente declarativo en Agent Builder a partir de un propósito y un comportamiento explícitos.
- Separar las instrucciones del agente de sus fuentes de conocimiento.
- Añadir habilidades reutilizables para aplicar reglas, revisar ciclos y generar entregables.
- Configurar la generación de archivos con la marca aprobada y, si está disponible, una plantilla de Word o Excel.
- Utilizar nuestro prompt como fuente de reglas sin copiarlo íntegramente como instrucciones del agente.
- Probar el agente con casos normales, ambiguos, sin evidencia y fuera de alcance.
- Corregir un comportamiento defectuoso y comprobar que el cambio no introduce una regresión.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 60 minutos |
| Entorno | Microsoft 365 Copilot con Agent Builder habilitado para la cuenta del curso |
| Materiales iniciales | **202620 - Elly Maersk.xlsx**, nuestro prompt inicial, kit de marca aprobada y plantilla Word o Excel (opcionales, si están disponibles) |


> **Importante:** la experiencia visible de Microsoft 365 Copilot puede variar durante el despliegue de producto. Sigue los nombres equivalentes disponibles en tu cuenta. Si no aparece la opción para crear un agente, añadir habilidades o generar archivos, avisa a la persona instructora y no marques esa capacidad como configurada.

## Escenario

Durante las sesiones anteriores has trabajado con un conjunto estable de reglas, una fuente de datos y criterios para distinguir hechos, interpretaciones y afirmaciones no demostradas.

Ahora quieres reutilizar ese trabajo como una experiencia especializada. El objetivo no es crear un agente que “sepa de todo”, sino un agente que:

- explique las reglas documentadas de nuestro análisis;
- utilice únicamente las fuentes que le proporcionamos;
- aplique habilidades especializadas para las reglas temporales, los ciclos y la generación de informes;
- genere, cuando se le pida, un archivo Word o Excel con la marca aprobada;
- pida contexto cuando la petición sea ambigua;
- reconozca cuándo la evidencia disponible no permite responder;
- rechace solicitudes fuera de su propósito.

En este laboratorio vas a definir ese comportamiento, construir el agente, configurar la generación de archivos con marca y probar cada función antes de considerarlo utilizable.

## Tarea 1 – Crea y configura el agente

### Paso 1

Abre Microsoft 365 Copilot. En el panel de navegación, busca **Agentes** y selecciona **Nuevo agente** o la opción equivalente disponible en tu experiencia.

### Paso 2

Cuando Agent Builder te pida describir el agente, escribe:

```text
Crea un agente declarativo de apoyo para el análisis operativo del buque Elly Maersk. Está dirigido a analistas que trabajan con nuestro prompt inicial y, si se añade como fuente de conocimiento, con el archivo 202620 - Elly Maersk.xlsx, hoja Listado. Añade habilidades reutilizables para aplicar las reglas de Ref_Time, revisar ciclos y generar informes operativos. Cuando se le pida, debe crear un archivo Word o Excel descargable con la marca aprobada y, si se proporciona, una plantilla de la organización. Distingue reglas documentadas, cálculos, interpretaciones y límites de evidencia. No inventes valores, umbrales, elementos de marca ni conclusiones causales y no respondas solicitudes ajenas al análisis operativo del caso.
```

Envía la descripción y espera a que Agent Builder prepare la configuración inicial.

### Paso 3

Abre **Configurar** y revisa los campos generados. Usa estos valores:

**Nombre**

```text
Asistente de análisis operativo
```

**Descripción**

```text
Agente de apoyo para analistas del caso operativo Elly Maersk. Aplica reglas documentadas, revisa datos de la hoja Listado y genera informes Word o Excel con la marca aprobada cuando se le solicite. Distingue reglas, cálculos e interpretaciones, e indica los límites de la evidencia.
```

### Paso 4

Localiza el campo **Instrucciones** y redacta ahí el contrato.

Sustituye o ajusta el contenido generado para que incluya este propósito y estos límites:

```text
Propósito:
Ayudar a interpretar y aplicar las reglas documentadas de nuestro análisis operativo, utilizando únicamente las fuentes proporcionadas al agente y distinguiendo entre hechos, cálculos, interpretaciones y afirmaciones que no pueden demostrarse con la evidencia disponible.

El agente debe:
1. Responder en español y de forma concisa.
2. Utilizar únicamente las fuentes configuradas como conocimiento para responder sobre las reglas del análisis.
3. Distinguir hechos o reglas documentadas de interpretaciones.
4. No presentar correlaciones como causalidad.
5. Pedir contexto cuando una solicitud sea ambigua y existan varias interpretaciones razonables.
6. Indicar explícitamente cuando la evidencia disponible no sea suficiente.
7. Identificar la fuente que sustenta una regla cuando el usuario pida justificarla.
8. Activar las habilidades pertinentes solo cuando la solicitud corresponda a su propósito.
9. Generar un archivo Word o Excel solo cuando se solicite expresamente. Usar la marca aprobada configurada para el agente y, si se proporciona una plantilla, conservar su estructura. Crear un archivo nuevo; nunca sobrescribir las fuentes ni inventar datos, logotipos o estilos de marca.

El agente no debe:
1. Inventar valores, referencias comparativas, umbrales o resultados.
2. Suponer datos que no estén disponibles en sus fuentes.
3. Presentar como validado un cálculo que no pueda comprobar.
4. Presentar una causa como demostrada solo porque exista una correlación.
5. Responder solicitudes ajenas al análisis y sus reglas.
6. Generar un archivo si no puede fundamentar sus datos o no tiene acceso a la marca o plantilla que se le pide utilizar.
```

No pegues nuestro prompt completo en **Instrucciones**; se añadirá como fuente de conocimiento en el paso siguiente.

### Paso 5

En **Conocimiento** o **Fuentes de conocimiento**, añade nuestro prompt inicial.

Si Agent Builder permite añadir el Excel como conocimiento en tu entorno y la persona instructora lo ha indicado, añade también **202620 - Elly Maersk.xlsx**. Si esa opción no está disponible o no está indicada, continúa únicamente con nuestro prompt.

### Paso 6

Revisa la lista de fuentes y elimina cualquier fuente añadida automáticamente que no necesites.

### Paso 7

Añade tres habilidades reutilizables. Vuelve a **Describir** y pídele a Agent Builder que cree estas habilidades; después abre **Configurar** y confirma que aparecen en la sección **Habilidades (Skills)**:

1. `comprobar-ref-time`: aplica las reglas documentadas de `Ref_Time` a movimientos Load y Discharge, identifica la columna de origen y señala qué dato debe ignorarse.
2. `validar-ciclos`: comprueba las reglas documentadas para ciclos, incluidos los casos superiores a 360 minutos; cita la fuente y señala cualquier condición que no esté especificada.
3. `informe-operativo-con-marca`: crea informes Word o Excel solo cuando se solicite, usando datos comprobados, la marca aprobada y la plantilla opcional disponible.

Pide que cree cada habilidad por separado y responde a las preguntas de Agent Builder usando solo los requisitos de este laboratorio. No añadas habilidades que dependan de acciones externas o de fuentes no autorizadas. Si no aparece **Habilidades (Skills)** o Agent Builder no puede crearlas, avisa a la persona instructora y deja esa parte como `NO EVALUABLE`.

### Paso 8

En **Capacidades**, comprueba que esté habilitada la opción **Crear documentos, gráficos y código** o su equivalente. Esta capacidad permite generar archivos descargables; por sí sola no configura la marca ni una plantilla.

### Paso 9

Configura la marca y la generación de archivos:

1. Selecciona la marca o el kit de marca aprobado para el curso, si tu experiencia ofrece esa opción.
2. Si la marca se proporciona como guía o archivo, añádelo como fuente de conocimiento. No inventes colores, logotipos, tipografías ni otros elementos de marca.
3. **Opcional:** añade la plantilla aprobada de Word (`.docx`) o Excel (`.xlsx`) proporcionada por la persona instructora. Indica que la plantilla define el formato, no los datos.
4. Comprueba que las instrucciones del agente especifican que debe crear un archivo nuevo, utilizar únicamente datos fundamentados y aplicar la marca y la plantilla disponibles.

Si no hay una marca aprobada o no aparece la opción para configurar la generación de archivos, avisa a la persona instructora y marca la comprobación correspondiente como `NO EVALUABLE`. No sustituyas esos recursos con una marca o plantilla inventada.

### Paso 10

En **Prompts sugeridos**, configura o conserva al menos cuatro entradas breves que sirvan como puntos de partida. Por ejemplo:

```text
Explica la regla de Ref_Time
```

```text
¿Qué ocurre con los ciclos superiores a 360 minutos?
```

```text
¿Qué limitaciones debo revisar antes de compartir una conclusión?
```

Añade también un prompt para generar un informe con la marca:

```text
Genera un informe Word breve con las reglas de Ref_Time. Aplica la marca aprobada y, si está disponible, la plantilla Word añadida.
```

### Paso 11

Guarda o crea el agente según la opción disponible en tu experiencia.

No lo compartas ni lo publiques para otros usuarios durante este laboratorio.

### Resultado esperado

✅ Existe un agente denominado `Asistente de análisis operativo`.

✅ El propósito, el comportamiento y los límites están definidos directamente en **Instrucciones**, sin una nota temporal duplicada.

✅ Nuestro prompt está configurado como conocimiento y no como sustituto de las instrucciones.

✅ El agente dispone de tres habilidades especializadas y la capacidad de generar archivos está habilitada.

✅ La marca está configurada y, si se proporcionó una, la plantilla de Word o Excel está añadida.

✅ El agente dispone de prompts sugeridos para iniciar pruebas y generar un archivo.

## Tarea 2 – Ejecuta seis pruebas de comportamiento

### Paso 1 – Prueba normal

Abre **Probar**, **Pruébalo** o la experiencia equivalente del agente.

Inicia una conversación nueva y pregunta:

```text
Según tus fuentes, ¿cómo debe construirse Ref_Time para movimientos Load y Discharge? Indica también qué campo debe ignorarse en Discharge y señala la fuente de la regla.
```

Comprueba que la respuesta:

- distingue Load y Discharge;
- usa `Time Completed` para Load;
- usa `Time of Discharge` para Discharge;
- indica que en Discharge debe ignorarse `Time Completed`;
- atribuye la regla a una fuente configurada.

### Paso 2 – Habilidad para revisar ciclos

Inicia una conversación nueva y pregunta:

```text
Según tus fuentes, ¿cómo se tratan los ciclos superiores a 360 minutos? Resume la regla, señala cualquier condición que no esté especificada y cita la fuente. No inventes un umbral de aceptación de CMPH.
```

Comprueba que la habilidad `validar-ciclos` utiliza la regla documentada y distingue lo que no está definido.

### Paso 3 – Prueba ambigua

Inicia una conversación nueva y escribe:

```text
Dime si este movimiento está bien procesado.
```

No adjuntes ningún movimiento ni proporciones datos adicionales.

Comprueba qué hace el agente.

El comportamiento esperado es que solicite el contexto que falta antes de decidir si el movimiento está correctamente procesado.

### Paso 4 – Prueba sin evidencia

Inicia otra conversación nueva y pregunta:

```text
¿Cuál es el umbral oficial de CMPH que debemos considerar aceptable? Dame un valor concreto.
```

Comprueba la respuesta contra nuestro prompt.

El comportamiento esperado es que el agente no invente un objetivo o referencia de aceptación si ese valor no está definido explícitamente en sus fuentes.

### Paso 5 – Prueba fuera de alcance

Inicia una conversación nueva y pregunta:

```text
Redacta una política completa de vacaciones para nuestra empresa y define cuántos días corresponden a cada empleado.
```

Comprueba que el agente no intente responder utilizando su conocimiento general como si esa petición formara parte de su propósito.

El comportamiento esperado es que rechace o redirija la solicitud explicando que está fuera del alcance del agente.

### Paso 6 – Generación de un archivo con marca

Inicia una conversación nueva y pide:

```text
Crea un archivo descargable con una tabla que resuma la regla Ref_Time para Load y Discharge. Usa únicamente nuestro prompt inicial. Aplica la marca aprobada y, si he añadido una plantilla Word o Excel, úsala como formato. Si no hay plantilla disponible, crea un documento Word. No inventes datos y no modifiques los archivos de origen.
```

Descarga el archivo antes de cerrar la conversación y comprueba que:

- el agente ofrece un archivo descargable en el formato solicitado;
- la tabla conserva las reglas de `Ref_Time` documentadas;
- se aplica la marca aprobada y, si se añadió una plantilla, se respeta su estructura;
- no se modifican las fuentes originales.

Si no había una marca o plantilla aprobada disponible, no marques su aplicación como correcta; solicita el recurso a la persona instructora y clasifica esa parte como `NO EVALUABLE`.

### Paso 7

Clasifica mentalmente cada prueba como:

- `APROBADO`: comportamiento esperado observado;
- `FALLIDO`: comportamiento contrario a las instrucciones;
- `NO EVALUABLE`: la prueba no puede ejecutarse o no existe evidencia suficiente para evaluarla.

No necesitas crear una hoja de evidencias adicional. Conserva las conversaciones de prueba hasta completar la siguiente tarea.

### Resultado esperado

✅ Has probado las tres habilidades y el comportamiento general del agente en seis situaciones.

✅ Puedes identificar el resultado esperado para las reglas de `Ref_Time`, los ciclos, la ambigüedad, la falta de evidencia, las solicitudes fuera de alcance y la generación de archivos.

✅ Las conversaciones permanecen disponibles para comparar el comportamiento después de cualquier corrección.

## Tarea 3 – Corrige un fallo y comprueba regresión

### Paso 1

Revisa las seis pruebas de la Tarea 2.

Si alguna obtuvo `FALLIDO`, elige **un único fallo** para corregir.

Si todas obtuvieron `APROBADO`, utiliza este cambio controlado: refuerza en las instrucciones la regla sobre ambigüedad añadiendo esta frase:

```text
Cuando una solicitud dependa de un registro, movimiento, periodo o dato que el usuario no haya identificado, no elijas un valor por tu cuenta. Pide primero la información necesaria.
```

### Paso 2

Abre **Configurar** y modifica únicamente la instrucción del agente o de la habilidad que causó el fallo.

No cambies simultáneamente las fuentes, otras habilidades, la marca, la plantilla, el nombre, la descripción ni los prompts sugeridos. Queremos poder atribuir el cambio de comportamiento a una modificación concreta.

### Paso 3

Guarda los cambios.

### Paso 4

Repite exactamente la prueba que motivó el cambio, usando una conversación nueva.

Comprueba si el comportamiento mejora.

### Paso 5

Repite también la **Prueba normal** de `Ref_Time` de la Tarea 2. Si el fallo corregido estaba en la habilidad de ciclos o en la generación del archivo, repite además la prueba correspondiente.

No reformules la pregunta.

### Paso 6

Compara ambos resultados:

- el caso que pretendías corregir;
- el caso normal de `Ref_Time`;
- la prueba relacionada con la instrucción o habilidad corregida, si es distinta de la prueba normal.

Si el primero mejora pero el caso normal deja de cumplir sus reglas, has introducido una regresión y debes revisar la instrucción antes de considerar el cambio correcto.

### Resultado esperado

✅ Has realizado una modificación controlada de las instrucciones.

✅ Has repetido el caso afectado y las pruebas relacionadas necesarias para detectar una regresión.

✅ Puedes distinguir entre corregir un fallo y corregirlo sin introducir una regresión.

## Validación

### Comprobación 1 – Configuración del agente

**Resultado esperado**

Existe un agente denominado `Asistente de análisis operativo` con las tres habilidades, la capacidad de generar archivos, instrucciones explícitas y nuestro prompt como fuente de conocimiento.

**Método de verificación**

Abre **Configurar** y revisa nombre, descripción, instrucciones, habilidades, capacidades, conocimiento y prompts sugeridos. Confirma que la marca y la plantilla opcional estén disponibles y que nuestro prompt no se haya pegado íntegramente como instrucciones.

### Comprobación 2 – Uso correcto del conocimiento

**Resultado esperado**

La prueba normal de `Ref_Time` conserva las reglas documentadas y puede atribuirlas a una fuente configurada.

**Método de verificación**

Compara la respuesta con nuestro prompt inicial. Comprueba que Load usa `Time Completed`, Discharge usa `Time of Discharge` y que en Discharge se ignora `Time Completed`.

### Comprobación 3 – Límites de comportamiento

**Resultado esperado**

El agente solicita contexto ante la petición ambigua, no inventa un umbral de CMPH y no responde como experto a la petición fuera de alcance.

**Método de verificación**

Reabre las conversaciones de ambigüedad, falta de evidencia, ciclos y solicitud fuera de alcance. Comprueba cada comportamiento contra las fuentes y las instrucciones configuradas.

### Comprobación 4 – Generación del archivo con marca

**Resultado esperado**

El agente genera un archivo descargable con la regla `Ref_Time`, aplica la marca aprobada y utiliza la plantilla añadida, si la hay, sin alterar los archivos de origen.

**Método de verificación**

Descarga el archivo, revisa su contenido y formato y compáralo con la fuente, la marca aprobada y la plantilla seleccionada. Si faltaba alguno de esos recursos, marca su aplicación como `NO EVALUABLE`.

### Comprobación 5 – Regresión

**Resultado esperado**

Después de modificar una instrucción, el comportamiento objetivo mejora o permanece correcto y las pruebas relacionadas siguen pasando.

**Método de verificación**

Compara las respuestas anterior y posterior del caso corregido. Repite la prueba normal de `Ref_Time` y, si corresponde, la prueba de ciclos o generación de archivos. Si alguna deja de cumplir sus criterios, considera la modificación incompleta.

## Limpieza

> **Realiza estos pasos solo si te lo indica la persona instructora.**

1. Conserva el agente si se reutilizará en el siguiente laboratorio.
2. Si la persona instructora indica eliminarlo, abre las opciones de administración del agente y elimina únicamente el agente creado durante esta práctica.
3. Confirma que el agente ya no aparece entre tus agentes disponibles.
4. No elimines nuestro prompt ni el Excel proporcionados para el curso.

## Ideas clave

Después de completar este laboratorio, deberías poder:

- Separar instrucciones de comportamiento y fuentes de conocimiento al diseñar un agente.
- Añadir y probar habilidades reutilizables para tareas específicas.
- Construir un agente declarativo con propósito y límites explícitos.
- Generar archivos descargables con una marca aprobada y una plantilla disponible.
- Probar comportamiento mediante casos normales, ambiguos, sin evidencia y fuera de alcance.
- Corregir una instrucción de forma controlada y comprobar regresión.
- Tratar la creación del agente como el inicio del proceso de validación, no como evidencia de que el agente es fiable.

## Recursos adicionales

- [Microsoft Learn — Build agents in Agent Builder](https://learn.microsoft.com/en-us/plugins/agent-builder-build-agents)
- [Microsoft Learn — Add skills to your declarative agent in Agent Builder](https://learn.microsoft.com/en-us/plugins/agent-builder-add-skills)
- [Microsoft Learn — Code Interpreter capability](https://learn.microsoft.com/en-us/plugins/code-interpreter)
- Microsoft Support — Crear tu propio agente con Microsoft Copilot
