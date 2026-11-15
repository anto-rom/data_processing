# Notebook 5: Leer e interpretar el DAG de dependencias

## Objetivo

Que el alumno genere el grafo de su proyecto dbt, lo lea desde `manifest.json` e interprete orden de ejecución, modelos raíz y hojas, y el impacto de un fallo en staging.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- `notebook2` a `notebook4` completados: el grafo necesita todos los modelos del proyecto.
- No hace falta PostgreSQL para este notebook: `dbt parse` trabaja sin conexión.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook5-read-the-dag.ipynb` | Notebook de clase: manifest, nodos, aristas, orden topológico e impacto |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- `target/manifest.json` generado por `dbt parse`.
- Lista de aristas `padre -> hijo` del proyecto Nexo.
- Orden topológico impreso, con staging primero y marts al final.
- Raíces (staging) y hojas (marts) identificadas.
- Descendientes de `stg_customers` calculados: `dim_customers`.

## Duración

15 minutos.
