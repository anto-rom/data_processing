# Guía del alumno: Procesamiento y transformación de datos

**Lee este documento primero.**

---

## Qué contiene el curso

| Bloque | Sesión | Qué haces |
|---|---|---|
| 1. Fundamentos | 1 | Auditas datos crudos, diseñas el pipeline, comparas formatos |
| 2. Python | 1 | Construyes la capa staging con pandas/Polars |
| 3. SQL y dbt | 2 | Montas el proyecto dbt por capas con modelo incremental |
| 4. Calidad | 3 | Testeas, validas y documentas el pipeline |
| 5. Productivización | 3 | Preparas todo para entrega y equipo |

## Calendario

| Fecha | Qué pasa |
|---|---|
| Jueves 3 de diciembre de 2026 | Sesión 1: bloques 1 y 2 (auditoría, formatos, staging en Python) |
| Jueves 10 de diciembre de 2026 | Sesión 2: bloque 3 (proyecto dbt completo) |
| Jueves 17 de diciembre de 2026 | Sesión 3: bloques 4 y 5 (calidad, productivización) y briefing del proyecto |
| 31 de diciembre de 2026 | Fecha límite de entrega del proyecto |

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
| Tests de bloque (5) | 30% | CertiDevs. 10 preguntas de opción múltiple por test. |
| Proyecto práctico | 70% | Repositorio Git individual. Rúbrica pública. |

**Fórmula:** `nota = 0.30 × media_tests + 0.70 × nota_proyecto`

Nota mínima para aprobar: 5.

## Tests de bloque

- Se publican tras cada bloque.
- 15 minutos, 10 preguntas.
- Compatibles con corrección automática.
- Cada test pesa un 6% de la nota total.

## Proyecto práctico

- Repositorio: `gh repo clone franciscosanchezoliveredu/data_processing`
- Enunciado: `blocks/b05-productivizacion/exercise/README.md`
- Rúbrica: `evaluacion/rubrica.md`
- Entrega: rama `alumno/<tu-nombre>` en el repositorio `data_processing`.
- **Fecha límite: 31 de diciembre de 2026.**

El proyecto pide un pipeline completo sobre Nexo Commerce:

1. Ingesta y limpieza en Python con validación Pandera.
2. Proyecto dbt con staging, intermediate y marts.
3. Al menos un modelo incremental verificado.
4. Tests de calidad.
5. Documentación.
6. README con decisiones.
7. Instrucciones de reproducción.

## Recursos

| Recurso | Dónde |
|---|---|
| Instalación y verificación del entorno | `INSTALACION.md` |
| Datos crudos | `case_study/data/raw/` |
| Descripción de datos | `case_study/data/README.md` |
| Proyecto dbt de referencia | `case_study/dbt_project/` |
| Notebooks de clase | `blocks/bNN-*/activities/` |
| Checklist de calidad | `shared/templates/quality-checklist.md` |

Las slides de cada lección se proyectan en clase y quedan como material de consulta en el aula virtual.

## Contacto

Dudas en el canal de Discord del máster.
