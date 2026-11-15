# Notebook 1: Diseñar la batería de tests del proyecto

## Objetivo

Que el alumno repase las dimensiones de calidad, identifique los puntos de fallo de Nexo, diseñe tests en una tabla antes de escribirlos y los declare en `schema.yml`.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- Bloque 3 completado: el proyecto dbt y sus modelos deben existir.
- `case_study/data/README.md` a mano para los problemas conocidos.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook1-test-battery.ipynb` | Notebook de clase: dimensiones, riesgos, diseño y `dbt test` |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- Consultas sobre `raw` que muestran duplicados, emails vacíos y segmentos.
- Una tabla de diseño riesgo -> test con al menos seis filas.
- `schema.yml` ampliado con `accepted_values` sobre `status` y `not_null` con `severity: warn` sobre `email`.
- `dbt test` en verde con los tests nuevos del mini ejercicio.

## Duración

25 minutos.
