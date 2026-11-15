# pandas frente a Polars: la misma transformación, dos librerías

## Objetivo pedagógico

Que el alumno ejecute las mismas operaciones (carga, agregación y filtro con orden) con pandas y Polars sobre `transactions.csv`, mida los tiempos, compare las dos APIs y escriba una recomendación de uso para los casos concretos de Nexo.

## Requisitos

- Entorno del caso levantado desde la raíz del repo:

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
```

- Jupyter Lab en http://localhost:8888.
- El notebook busca los datos en `/home/work/case_study/data/raw/` (contenedor) o en `case_study/data/raw` (fuera del contenedor). Se ejecuta desde arriba hacia abajo.
- Dependencias: pandas y polars (incluidas en la imagen del contenedor).

## Archivos

| Archivo | Descripción |
|---|---|
| `notebook4-pandas-vs-polars.ipynb` | Notebook con las 6 secciones de comparativa y el reto final. |
| `README.md` | Este archivo. |

## Qué debe ver el alumno

- La misma carga en las dos librerías, con el esquema de Polars al final.
- La misma agregación por `status` en las dos, con la comprobación `¿Mismos totales? True`.
- Los tiempos de las tres operaciones: en la máquina de referencia, pandas gana en la carga del fichero pequeño y Polars gana en agregación y filtro.
- La tabla de sintaxis lado a lado de las dos APIs.
- La tabla de recomendaciones por caso de uso.
- El reto final: tabla de tiempos de 3 operaciones y una recomendación escrita de al menos 5 líneas.

## Duración estimada

- 20 minutos.
