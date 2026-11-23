# Guía del alumno: Procesamiento y transformación de datos

**Lee este documento primero.**

---

## Qué contiene el curso

| Bloque | Sesión | Qué haces |
|---|---|---|
| 1. Fundamentos | 1 | Auditas datos raw, diseñas el pipeline, comparas formatos |
| 2. Python | 1 | Construyes la capa staging con pandas/Polars |
| 3. SQL y dbt | 2 | Montas el proyecto dbt por capas con modelo incremental |
| 4. Calidad | 3 | Testeas, validas y documentas el pipeline |
| 5. Productivización | 3 | Preparas todo para entrega y equipo |

## Calendario

| Fecha | Qué pasa |
|---|---|
| Jueves 3 de diciembre de 2026 | Sesión 1: bloques 1 y 2 (auditoría, formatos, staging en Python) |
| Jueves 10 de diciembre de 2026 | Sesión 2: bloque 3 (proyecto dbt completo) |
| Jueves 17 de diciembre de 2026 | Sesión 3: bloques 4 y 5 (calidad, productivización) y cierre del módulo |

Las sesiones son prácticas: trabajas los notebooks en clase, guiados por el profesor, con un bloque corto de teoría justo antes de cada uno.

## Herramientas

- Docker (obligatorio). El resto se instala dentro del contenedor.
- Python 3.12, pandas, Polars, Pandera.
- SQL y dbt-core sobre PostgreSQL.
- VS Code recomendado.

**Instala y verifica el entorno antes de la sesión del 3 de diciembre** con `shared/guia-instalacion.md` (también estará en el repositorio del curso como `INSTALACION.md`).

Levanta el entorno:

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
```

- Jupyter: http://localhost:8888
- PostgreSQL: localhost:5432 (nexo / nexo / nexo)

## Evaluación

| Componente | Peso | Cómo |
|---|---|---|
| Examen tipo test | 30% | Opción múltiple en el aula virtual |
| Notebooks de clase | 70% | Entregados en tu rama del repositorio |

**Fórmula:** `nota = 0.30 × nota_examen + 0.70 × nota_notebooks`

Nota mínima para aprobar: 5.

## Examen tipo test

- 20 preguntas de opción múltiple con cuatro alternativas.
- Cubre los cinco bloques del curso.
- Se realiza en el aula virtual, en el horario que indique el departamento académico.

## Notebooks de clase

- Repositorio: `gh repo clone franciscosanchezoliveredu/data_processing`
- Los 18 notebooks tienen al final un **reto final evaluable**.
- Entrega: rama `alumno/<tu-nombre>` en el repositorio `data_processing`.
- Trabajas los notebooks en clase, guiados; el reto de cada uno es tu entrega.
- Sin requisitos ocultos: lo que se evalúa está en el propio notebook.

## Recursos

| Recurso | Dónde |
|---|---|
| Instalación y verificación del entorno | `INSTALACION.md` |
| Datos raw | `case_study/data/raw/` |
| Descripción de datos | `case_study/data/README.md` |
| Proyecto dbt de referencia | `case_study/dbt_project/` |
| Notebooks de clase | `blocks/bNN-*/activities/` |
| Checklist de calidad | `shared/templates/quality-checklist.md` |

Las slides de cada lección se proyectan en clase y quedan como material de consulta en el aula virtual.

## Contacto

Dudas en el canal de Discord del máster.
