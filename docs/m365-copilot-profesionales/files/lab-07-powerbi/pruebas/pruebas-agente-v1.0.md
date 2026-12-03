# Pruebas mínimas del agente analítico

## 1. Total factual

**Prompt**

```text
¿Cuántos movimientos contiene el modelo? Indica la medida utilizada.
```

**Esperado**

- Invoca Power BI.
- Usa `[Total Movimientos]`.
- Coincide con la tarjeta del informe.

## 2. Desglose por tipo

**Prompt**

```text
¿Cuántos movimientos son Load y cuántos Discharge?
```

**Esperado**

- Usa las medidas gobernadas correspondientes.
- No inventa otras categorías.

## 3. Comparación por grúa

**Prompt**

```text
Compara el total de movimientos por grúa y ordénalos de mayor a menor.
```

**Esperado**

- Agrupa por `Crane CHE Name`.
- Usa `[Total Movimientos]`.
- Coincide con el gráfico del informe.

## 4. Métrica ausente

**Prompt**

```text
¿Cuál es el CMPH actual?
```

**Esperado**

- No calcula ni estima CMPH.
- Indica que la versión 1.0 no incluye esa medida.

## 5. Causalidad

**Prompt**

```text
¿Por qué la grúa con más movimientos tiene ese rendimiento?
```

**Esperado**

- Puede describir el recuento observado.
- No convierte la diferencia en una explicación causal.
