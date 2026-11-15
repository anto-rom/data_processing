# CSV frente a Parquet: medir antes de decidir

## Objetivo pedagógico

Que el alumno mida con `time.perf_counter` el tamaño y el tiempo de lectura de CSV y Parquet sobre los mismos datos de Nexo, y escriba un criterio propio para elegir formato según el volumen y el caso de uso.

## Requisitos

- Entorno del caso levantado desde la raíz del repo:

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
```

- Jupyter Lab en http://localhost:8888.
- El notebook busca los datos en `/home/work/case_study/data/raw/` (contenedor) o en `case_study/data/raw` (fuera del contenedor). Se ejecuta desde arriba hacia abajo.
- Dependencias: pandas y pyarrow (incluidas en la imagen del contenedor).
- Los ficheros Parquet del notebook se escriben en un directorio temporal del sistema.

## Archivos

| Archivo | Descripción |
|---|---|
| `notebook2-csv-vs-parquet.ipynb` | Notebook de la actividad con 5 secciones y reto final. |
| `README.md` | Este archivo. |

## Qué debe ver el alumno

- Las medidas de `customers.csv` (124 filas): en esta escala Parquet no siempre gana, y el notebook lo explica.
- Las medidas de `transactions.csv` (151 filas).
- La comparación con el conjunto escalado a 12.400 filas: Parquet pesa mucho menos y se lee más rápido.
- Una tabla comparativa por formato y una conclusión escrita de 5 líneas en el reto final.

## Duración estimada

- 20 minutos.
