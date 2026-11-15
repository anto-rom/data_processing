# Notebook 2: Declarar sources y construir la capa staging

## Objetivo

Que el alumno declare las tres fuentes de Nexo en `sources.yml`, escriba los tres modelos staging con sus reglas de limpieza y los deje en verde con `dbt run` y `dbt test`.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- `notebook1-bootstrap-dbt-project` completado (el notebook recrea la configuración si falta algo).
- Datos crudos en `case_study/data/raw/`.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook2-staging-models.ipynb` | Notebook de clase: sources, tres modelos staging y tests básicos |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- La capa `raw` cargada con 124 clientes, 80 pedidos, 197 líneas y 151 transacciones.
- `sources.yml` con las tres fuentes descritas.
- Las vistas `staging.stg_customers`, `staging.stg_orders` y `staging.stg_transactions` creadas.
- `dbt test` en verde sobre `unique` y `not_null` de las tres claves primarias.

## Duración

30 minutos.
