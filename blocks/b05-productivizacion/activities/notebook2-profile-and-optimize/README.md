# Notebook 2: Perfilar una consulta lenta y optimizarla con métricas

## Objetivo

Que el alumno mida una consulta de informe, identifique su cuello de botella con `EXPLAIN ANALYZE`, la optimice (menos columnas, agregación previa y tabla materializada) y compare antes y después con números.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- Bloque 3 completado: el notebook reconstruye el pipeline entero, pero espera los modelos escritos.
- PostgreSQL accesible desde el contenedor del notebook.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook2-profile-and-optimize.ipynb` | Notebook de clase: medición, plan, optimización y comparativa |

El proyecto dbt del alumno vive en `/home/work/build/dbt_nexo`.

## Qué debe ver el alumno

- Tiempo medio de la consulta lenta con `time.perf_counter` y sus filas escaneadas.
- Un plan `EXPLAIN ANALYZE` con el `Nested Loop` y las filas descartadas en la unión.
- La versión optimizada con su tiempo y sus filas escaneadas.
- La tabla de comparación con el speedup calculado.
- Los mini ejercicios miden una consulta simple y una versión intermedia.

## Duración

30 minutos.
