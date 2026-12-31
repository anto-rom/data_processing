# Evidencias — Capa staging de Nexo Commerce

## Autor

Antonio Romero

## Objetivo

Construir y validar la capa staging mediante dbt
y PostgreSQL.

## Resultados de ejecución

- dbt compile: código de salida 0
- dbt run: código de salida 0
- dbt test: código de salida 0

## Modelos materializados

| table_schema | table_name | table_type |
| --- | --- | --- |
| staging | stg_customers | VIEW |
| staging | stg_orders | VIEW |
| staging | stg_transactions | VIEW |

## Fuentes declaradas

| source | table | description |
| --- | --- | --- |
| raw | customers | Clientes del CRM heredado. Encoding Latin-1, con duplicados. |
| raw | orders | Pedidos de la Orders API. JSON anidado aplanado a tabla. |
| raw | transactions | Pagos de PayDB. Incluye reembolsos negativos. |
| raw | order_items | Lineas de producto desanidadas del JSON de pedidos. |

## Reconciliación RAW vs STAGING

| dataset | raw_rows | staging_rows | removed_rows | retention_pct |
| --- | --- | --- | --- | --- |
| customers | 124 | 120 | 4 | 96.77 |
| orders | 80 | 62 | 18 | 77.5 |
| transactions | 151 | 150 | 1 | 99.34 |

## Controles de calidad

| indicador | errores |
| --- | --- |
| Clientes duplicados | 0 |
| Emails vacios | 0 |
| Paises no normalizados | 0 |
| Fechas de alta nulas | 0 |
| Pedidos cancelados en staging | 0 |
| Monedas ausentes en pedidos | 0 |
| Transacciones duplicadas | 0 |
| Tipos de transaccion invalidos | 0 |

## Justificación de registros eliminados

| clientes_duplicados | pedidos_cancelados | transacciones_duplicadas |
| --- | --- | --- |
| 4 | 18 | 1 |

## Clasificación de transacciones por moneda

| currency | txn_type | total_transactions | total_amount |
| --- | --- | --- | --- |
| EUR | income | 69 | 17786.53 |
| EUR | other | 48 | 11973.45 |
| EUR | refund | 31 | -8458.83 |
| GBP | income | 2 | 599.42 |

## Decisiones de transformación

- Deduplicar clientes y transacciones.
- Normalizar fechas, textos y códigos de país.
- Convertir emails vacíos a valores nulos.
- Excluir pedidos cancelados según el ejercicio.
- Asignar EUR cuando no existe moneda en pedidos.
- Mantener separados los importes por moneda.

## Conclusión

Los modelos staging se han materializado como vistas
en PostgreSQL y han superado los tests de dbt y los
controles adicionales de calidad.
