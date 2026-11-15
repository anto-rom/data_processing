# Diseñar el pipeline de Nexo Commerce

## Objetivo pedagógico

Que el alumno pase de la auditoría al diseño: definir las capas raw, staging, intermediate y marts, asignar qué transformación vive en cada capa para cada fuente, y entregar un diagrama Mermaid más una tabla de decisiones.

## Requisitos

- Entorno del caso levantado desde la raíz del repo:

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
```

- Jupyter Lab en http://localhost:8888.
- El notebook busca los datos en `/home/work/case_study/data/raw/` (contenedor) o en `case_study/data/raw` (fuera del contenedor). Se ejecuta desde arriba hacia abajo.
- Dependencias: pandas (incluida en la imagen del contenedor).
- El diagrama Mermaid se renderiza en editores que lo soporten (por ejemplo, VS Code con la extensión de Markdown Preview Mermaid Support). En Jupyter se lee como texto.

## Archivos

| Archivo | Descripción |
|---|---|
| `notebook3-design-the-pipeline.ipynb` | Notebook de la actividad con 5 secciones y reto final. |
| `README.md` | Este archivo. |

## Qué debe ver el alumno

- El resumen de problemas de las tres fuentes, con número de filas.
- La tabla de capas con responsabilidad y límites de cada una.
- La matriz fuente por capa con 12 decisiones de transformación.
- Un ejemplo pequeño de diagrama Mermaid en la sección 5.
- El reto final: un diagrama con las 3 fuentes, las 4 capas y al menos 6 flechas, más una tabla de decisiones que la celda de verificación comprueba.

## Duración estimada

- 20 minutos.
