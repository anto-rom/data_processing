# Tests públicos del proyecto final

Estos tests definen el comportamiento esperado. Son tu lista de tareas y tu Quality Gate.

```bash
docker compose -f case_study/docker/docker-compose.yml up --build -d
docker compose -f case_study/docker/docker-compose.yml exec dbt \
  pytest /home/work/blocks/b05-productivizacion/exercise/tests/ -v
```

## Qué verifican

| Test | Qué comprueba |
|---|---|
| `test_structure` | Existen las carpetas y ficheros mínimos |
| `test_ingestion_script` | Hay script de ingesta en Python |
| `test_pandera_validation` | Hay validación de esquema con Pandera |
| `test_dbt_project` | El proyecto dbt tiene dbt_project.yml y profiles.yml |
| `test_dbt_layers` | Existen modelos en staging, intermediate y marts |
| `test_incremental_model` | Al menos un modelo es incremental con unique_key |
| `test_dbt_tests_defined` | Hay tests declarados en schema.yml |
| `test_documentation` | Hay descripciones de modelos y columnas |
| `test_readme` | Hay README con decisiones y reproducción |
| `test_dbt_compiles` | `dbt compile` pasa sin errores |

## Reglas

- Sin requisitos ocultos: todo lo evaluado aparece en el enunciado (`README.md` de `exercise/`).
- Si un test falla, el mensaje te dice qué falta.
- No tests ocultos. No sorpresas.
