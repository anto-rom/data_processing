# Notebook 3: Validar el esquema de ingesta con Pandera

## Objetivo

Que el alumno defina un `DataFrameSchema` para los clientes de Nexo, valide con él datos buenos y datos corruptos, y explique por qué Pandera vive en la ingesta y dbt test en los modelos.

## Requisitos

- Entorno del curso levantado y Jupyter Lab en http://localhost:8888.
- pandas y Pandera instalados en el contenedor (incluidos en el entorno del curso).
- No necesita dbt ni PostgreSQL: el notebook es de Python puro.

## Archivos

| Archivo | Contenido |
|---|---|
| `notebook3-schema-validation-pandera.ipynb` | Notebook de clase: contrato, validación en verde y en rojo |

## Qué debe ver el alumno

- `customers.csv` leído en Latin-1 y limpio (120 filas tras deduplicar).
- Un contrato con tipos, nulos, `isin`, `str_matches` y unicidad.
- Validación correcta sobre los datos buenos.
- Cuatro fallos rechazados a la vez en una tabla: `segment`, `email`, `customer_id` y `signup_date`.
- Los mini ejercicios añaden unicidad con duplicado y una columna opcional.

## Duración

20 minutos.
