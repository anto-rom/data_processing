# Evidencias — Intermediate y Marts

## Autor

Antonio Romero

## Objetivo

Construir las capas intermediate y marts de Nexo Commerce
mediante dbt y PostgreSQL.

## Resultados de ejecución

- dbt compile: código de salida 0
- dbt run: código de salida 0

## Reconciliación de registros

| capa | modelo | registros |
| --- | --- | --- |
| staging | stg_customers | 120 |
| staging | stg_orders | 62 |
| staging | stg_transactions | 150 |
| intermediate | int_orders_enriched | 62 |
| marts | dim_customers | 120 |
| marts | fct_orders | 62 |

## Materializaciones finales

| table_schema | table_name | table_type |
| --- | --- | --- |
| intermediate | int_orders_enriched | VIEW |
| marts | dim_customers | BASE TABLE |
| marts | fct_orders | BASE TABLE |

## Validación de avg_order_value

| errores_calculo | errores_sin_pedidos |
| --- | --- |
| 0 | 0 |

## Cambio de materialización

### Antes

| table_schema | table_name | table_type |
| --- | --- | --- |
| marts | dim_customers | BASE TABLE |

### Después

| table_schema | table_name | table_type |
| --- | --- | --- |
| marts | dim_customers | VIEW |

### Restauración

| table_schema | table_name | table_type |
| --- | --- | --- |
| marts | dim_customers | BASE TABLE |

## Controles de calidad

| indicador | errores |
| --- | --- |
| Pedidos duplicados en intermediate | 0 |
| Clientes duplicados en dimension | 0 |
| Pedidos duplicados en tabla de hechos | 0 |
| Pedidos sin identificador | 0 |
| Clientes sin identificador | 0 |
| Estados de pago invalidos | 0 |
| Segmentos de valor invalidos | 0 |
| Clientes con mas entregas que pedidos | 0 |
| Importes pagados o reembolsados negativos | 0 |
| Errores en gasto medio por pedido | 0 |

## Distribución de pedidos por estado de cobro

| payment_status | total_orders | percentage |
| --- | --- | --- |
| unpaid | 23 | 37.10 |
| fully_paid | 23 | 37.10 |
| partially_paid | 16 | 25.81 |

## Segmentación de clientes

| value_tier | total_customers | total_orders | percentage |
| --- | --- | --- | --- |
| high | 13 | 19 | 10.83 |
| medium | 21 | 29 | 17.50 |
| low | 13 | 14 | 10.83 |
| inactive | 73 | 0 | 60.83 |

## Control de consistencia monetaria

| transaction_currency | order_currency | total_transactions | total_amount |
| --- | --- | --- | --- |
| GBP | EUR | 2 | 599.42 |

## Justificación de la arquitectura

- int_orders_enriched: transformación reutilizable
  que integra pedidos y agregados de pagos.

- dim_customers: dimensión orientada al análisis
  comercial y la segmentación de clientes.

- fct_orders: tabla de hechos destinada al consumo
  mediante informes y herramientas de BI.

## Limitaciones identificadas

- Los agregados financieros deben distinguir monedas.
- El estado de cobro no descuenta los reembolsos.
- Lifetime value representa pagos brutos.
- Se mantienen las reglas originales del ejercicio.

## Conclusión

Los tres modelos se han ejecutado correctamente.
Se ha validado su granularidad, materialización,
volumen de registros y principales reglas de calidad.
