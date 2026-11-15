# Proyecto de transformación: Nexo Commerce

Este directorio es tu punto de partida. Rellénalo **en tu rama** (`alumno/<tu-nombre>`): no hace falta copiarlo a otro sitio.

## Estructura esperada

```
skeleton/
├── README.md              # Tus criterios de diseño y cómo lo corres (lo rellenas tú)
├── ingestion/
│   ├── ingest.py          # Lectura de los 3 ficheros crudos
│   ├── validate.py        # Validación con Pandera
│   └── requirements.txt
└── dbt_project/
    ├── dbt_project.yml
    ├── profiles.yml
    ├── models/
    │   ├── sources.yml
    │   ├── staging/       # Al menos 3 modelos stg_*
    │   ├── intermediate/  # Al menos 1 modelo int_*
    │   └── marts/         # Al menos 2 modelos fct_*/dim_*
    │       └── schema.yml # Tests + descripciones
    └── macros/
```

Los tests públicos **no** están aquí: viven en `../tests/` y son tu Quality Gate.

## Cómo empezar

1. Trabaja en tu rama: este directorio es el que se evalúa.
2. Rellena `ingestion/` con la lectura y limpieza en Python.
3. Monta el proyecto dbt en `dbt_project/`.
4. Completa este `README.md`: qué criterios de diseño has seguido, por qué, y cómo se pone en marcha el pipeline entero desde una máquina limpia.
5. Corre la batería de tests: `pytest blocks/b05-productivizacion/exercise/tests/ -v` (desde el contenedor dbt).

## Recursos

- Datos crudos: `case_study/data/raw/`
- Proyecto dbt de referencia: `case_study/dbt_project/`
- Enunciado completo: `exercise/README.md`
- Checklist de calidad: `shared/templates/quality-checklist.md`
- Rúbrica: `evaluacion/rubrica.md`
