# Laboratorio 03 – Convertir una petición del caso en una especificación verificable

!!! warning "Acceso a materiales compartidos"
    Asegúrate de tener acceso al Excel **202620 - Elly Maersk.xlsx** y a nuestro prompt inicial. Si no puedes abrir alguno, avisa a la instructora o a un compañero para que te dé acceso.

## Objetivos

- Transformar una petición vaga en un prompt con fuente, alcance y aceptación.
- Aplicar restricciones reales del caso operativo sin copiar todavía todo el prompt original.
- Comparar dos versiones mediante criterios funcionales.

## Información del laboratorio

| Elemento | Valor |
|---|---|
| Tiempo estimado | 25 min; base: estimación |
| Dificultad | Intermedia |
| Nivel | 200 |
| Prerrequisitos | Demostración sobre refactorización y auditoría |
| Entorno | Microsoft 365 Copilot si está disponible; editor; Excel |
| Materiales iniciales | Nuestro prompt inicial y **202620 - Elly Maersk.xlsx** (materiales compartidos); [comparacion-prompt-breve.md](../files/comparacion-prompt-breve.md) |

## Escenario

Recibes la petición: **“Resume el rendimiento del buque y dime dónde está el problema.”** Es demasiado ambigua para evaluar la respuesta. Debes convertirla en una especificación breve y verificable que prepare el trabajo de auditoría.

## Tarea 1 – Descomponer la petición original

### Paso 1
Abre la [plantilla de comparación](../files/comparacion-prompt-breve.md). En la tabla **Carencias**, trabaja de arriba abajo. Marca primero Sí/No en **¿Existe?** y después completa **Qué falta**. No redactes el prompt revisado hasta terminar las siete filas.

### Paso 2
Elige únicamente tres elementos del caso: `Ref_Time`, ciclos por grúa y una interpretación de posibles cuellos de botella.

### Resultado esperado
✅ La petición original tiene carencias identificadas y el alcance está limitado a tres elementos.

## Tarea 2 – Escribir la versión verificable

### Paso 1
En **Versión revisada**, escribe seis bloques y en este orden: (1) objetivo y audiencia, (2) fuente autorizada, (3) alcance, (4) reglas, (5) formato de salida, (6) aceptación y abstención. Usa nuestro prompt inicial únicamente para copiar reglas del caso, no para copiar todo el prompt.

### Paso 2
Añade criterios de aceptación: `Ref_Time` respeta `Move Kind`; ciclos no cruzan grúas; posibles causas se etiquetan como correlaciones.

### Paso 3
Incluye una condición de abstención: no inventar resultados ni completar datos ausentes.

### Resultado esperado
✅ Existe un prompt breve con fuente, alcance, reglas, salida y criterios observables.

## Tarea 3 – Comparar las dos versiones

### Paso 1
Si Copilot está disponible, utiliza dos chats nuevos o reinicia el contexto. En ambos usa exactamente el mismo Excel.

- Prueba A: pega la petición original.
- Prueba B: pega la versión revisada.

Registra en la tabla **Comparación** de la plantilla solo los fragmentos necesarios para evaluar los criterios. Si no se ejecutan las pruebas, evalúa el diseño y marca la ejecución como NO EVALUABLE.

### Paso 2
Clasifica las diferencias como **funcionales**, **de evidencia** o **solo de estilo**. Sin ejecución, evalúa el diseño y marca el resultado de ejecución NO EVALUABLE.

### Resultado esperado
✅ La comparación no confunde una redacción más elegante con una mejora de fiabilidad.

## Validación

### Comprobación 1
**Resultado esperado:** el prompt revisado contiene fuente, tres elementos de alcance, reglas y criterios de aceptación.

**Método de verificación:** usar la tabla de la plantilla y comprobar cada campo.

### Comprobación 2
**Resultado esperado:** cualquier mejora declarada de exactitud tiene evidencia o se mantiene NO EVALUABLE.

**Método de verificación:** revisar la columna de evidencia de la comparación.

## Ideas clave

- Un buen prompt define cómo juzgar el resultado.
- Limitar alcance mejora trazabilidad.
- Las reglas operativas deben convertirse en criterios observables.
- El estilo no prueba exactitud.
