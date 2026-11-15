# Notebook 3: Construir la capa intermediate y los marts

## Objetivo

Que el alumno construya `int_orders_enriched`, `dim_customers` y `fct_orders`, distinga qué modelo pertenece a cada capa y consulte los resultados en PostgreSQL.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- `notebook2-staging-models` completado (los modelos staging deben existir).
- PostgreSQL accesible desde el contenedor del notebook.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook3-intermediate-and-marts.ipynb` | Notebook de clase: una capa intermedia y dos marts |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- `dbt run` completo en verde: staging, intermediate y marts.
- Recuento de filas por capa impreso en pantalla.
- Top 5 de clientes por `lifetime_value` y reparto de pedidos por `payment_status`.
- Los mini ejercicios dejan una métrica nueva en `dim_customers` y una materialización cambiada.

## Duración

30 minutos.
