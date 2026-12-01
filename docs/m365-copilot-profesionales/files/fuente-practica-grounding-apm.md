# Fuente autorizada de práctica: reglas temporales APM

Esta fuente contiene solo las reglas necesarias para el laboratorio de grounding. No contiene resultados operativos.

## Formato de fechas

El formato recibido es `YY-MMM-DD HHMM` y debe convertirse a `DD-MMM-YY HH:MM`.

## Hora de referencia

- Si `Move Kind = Load`, usar `Time Completed`.
- Si `Move Kind = Discharge`, usar `Time of Discharge` e ignorar `Time Completed` para `Ref_Time`.

## Limitación

Esta fuente no contiene el CMPH real, la grúa con mejor rendimiento ni resultados calculados del buque.
