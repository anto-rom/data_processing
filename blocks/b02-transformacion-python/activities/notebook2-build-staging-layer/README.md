# Construir la capa staging de Nexo Commerce

## Objetivo pedagógico

Que el alumno construya `staging_customers` con pandas siguiendo decisiones de limpieza documentadas: tipado explícito, nombres de columna normalizados, deduplicación, nulos, fechas, país y strip. El entregable es una función que devuelve el DataFrame limpio y pasa la batería de comprobaciones.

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
| `notebook2-build-staging-layer.ipynb` | Notebook con las 8 secciones de limpieza y el reto final. |
| `README.md` | Este archivo. |

## Qué debe ver el alumno

- La carga con latin-1, tipado explícito y `keep_default_na=False`.
- El descubrimiento de los 4 `customer_id` repetidos y la resolución con `keep="first"` (124 filas a 120).
- La conversión de 13 emails vacíos a nulo.
- `signup_date` como datetime con las dos normalizadas a un solo formato.
- `country` solo con el valor `ES` después del `replace`.
- Cero celdas con espacios extra después del `strip()`.
- La celda de verificación del reto imprimiendo `TODO CORRECTO` cuando la función del alumno está completa.

## Duración estimada

- 30 minutos.
