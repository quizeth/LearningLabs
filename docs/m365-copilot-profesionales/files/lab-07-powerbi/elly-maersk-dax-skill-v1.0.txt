---
name: elly-maersk-analisis-minimo
description: Usa esta habilidad para escribir consultas DAX sobre el modelo Elly Maersk v1.0 cuando el usuario pida cifras de movimientos, tipos de movimiento, grúas o ventana temporal.
---

# Alcance

Consulta exclusivamente el modelo semántico `Elly Maersk - Analisis minimo` a través de la herramienta de Power BI configurada en el agente.

## Tablas

### `Movimientos`

Columnas permitidas:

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

# Reglas de consulta

1. Empieza siempre la consulta con `EVALUATE`.
2. Usa las medidas gobernadas. No las redefinas ni uses `DEFINE MEASURE` para crear agregaciones nuevas.
3. Usa solo las tablas, columnas y medidas de esta habilidad.
4. No construyas consultas para CMPH, twins, izadas reales, ciclos ni turnos: no existen en el modelo v1.0.
5. Adapta el patrón aprobado más cercano a la pregunta. Si ninguno sirve, no consultes e indica que la pregunta no se puede responder con el modelo v1.0.

# Patrones DAX aprobados

## Indicadores globales

```DAX
EVALUATE
ROW(
    "Total Movimientos", [Total Movimientos],
    "Movimientos Load", [Movimientos Load],
    "Movimientos Discharge", [Movimientos Discharge],
    "Grúas distintas", [Grúas distintas],
    "Primer Ref Time", [Primer Ref Time],
    "Último Ref Time", [Último Ref Time],
    "Ventana temporal (h)", [Ventana temporal (h)]
)
```

## Movimientos por grúa

```DAX
EVALUATE
SUMMARIZECOLUMNS(
    'Movimientos'[Crane CHE Name],
    "Total Movimientos", [Total Movimientos]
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

## Movimientos por grúa y tipo

```DAX
EVALUATE
SUMMARIZECOLUMNS(
    'Movimientos'[Crane CHE Name],
    "Movimientos Load", [Movimientos Load],
    "Movimientos Discharge", [Movimientos Discharge],
    "Total Movimientos", [Total Movimientos]
)
ORDER BY 'Movimientos'[Crane CHE Name]
```

## Una grúa concreta

```DAX
EVALUATE
CALCULATETABLE(
    ROW(
        "Total Movimientos", [Total Movimientos],
        "Movimientos Load", [Movimientos Load],
        "Movimientos Discharge", [Movimientos Discharge]
    ),
    'Movimientos'[Crane CHE Name] = "CR22"
)
```

Sustituye `CR22` por la grúa indicada por el usuario.

# Al responder

Indica qué medida o medidas del modelo has consultado.