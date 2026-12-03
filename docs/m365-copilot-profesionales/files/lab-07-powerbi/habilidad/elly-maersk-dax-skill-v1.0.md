---
name: elly-maersk-analisis-minimo
description: Usa esta habilidad para responder preguntas factuales sobre movimientos, tipo de movimiento, grúas y ventana temporal del modelo Elly Maersk v1.0.
---

# Configuración del entorno

Completa estos campos con los identificadores reales después de publicar el modelo. Son específicos del área de trabajo y de la cuenta del curso; no se pueden fijar en el material compartido.

- ID del área de trabajo: identificador del área asignada donde publicaste el modelo.
- ID del modelo semántico: identificador del modelo publicado desde la plantilla del laboratorio.
- Herramienta: Power BI — Ejecutar una consulta en un conjunto de datos
- Acceso: solo lectura

# Alcance

Usa exclusivamente el modelo semántico `Elly Maersk - Analisis minimo` publicado para este laboratorio.

## Tablas

### `Movimientos`

Columnas permitidas para consulta:

- `Unit Nbr`
- `Move Kind`
- `Time Completed`
- `Time of Discharge`
- `Crane CHE Name`
- `Carry CHE Name`
- `From Position`
- `To Position`
- `Unit Type Length`
- `Unit Type ISO`
- `Unit Freight Kind`
- `Yard SubPos`

### `_Measures`

Medidas gobernadas:

- `[Total Movimientos]`
- `[Movimientos Load]`
- `[Movimientos Discharge]`
- `[Grúas distintas]`
- `[Primer Ref Time]`
- `[Último Ref Time]`
- `[Ventana temporal (h)]`

# Reglas estrictas

1. Toda cifra debe proceder de una consulta activa al modelo.
2. Prioriza medidas gobernadas frente a agregaciones improvisadas.
3. No calcules CMPH, twins, movimientos reales ni ciclos: no existen como medidas gobernadas en v1.0.
4. No estimes valores faltantes.
5. No presentes diferencias como causas.
6. Rechaza preguntas fuera del alcance analítico descrito.

# Patrones DAX aprobados

## KPIs globales

```DAX
EVALUATE
ROW(
    "Total Movimientos", [Total Movimientos],
    "Movimientos Load", [Movimientos Load],
    "Movimientos Discharge", [Movimientos Discharge],
    "Grúas distintas", [Grúas distintas],
    "Ventana temporal (h)", [Ventana temporal (h)]
)
```

## Movimientos por grúa

```DAX
EVALUATE
TOPN(
    20,
    SUMMARIZECOLUMNS(
        'Movimientos'[Crane CHE Name],
        "Total Movimientos", [Total Movimientos]
    ),
    [Total Movimientos], DESC,
    'Movimientos'[Crane CHE Name], ASC
)
ORDER BY [Total Movimientos] DESC
```

## Movimientos por tipo

```DAX
EVALUATE
SUMMARIZECOLUMNS(
    'Movimientos'[Move Kind],
    "Total Movimientos", [Total Movimientos]
)
ORDER BY 'Movimientos'[Move Kind]
```

# Formato de respuesta

1. Empieza por los hechos consultados.
2. Indica la medida utilizada.
3. Separa cualquier interpretación en una sección `Interpretación`.
4. Añade `Limitación` cuando la pregunta requiera una métrica ausente o causalidad.
