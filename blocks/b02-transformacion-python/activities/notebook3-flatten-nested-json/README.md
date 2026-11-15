# Aplanar el JSON anidado de pedidos

## Objetivo pedagógico

Que el alumno convierta `orders.json` en dos tablas planas: `staging_orders` (una fila por pedido) y `staging_order_items` (una fila por línea de item), manejando campos opcionales y arrays anidados.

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
| `notebook3-flatten-nested-json.ipynb` | Notebook con las 7 secciones de aplanado y el reto final. |
| `README.md` | Este archivo. |

## Qué debe ver el alumno

- La estructura de 80 pedidos: 11 sin shipping, 7 sin currency y 1 sin items (`ORD-0008`).
- `customer` aplanado a 3 columnas con `pd.json_normalize`.
- `shipping` desanidado con nulos donde el pedido no trae envío.
- 197 líneas de item tras hacer `explode` de los 197 items (198 filas explotadas menos el item nulo).
- El total de los pedidos: 31.305,92.
- La celda de verificación del reto comprobando formas, columnas, nulos y cuadre de totales.

## Duración estimada

- 20 minutos.
