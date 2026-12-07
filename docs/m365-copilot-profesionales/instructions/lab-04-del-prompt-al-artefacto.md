# Laboratorio 04 – Del prompt al artefacto: Create, Pages y Microsoft 365

## Objetivos

Al finalizar este laboratorio, podrás:

- Transformar un prompt en un artefacto visual con Create y aplicar un kit de marca disponible.
- Convertir una respuesta de Copilot en una Page persistente y editable.
- Empezar con una validación en Excel y reutilizarla como documentación en Word y comunicación en PowerPoint.
- Usar Copilot en Outlook para mejorar un correo y convertir el hilo resultante en una reunión.
- Aplicar las mismas buenas prácticas al cambiar de superficie: definir el resultado, limitar el contexto, refinar por pasos y revisar antes de compartir.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 45 minutos |
| Entorno | Microsoft 365 Copilot; Create, Pages, Excel, Word, PowerPoint y Outlook habilitados para la cuenta del curso |
| Materiales iniciales | **202620 - Elly Maersk.xlsx** y nuestro prompt inicial |

## Escenario

Hasta ahora has utilizado prompts principalmente para obtener respuestas. En este laboratorio vas a usar el mismo contexto para **crear, documentar, validar y comunicar** mediante artefactos reales.

Trabajarás con **202620 - Elly Maersk.xlsx** y nuestro prompt inicial. No necesitas repetir el análisis completo.

Durante todo el laboratorio aplica estas cinco buenas prácticas:

1. **Indica el resultado final** que quieres obtener.
2. **Usa solo el contexto necesario** para la tarea.
3. **Aplica recursos de marca aprobados** cuando estén disponibles.
4. **Refina por pasos**, sin rehacer el artefacto completo innecesariamente.
5. **Revisa antes de compartir**, especialmente reglas, cifras y conclusiones.

> **Importante:** si una capacidad indicada no aparece en tu entorno, continúa con la siguiente tarea y trata ese paso como `NO EVALUABLE`.

## Tarea 1 – Convierte reglas en un artefacto visual con Create

### Paso 1

Abre Microsoft 365 Copilot y entra en **Crear**.

### Paso 2

Selecciona **Crear una infografía**.

### Paso 3

Antes de escribir el prompt, define el resultado:

- **Formato:** infografía de una página.
- **Audiencia:** profesionales que van a reutilizar nuestro análisis.
- **Contenido permitido:** tres reglas de validación de nuestro prompt.
- **Exclusiones:** cifras, benchmarks, conclusiones operativas o datos no proporcionados.

### Paso 4

Introduce este prompt:

```text
Crea una infografía de una página titulada “Tres reglas antes de confiar en el análisis”.

Audiencia: profesionales que van a reutilizar nuestro análisis.

Incluye únicamente estas tres reglas:
1. Load: Ref_Time usa Time Completed.
2. Discharge: Ref_Time usa Time of Discharge e ignora Time Completed.
3. Ciclos > 360 min: quedan fuera de los promedios, pero se mantienen en el conteo total y en el Top 30.

Organiza la información en tres bloques claramente diferenciados.
No añadas métricas, benchmarks, conclusiones operativas ni datos no incluidos en este prompt.
Prioriza claridad y legibilidad.
```

### Paso 5

Si tu organización ha configurado un **kit de marca** disponible para tu cuenta, abre **Marca y color** y aplícalo a la infografía.

Si no aparece ningún kit aprobado, continúa sin él. No dediques tiempo a crear uno nuevo durante este laboratorio.

### Paso 6

Refina el resultado con una modificación concreta:

```text
Reduce el texto de cada bloque y aumenta la separación visual entre las tres reglas sin cambiar su significado.
```

### Paso 7

Antes de guardar, compara la infografía con las tres reglas originales. Corrige cualquier cambio de significado aunque la pieza sea visualmente correcta.

### Resultado esperado

✅ Has generado una infografía con las tres reglas sin alterar su significado.

✅ Si había un kit de marca disponible, el artefacto lo utiliza.

✅ Has refinado el artefacto por pasos y revisado el contenido antes de darlo por válido.

## Tarea 2 – Convierte una respuesta en documentación persistente con Pages

### Paso 1

Abre un chat nuevo en Microsoft 365 Copilot y añade nuestro prompt inicial como referencia si tu experiencia permite adjuntarlo.

### Paso 2

Ejecuta:

```text
Usando exclusivamente nuestro prompt, crea una guía de trabajo breve para reutilizar este análisis.

Incluye exactamente estas secciones:
- Propósito del análisis.
- Reglas que deben conservarse cuando se reutiliza el prompt.
- Qué debe verificarse antes de compartir un resultado.
- Qué afirmaciones deben tratarse como correlaciones y no como causalidad.

No hagas cálculos ni inventes resultados del Excel.
Máximo 250 palabras.
```

