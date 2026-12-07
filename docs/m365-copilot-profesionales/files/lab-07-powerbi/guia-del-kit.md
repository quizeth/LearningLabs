# Materiales del Laboratorio 07 — Power BI

## Contenido del kit

- [Plantilla de Power BI](elly-maersk-analisis-minimo-v1.0.pbit): modelo mínimo preparado para el laboratorio.
- [Reglas de negocio](reglas-negocio-analisis-operativo.pdf): definiciones y disponibilidad de los conceptos del análisis.
- [Especificación del modelo semántico](modelo-semantico-especificacion-v1.0.txt): tablas, medidas, alcance y límites.
- [Habilidad DAX (.md)](elly-maersk-dax-skill-v1.0.txt){: download="elly-maersk-dax-skill-v1.0.md"}: archivo editable; completa los identificadores de tu entorno después de publicar.
- [Pruebas del agente](pruebas-agente-v1.0.md): consultas y resultados esperados.

## Preparación de la fuente

El archivo `202620 - Elly Maersk.xlsx` se comparte por separado; no forma parte de este kit.

1. En Windows, crea la carpeta `C:\LABS`.
2. Copia allí el Excel con el nombre exacto `202620 - Elly Maersk.xlsx`.
3. Comprueba que el libro contiene la hoja `Listado`.
4. Abre la plantilla `.pbit` y actualiza los datos.

La ruta fija permite usar la misma fuente durante el laboratorio. No cambies las consultas ni las medidas para resolver errores de conexión: revisa primero la ruta y el nombre del archivo.

## Nombres y alcance confirmados

- Nombre de la plantilla: `elly-maersk-analisis-minimo-v1.0.pbit`.
- Nombre previsto del modelo semántico: `Elly Maersk - Analisis minimo`.
- Página del informe: `Resumen operativo`.
- Tabla de datos: `Movimientos`.
- Medida factual principal: `[Total Movimientos]`.
- Dimensión válida para comparar: `Crane CHE Name`.

La versión 1.0 no implementa CMPH, gemelos (twins), ciclos, turnos ni causas de rendimiento. La habilidad debe rechazar o señalar como fuera de alcance las consultas que requieran esas métricas.

## Conexión del agente

El área de trabajo y el entorno de Copilot Studio dependen de la asignación del curso. Completa en la habilidad los identificadores reales del área de trabajo y del modelo semántico que acabas de publicar. No reutilices identificadores de otra cuenta ni inventes valores.

## Comprobación antes de impartir

El kit de origen está marcado como `DRAFT | READY WITH RUNTIME RISK`. Antes de impartir el laboratorio, una persona instructora debe abrir la plantilla en Power BI Desktop con el Excel real, confirmar que actualiza sin errores y comprobar que el informe muestra datos. Este repositorio contiene los materiales organizados, pero no sustituye esa comprobación en Power BI.
