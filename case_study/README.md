# Nexo Commerce: Caso de estudio

**Nexo Commerce** es un marketplace ficticio de electrónica y hogar que opera en España. Vende directamente y a través de vendedores externos. Su factoría de datos es reciente: los sistemas de venta funcionan, pero nadie ha montado un pipeline de transformación fiable.

## Por qué este caso

El enunciado del módulo pide convertir ficheros crudos heterogéneos en un modelo analítico por capas. Nexo encaja porque:

- Un **CSV con encoding inconsistente** (exportado desde un sistema heredado).
- Un **JSON anidado** (API de pedidos con estructura jerárquica).
- Un **volcado de tabla transaccional** (pagos de una base de datos transaccional).

Los tres existen de forma natural en un e-commerce.

## Personajes

| Persona | Rol | Qué le pasa |
|---|---|---|
| Ana García | Coordinadora de datos | Recibe los tres ficheros y no sabe por dónde empezar |
| Carlos Ruiz | Analista de negocio | Necesita informes de pedidos y clientes, ya |
| Marta López | Ingeniera de datos | Hereda el pipeline y lo tiene que mantener |

## Sistemas de origen

| Sistema | Fichero | Formato | Problemas conocidos |
|---|---|---|---|
| CRM heredado (CRM-Legacy) | `customers.csv` | CSV, encoding Latin-1 | Acentos rotos en UTF-8, duplicados, fechas inconsistentes, emails vacíos |
| API de pedidos (Orders API v2) | `orders.json` | JSON anidado | Cliente embebido, items en array, dirección anidada, campos opcionales |
| Base de datos de pagos (PayDB) | `transactions.csv` | CSV volcado | Reembolsos negativos, múltiples pagos por pedido, estados variados |

## Hilo narrativo

1. **Sesión 1 (Bloques 1-2):** Ana recibe los tres ficheros. Se auditan, se comparen formatos y se construye la capa staging en Python.
2. **Sesión 2 (Bloque 3):** Marta monta el proyecto dbt y replica staging, añade intermediate y marts, con un modelo incremental.
3. **Sesión 3 (Bloques 4-5):** Se testea todo, se documenta, se revisa el código entre compañeros y se optimiza el modelo más lento.

## Estructura

```
case_study/
├── README.md              # Este archivo
├── data/
│   ├── README.md          # Descripción detallada de los datos y problemas
│   ├── raw/               # Ficheros crudos tal cual llegan
│   │   ├── customers.csv
│   │   ├── orders.json
│   │   └── transactions.csv
│   └── processed/         # Salidas de los pipelines (no versionar)
├── docker/
│   ├── docker-compose.yml
│   ├── notebook.Dockerfile
│   └── dbt.Dockerfile
└── dbt_project/           # Proyecto dbt de referencia
    ├── dbt_project.yml
    ├── profiles.yml
    ├── models/
    ├── macros/
    ├── seeds/
    └── tests/
```

## Cómo levantar el entorno

```bash
docker compose -f case_study/docker/docker-compose.yml up --build
```

- Jupyter Lab: http://localhost:8888
- PostgreSQL: localhost:5432 (usuario `nexo`, password `nexo`, db `nexo`)