### Paso 3

Revisa la respuesta antes de convertirla en otro artefacto. Corrige cualquier afirmación que no puedas relacionar con nuestro prompt.

### Paso 4

En la respuesta, abre **Más opciones (...)** y selecciona **Editar en Pages** o la opción equivalente.

### Paso 5

Cambia el título de la Page a:

```text
Guía para reutilizar nuestro prompt
```

### Paso 6

Añade manualmente al final:

```text
Control final: cualquier cifra debe volver a contrastarse con el Excel antes de compartirse.
```

### Paso 7

Si tu entorno permite compartir Pages, abre las opciones de compartir y comprueba que la Page puede prepararse para colaboración. No necesitas enviar ninguna invitación.

### Resultado esperado

✅ Existe una Page persistente titulada `Guía para reutilizar nuestro prompt`.

✅ La Page documenta el propósito, las reglas y los controles sin introducir resultados inventados.

✅ Has revisado el contenido antes de convertir la respuesta de chat en documentación persistente.

## Tarea 3 – Valida en Excel y reutiliza el resultado en Word y PowerPoint

### Paso 1 – Prepara la validación en Excel

Abre **202620 - Elly Maersk.xlsx** en Excel y abre Copilot.

### Paso 2

Usa este prompt:

```text
Usando únicamente las columnas existentes en este libro, identifica qué campos necesito para validar las reglas de Ref_Time de Load y Discharge de nuestro prompt.

Devuelve una tabla con:
- Move Kind.
- Campo que debe usarse como Ref_Time.
- Campo que debe ignorarse, si aplica.
- Cómo comprobaría la regla en una fila real.

No modifiques el libro y no inventes nombres de columnas.
```

### Paso 3

Contrasta la respuesta con los encabezados reales del Excel. Si Copilot propone una columna inexistente, corrige la respuesta antes de continuar.

### Paso 4

Refina la consulta para preparar una **validación**, no una conclusión:

```text
Ahora describe dos comprobaciones que harías antes de aceptar un resultado: una para un movimiento Load y otra para un movimiento Discharge.
No calcules KPIs y no modifiques el libro.
```

### Paso 5 – Documenta el procedimiento en Word

Abre Word y crea un documento nuevo titulado:

```text
Procedimiento breve de validación de Ref_Time
```

Abre Copilot en Word y utiliza:

```text
Redacta un procedimiento de máximo 220 palabras para que otra persona pueda validar Ref_Time antes de reutilizar el análisis.

Debe incluir:
- fuente de datos: el Excel proporcionado;
- regla para Load;
- regla para Discharge;
- qué evidencia conservar;
- qué hacer si la regla no puede comprobarse.

No añadas cifras, políticas ni reglas que no se hayan proporcionado.
Usa una lista numerada de pasos.
```

### Paso 6

Compara el documento con la validación que preparaste en Excel. Corrige Word si se ha perdido alguna diferencia entre Load y Discharge.

### Paso 7 – Sintetiza el procedimiento en PowerPoint

Abre PowerPoint y utiliza una copia de la plantilla indicada por la persona instructora.

Solicita a Copilot:

```text
Crea una única diapositiva titulada “Validar antes de reutilizar”.

Incluye únicamente:
- Load → Ref_Time = Time Completed.
- Discharge → Ref_Time = Time of Discharge; ignorar Time Completed.
- Antes de compartir: comprobar la regla contra una fila real del Excel.

No añadas cifras, KPIs, conclusiones ni reglas nuevas.
```

### Paso 8

Compara la diapositiva con el procedimiento de Word y la validación inicial de Excel. Corrige cualquier condición perdida durante la simplificación.

### Resultado esperado

✅ Excel ha servido para preparar una validación basada en columnas reales.

✅ Word contiene documentación reproducible de esa validación.

✅ PowerPoint comunica la misma regla de forma más sintética sin perder precisión.

## Tarea 4 – Convierte la documentación en una conversación y una reunión con Outlook

### Paso 1 – Escribe el primer borrador tú mismo

Abre Outlook y crea un correo nuevo dirigido **a ti mismo o a un compañero del curso**.

Asunto:

```text
Revisión de nuestro procedimiento de validación
```

Escribe un correo de entre **80 y 140 palabras** que:

- explique que has preparado un procedimiento para validar `Ref_Time`;
- pida revisar si la diferencia entre Load y Discharge está suficientemente clara;
- indique que todavía no se está aprobando ningún resultado operativo;
- proponga revisar juntos cualquier punto ambiguo.

