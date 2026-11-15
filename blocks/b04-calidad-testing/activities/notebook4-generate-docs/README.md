# Notebook 4: Generar documentación y navegar el linaje

## Objetivo

Que el alumno escriba descripciones en `schema.yml`, genere la documentación con `dbt docs generate` y rastree `lifetime_value` desde el mart hasta su origen crudo.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- `notebook1-test-battery` completado: necesita el `schema.yml` del proyecto para añadirle descripciones.
- Bloque 3 completado y PostgreSQL accesible (la documentación lee el catálogo de la base de datos).

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook4-generate-docs.ipynb` | Notebook de clase: descripciones, `dbt docs generate` y linaje |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- `schema.yml` con descripción de modelo en `stg_customers`, `dim_customers` y `fct_orders`.
- `target/index.html` generado, abrible desde el navegador de ficheros de Jupyter Lab.
- Las tres piezas del artefacto: `index.html`, `manifest.json` y `catalog.json`.
- El linaje de `lifetime_value` impreso en tres eslabones: `dim_customers`, `int_orders_enriched` y `stg_transactions`.

## Duración

15 minutos.
