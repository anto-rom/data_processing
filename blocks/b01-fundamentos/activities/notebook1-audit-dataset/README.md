# Auditoría del dataset de Nexo Commerce

## Objetivo pedagógico

Que el alumno sepa auditar un dataset raw antes de transformarlo: 
- Inventariar ficheros.
- Detectar encoding.
- Inspeccionar estructuras anidadas.
- Contabilizar problemas de calidad numéricamente.

El entregable es un inventario en Markdown con la acción propuesta por fichero.

## Requisitos

- Entorno del caso levantado desde la raíz del repo:

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
```

- Jupyter Lab en http://localhost:8888.
- El notebook busca los datos en `/home/work/case_study/data/raw/` (contenedor) o en `case_study/data/raw/` (fuera del contenedor). Se ejecuta desde arriba hacia abajo.
- Dependencias: pandas (incluida en la imagen del contenedor).

## Archivos

| Archivo | Descripción |
|---|---|
| `notebook1-audit-dataset.ipynb` | Notebook de la actividad con 5 secciones y reto final. |
| `README.md` | Este archivo. |

## Qué debe ver el alumno

- El error de UTF-8 al leer `customers.csv` y la lectura correcta con latin-1.
- 124 filas de clientes, 80 pedidos y 151 transacciones.
- Los problemas contados: 4 `customer_id` duplicados, 13 emails vacíos, 41 fechas en DD/MM/YYYY, 3 valores distintos de `country`, 1 `txn_id` duplicado, 7 `order_id` vacíos y 31 reembolsos negativos.
- La estructura anidada de `orders.json`: 11 pedidos sin shipping, 7 sin currency y 1 sin items.
- Una tabla consolidada de problemas al final de la sección 5.

## Duración estimada

- 20 minutos.
