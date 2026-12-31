# Evidencias — Batería de tests de Nexo Commerce

## Autor

Antonio Romero

## Objetivo

Diseñar e implementar una batería de controles
de calidad mediante los tests genéricos de dbt.

## Reconciliación de volúmenes

| capa | modelo | registros |
| --- | --- | --- |
| raw | orders | 80 |
| staging | stg_orders | 62 |
| intermediate | int_orders_enriched | 62 |
| marts | fct_orders | 62 |

## Diseño de la batería de tests

| test | columna | dimension | por_que_importa |
| --- | --- | --- | --- |
| unique | stg_customers.customer_id | Unicidad | Evita duplicar clientes y métricas. |
| not_null | stg_customers.customer_id | Completitud | Garantiza la identificación del cliente. |
| not_null (warn) | stg_customers.email | Completitud | Detecta problemas de contactabilidad. |
| not_null | stg_customers.signup_date | Completitud | Permite analizar antigüedad y cohortes. |
| accepted_values | stg_customers.segment | Validez | Garantiza una segmentación consistente. |
| unique | stg_orders.order_id | Unicidad | Evita contabilizar pedidos varias veces. |
| not_null | stg_orders.order_id | Completitud | Garantiza la trazabilidad del pedido. |
| accepted_values | stg_orders.status | Validez | Impide estados no permitidos en staging. |
| unique | stg_transactions.txn_id | Unicidad | Evita duplicar importes financieros. |
| not_null | stg_transactions.txn_id | Completitud | Garantiza la identificación de cada pago. |

## Tests declarados por modelo

| modelo | tests_declarados |
| --- | --- |
| stg_customers | 5 |
| stg_orders | 3 |
| stg_transactions | 2 |

## Configuración schema.yml

```yaml
version: 2
models:
- name: stg_customers
  description: Clientes limpios y deduplicados.
  columns:
  - name: customer_id
    data_tests:
    - unique
    - not_null
  - name: email
    data_tests:
    - not_null:
        config:
          severity: warn
  - name: signup_date
    data_tests:
    - not_null
  - name: segment
    data_tests:
    - accepted_values:
        values:
        - premium
        - standard
        - vip
- name: stg_orders
  description: Pedidos sin cancelados.
  columns:
  - name: order_id
    data_tests:
    - unique
    - not_null
  - name: status
    data_tests:
    - accepted_values:
        values:
        - delivered
        - shipped
        - pending
- name: stg_transactions
  description: Pagos deduplicados.
  columns:
  - name: txn_id
    data_tests:
    - unique
    - not_null

```

## Resultados de dbt test

Código de salida: 0

| test | estado | incumplimientos | severidad | tiempo_segundos |
| --- | --- | --- | --- | --- |
| accepted_values_stg_customers_segment__premium__standard__vip | pass | 0 | ERROR | 0.1341 |
| accepted_values_stg_orders_status__delivered__shipped__pending | pass | 0 | ERROR | 0.1334 |
| not_null_stg_customers_customer_id | pass | 0 | ERROR | 0.1362 |
| not_null_stg_customers_email | warn | 13 | WARN | 0.1378 |
| not_null_stg_transactions_txn_id | pass | 0 | ERROR | 0.1015 |
| not_null_stg_customers_signup_date | pass | 0 | ERROR | 0.1047 |
| unique_stg_customers_customer_id | pass | 0 | ERROR | 0.1126 |
| not_null_stg_orders_order_id | pass | 0 | ERROR | 0.1213 |
| unique_stg_orders_order_id | pass | 0 | ERROR | 0.0626 |
| unique_stg_transactions_txn_id | pass | 0 | ERROR | 0.0643 |

## Resumen por estado

| estado | total |
| --- | --- |
| pass | 9 |
| warn | 1 |

## Indicadores de calidad

| indicador | valor |
| --- | --- |
| Tests ejecutados | 10.0 |
| Tests superados | 9.0 |
| Tests con advertencias | 1.0 |
| Tests con errores | 0.0 |
| Tasa de tests superados (%) | 90.0 |

## Advertencias identificadas

| test | estado | incumplimientos | severidad | tiempo_segundos |
| --- | --- | --- | --- | --- |
| not_null_stg_customers_email | warn | 13 | WARN | 0.1378 |

## Completitud del email

| total_clientes | clientes_con_email | clientes_sin_email | completitud_pct |
| --- | --- | --- | --- |
| 120 | 107 | 13 | 89.17 |

## Criterios de aceptación

- Tabla de diseño con al menos seis controles.
- Diez tests declarados en schema.yml.
- Ejecución de dbt test sin errores críticos.
- Advertencia conocida identificada y documentada.

## Decisiones de diseño

- Las claves primarias se consideran críticas.
- La ausencia de email genera una advertencia.
- Los dominios de valores se validan mediante
  accepted_values.
- Se reconstruyeron los modelos con full-refresh
  para recuperar el estado original del dataset.

## Limitaciones

- Los tests actuales cubren principalmente
  unicidad, completitud y validez.
- accepted_values no sustituye a not_null.
- La consistencia monetaria requiere controles
  específicos.
- No se han implementado controles de frescura.
- No se ha incorporado todavía la integridad
  referencial mediante relationships.
- La tasa de tests superados no representa
  por sí sola la calidad global del dato.

## Conclusión

Se ha diseñado e implementado una batería
reproducible de diez tests.

La ejecución no presenta errores críticos.
Las advertencias conocidas se mantienen
visibles para facilitar su seguimiento.

Los resultados se han extraído automáticamente
de los artefactos generados por dbt.
