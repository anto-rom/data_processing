# Notebook 1: Montar un proyecto dbt desde cero

## Objetivo

Que el alumno monte un proyecto dbt mínimo (perfil, proyecto y un modelo), lo compruebe con `dbt debug` y `dbt compile` y sepa qué genera dbt en `target/`.

## Requisitos

- Entorno del curso levantado: `docker compose -f case_study/docker/docker-compose.yml up -d`.
- Jupyter Lab accesible en http://localhost:8888.
- Ningún notebook anterior: este es el primero del bloque.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook1-bootstrap-dbt-project.ipynb` | Notebook de clase con las siete secciones y el reto final |

El proyecto dbt que construye el notebook vive en `/home/work/build/dbt_nexo`. Es material generado, no parte del repositorio del curso.

## Qué debe ver el alumno

- `dbt debug` termina con `All checks passed!`.
- `dbt compile` crea `target/compiled/` con el SQL de `hola_mundo`.
- La vista `public.hola_mundo` aparece en PostgreSQL tras `dbt run`.
- El mini ejercicio deja un segundo modelo `hola_mundo_2` funcionando.

## Duración

25 minutos.
