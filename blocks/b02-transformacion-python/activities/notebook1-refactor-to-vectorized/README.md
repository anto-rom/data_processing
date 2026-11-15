# Refactorizar de bucles a código vectorizado

## Objetivo pedagógico

Que el alumno lea un script heredado con bucles fila a fila, mida su coste, lo reescriba con `groupby` y agregaciones vectorizadas, compruebe que los resultados coinciden y justifique el speedup medido.

## Requisitos

- Entorno del caso levantado desde la raíz del repo:

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
```

- Jupyter Lab en http://localhost:8888.
- El notebook busca los datos en `/home/work/case_study/data/raw/` (contenedor) o en `case_study/data/raw` (fuera del contenedor). Se ejecuta desde arriba hacia abajo.
- Dependencias: pandas (incluida en la imagen del contenedor).

## Archivos

| Archivo | Descripción |
|---|---|
| `notebook1-refactor-to-vectorized.ipynb` | Notebook con el script heredado, el refactor y el reto final. |
| `README.md` | Este archivo. |

## Qué debe ver el alumno

- El script heredado `legacy_report` con su tiempo de ejecución sobre 151 filas.
- El crecimiento cuadrático de la búsqueda anidada (100 filas son 10.000 comparaciones; 800 filas, 640.000).
- La versión vectorizada con las mismas métricas y la comprobación `¿Mismos resultados? True`.
- La medición a escala con 1.510 filas, donde el speedup supera holgadamente 5x (en la máquina de referencia, en torno a 28x).
- Un resumen con los tiempos y el speedup de ambos volúmenes.

## Duración estimada

- 25 minutos.
