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

## Hallazgo DQ-001 — Inconsistencia monetaria

- Severidad propuesta: alta.
- Capa de origen: intermediate.
- Modelo: int_orders_enriched.
- Transacciones afectadas: 2.
- Pedidos afectados: 2.
- Clientes afectados: 2.
- Importe identificado: 599,42 GBP.
- Estado: identificado y pendiente de remediación.

### Causa raíz

Los pagos se agregan por order_id sin distinguir
la moneda de la transacción.

### Registros afectados

| txn_id | order_id | customer_id | transaction_amount | transaction_currency | order_currency | txn_type | order_amount | total_paid | payment_status | lifetime_value | avg_order_value | value_tier |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| TXN-0081 | ORD-0011 | 63 | 226.22 | GBP | EUR | income | 594.92 | 990.94 | fully_paid | 990.94 | 990.94 | high |
| TXN-0021 | ORD-0048 | 119 | 373.20 | GBP | EUR | income | 124.96 | 1188.55 | fully_paid | 1188.55 | 1188.55 | high |

### Impacto potencial

La inconsistencia puede propagarse a total_paid,
payment_status, lifetime_value, avg_order_value
y value_tier.

### Acción correctiva propuesta

Validar la correspondencia monetaria entre pedidos
y transacciones antes de realizar las agregaciones.

Cuando se permitan operaciones multidivisa, aplicar
una conversión FX documentada y conservar los
importes y monedas originales.

### Decisión

Se mantiene la implementación original del profesor
para garantizar la compatibilidad con los siguientes
ejercicios. La incidencia queda documentada.
