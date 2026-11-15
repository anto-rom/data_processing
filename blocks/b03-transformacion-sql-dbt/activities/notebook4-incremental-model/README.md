# Notebook 4: Convertir `fct_orders` a un modelo incremental

## Objetivo

Que el alumno convierta `fct_orders` en un modelo incremental con `unique_key`, verifique la idempotencia con doble ejecución y compruebe que los datos nuevos se añaden sin duplicar.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- `notebook3-intermediate-and-marts` completado (int y marts deben existir).
- PostgreSQL accesible desde el contenedor del notebook.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook4-incremental-model.ipynb` | Notebook de clase: configuración incremental, contadores y prueba de datos nuevos |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- Contadores impresos de la primera y la segunda ejecución: coinciden.
- Tres pedidos nuevos insertados en `raw.orders` y detectados en la reejecución.
- La tabla `marts.fct_orders` crece exactamente tres filas.
- El mini ejercicio añade el filtro `is_incremental()` sin romper los contadores.

## Duración

25 minutos.
