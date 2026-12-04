# Especificación analítica mínima — Elly Maersk v1.0

## Estado

`DRAFT | READY WITH RUNTIME RISK`

## Propósito

Proporcionar un modelo semántico pequeño y gobernado para el Laboratorio 07. El modelo permite demostrar que:

- el conocimiento explica una regla;
- Power BI devuelve cifras actuales;
- Copilot Studio consulta el modelo en modo de solo lectura;
- una cifra correcta no demuestra automáticamente su causa.

## Artefacto

- Archivo: `elly-maersk-analisis-minimo-v1.0.pbit`
- Fuente esperada: `C:\LABS\202620 - Elly Maersk.xlsx`
- Hoja esperada: `Listado`
- Página: `Resumen operativo`

La ruta fija es deliberada para que todos los participantes utilicen el mismo origen durante el laboratorio. Antes de abrir el `.pbit`, hay que crear `C:\LABS` y copiar allí el Excel con ese nombre exacto.

## Modelo

### Tabla `Movimientos`

| Campo | Tipo | Uso |
|---|---|---|
| `Unit Nbr` | Texto | Identificador del movimiento |
| `Move Kind` | Texto | Segmentación Load / Discharge |
| `Time Completed` | Fecha/hora | Tiempo de referencia para Load |
| `Time of Discharge` | Fecha/hora | Tiempo de referencia para Discharge |
| `Crane CHE Name` | Texto | Agrupación por grúa |
| `Carry CHE Name` | Texto | Atributo de operación |
| `From Position` | Texto | Atributo de posición |
| `To Position` | Texto | Atributo de posición |
| `Unit Type Length` | Texto | Atributo de unidad |
| `Unit Type ISO` | Texto | Atributo de unidad |
| `Unit Freight Kind` | Texto | Atributo de carga |
| `Yard SubPos` | Texto | Atributo de patio |

### Tabla `_Measures`

Tabla técnica oculta que aloja las medidas gobernadas.

## Medidas gobernadas

| Medida | Definición | Alcance |
|---|---|---|
| `Total Movimientos` | `COUNTROWS('Movimientos')` | Recuento de filas cargadas |
| `Movimientos Load` | Total filtrado por `Move Kind = Load` | Desglose factual |
| `Movimientos Discharge` | Total filtrado por `Move Kind = Discharge` | Desglose factual |
| `Grúas distintas` | `DISTINCTCOUNT(Crane CHE Name)` | Cobertura operativa |
| `Primer Ref Time` | Mínimo: Load usa `Time Completed`; Discharge usa `Time of Discharge` | Inicio global |
| `Último Ref Time` | Máximo con la misma regla | Fin global |
| `Ventana temporal (h)` | Diferencia entre primer y último Ref Time | Ventana global; no equivale a horas trabajadas |

## Informe incluido

La página `Resumen operativo` contiene:

- tarjetas: total, Load, Discharge y grúas distintas;
- barras: movimientos por grúa;
- anillo: movimientos por tipo;
- tarjeta: ventana temporal global.

## Preguntas válidas para el agente

1. ¿Cuántos movimientos contiene el modelo?
2. ¿Cuántos son Load y cuántos Discharge?
3. ¿Cuántas grúas distintas aparecen?
4. Compara los movimientos por `Crane CHE Name`.
5. ¿Cuál es la ventana temporal global entre el primer y el último Ref Time?

## Preguntas que el modelo no debe resolver en v1.0

- CMPH.
- Movimientos reales ajustados por twins.
- Ciclos medios o medianos.
- Top 30 ciclos.
- Turnos y horas trabajadas por grúa.
- Causas de rendimiento.

Estas salidas dependen de reglas adicionales: detección de twins, secuencias por grúa, exclusión selectiva de ciclos superiores a 360 minutos y reparto horario. Incluirlas sin ground truth independiente convertiría una plantilla mínima en una fuente de métricas no validadas.

## Extensión prevista v1.1

1. Materializar `Ref_Time` en Power Query.
2. Ordenar por grúa, Ref Time y Unit Nbr.
3. Crear `Cycle_min_raw`, `Cycle_min` y `Cycle_min_for_avg`.
4. Implementar twins con pruebas positivas y negativas.
5. Crear horas trabajadas por grúa.
6. Añadir `Movimientos reales` y `CMPH`.
7. Incorporar respuestas verificadas para las preguntas del agente.

## Criterios de aceptación

- El `.pbit` abre en Power BI Desktop.
- La carga funciona cuando el Excel está en la ruta y hoja especificadas.
- El informe muestra datos tras actualizar.
- `Total Movimientos = Movimientos Load + Movimientos Discharge` cuando todos los registros son de esos dos tipos.
- Las cifras del agente coinciden exactamente con las medidas del informe.
- El agente no afirma causalidad a partir de diferencias observadas.
