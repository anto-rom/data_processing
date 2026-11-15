# Notebook 2: Romper los datos a propósito

## Objetivo

Que el alumno introduzca datos corruptos en la capa raw, ejecute los tests después de cada rotura y registre qué test detecta cada fallo y qué hueco queda sin cubrir.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- `notebook1-test-battery` completado: la batería incluye `accepted_values` sobre `segment` y `not_null` sobre `signup_date`.
- Bloque 3 completado (modelos y proyecto).

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook2-break-it-on-purpose.ipynb` | Notebook de clase: tres roturas, un mini ejercicio y el registro final |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- Estado inicial en verde: `dbt run` y `dbt test` sin errores.
- Rotura 1 (`customer_id` duplicado): el test `unique` no lo detecta porque el staging deduplica.
- Rotura 2 (`segment = 'oro'`): falla `accepted_values`.
- Rotura 3 (fecha basura): el test de `signup_date` revienta con error de base de datos.
- El mini ejercicio hace fallar `not_null` con un `customer_id` vacío.
- El notebook termina con `dbt test` en verde: todas las roturas deshechas.

## Duración

25 minutos.