No uses Copilot para redactar este primer borrador.

### Paso 2 – Usa el Coach de Copilot

Con el correo abierto, selecciona el icono de Copilot en la barra de redacción y abre **Entrenamiento de Copilot**, **Asesoramiento de Copilot** o la opción equivalente disponible.

Revisa específicamente las sugerencias sobre:

- tono;
- claridad;
- cómo puede interpretar el mensaje quien lo recibe.

Aplica únicamente las sugerencias que mejoren el mensaje sin cambiar su propósito.

### Paso 3 – Contrasta la reescritura antes de enviar

Comprueba que la versión final sigue dejando claro que:

1. se está revisando el **procedimiento**, no aprobando todavía un KPI;
2. Load y Discharge deben tratarse de manera diferente;
3. cualquier ambigüedad debe resolverse antes de reutilizar el análisis.

### Paso 4 – Envía el correo y crea un hilo

Envía el mensaje a ti mismo o al compañero elegido.

- Si trabajas por parejas, la otra persona responde con una frase indicando si la diferencia entre Load y Discharge queda clara o qué necesita aclaración.
- Si te lo envías a ti mismo, responde al hilo con:

```text
Revisemos juntos este procedimiento antes de reutilizarlo.
```

### Paso 5 – Crea una reunión a partir del hilo

Abre el hilo de correo.

Si aparece **Programar con Copilot**, selecciónalo para que Copilot use la conversación y proponga una invitación con título, asistentes y agenda.

Si la opción no aparece, continúa con **Reunión** / **Responder con reunión** disponible en Outlook.

### Paso 6 – Revisa la invitación

Antes de enviarla, comprueba:

- el título describe la revisión del procedimiento;
- los asistentes son correctos;
- la agenda propone revisar las reglas de Load/Discharge y resolver ambigüedades;
- el hilo o su contexto está incorporado cuando la experiencia lo permite;
- la hora y duración son las indicadas durante la práctica.

No envíes una invitación generada sin revisarla.

### Paso 7 – Envía la convocatoria

Envía la reunión a ti mismo o al compañero del curso.

Observa la secuencia completa:

**correo humano → coaching → conversación → contexto → convocatoria de reunión**.

### Resultado esperado

✅ Has escrito primero un correo y lo has refinado con el Coach de Copilot.

✅ Existe un hilo de conversación sobre la revisión del procedimiento.

✅ Has creado una convocatoria a partir de ese contexto y la has revisado antes de enviarla.

## Validación

### Comprobación 1 – Create

**Resultado esperado**

La infografía conserva las tres reglas y no añade datos ni conclusiones nuevas.

**Método de verificación**

Compara visualmente las tres reglas con el prompt utilizado en la Tarea 1.

### Comprobación 2 – Page

**Resultado esperado**

Existe una Page titulada `Guía para reutilizar nuestro prompt` e incluye el control final añadido manualmente.

**Método de verificación**

Abre la Page y comprueba el título, las cuatro secciones y la línea final de control.

### Comprobación 3 – Excel → Word → PowerPoint

**Resultado esperado**

Los tres artefactos conservan la misma lógica de validación y distinguen correctamente Load y Discharge.

**Método de verificación**

Compara la tabla obtenida en Excel, el procedimiento de Word y la diapositiva de PowerPoint con nuestro prompt inicial.

### Comprobación 4 – Outlook

**Resultado esperado**

Existe un correo enviado después de utilizar el Coach de Copilot, un hilo de conversación y una convocatoria coherente con ese hilo.

**Método de verificación**

Revisa el mensaje enviado y la convocatoria. Comprueba que el coaching no ha cambiado el propósito y que la reunión refleja el asunto discutido.

## Limpieza

!!! warning "Realiza estos pasos solo si te lo indica la persona instructora"
    1. Conserva los artefactos que vayan a reutilizarse en el curso.
    2. Elimina o cancela la reunión de práctica si no debe permanecer en el calendario.
    3. Elimina los correos de prueba si no deben conservarse.
    4. Comprueba que no queda ninguna convocatoria de práctica activa ni ningún recurso compartido accidentalmente.

## Ideas clave

Después de completar este laboratorio, deberías poder:

- Definir el artefacto final antes de escribir el prompt.
- Usar Create y branding aprobado sin perder fidelidad al contenido.
- Convertir una respuesta en documentación persistente con Pages.
- Empezar por validación en Excel y derivar después documentación y comunicación coherentes.
- Usar Copilot en Outlook para mejorar una conversación escrita y convertir su contexto en una reunión.
- Revisar siempre el resultado después de cambiar de aplicación o formato.