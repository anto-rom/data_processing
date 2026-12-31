# Evidencias — Modelo incremental

## Autor

Antonio Romero

## Objetivo

Convertir fct_orders en un modelo incremental,
validar su idempotencia e incorporar nuevos pedidos.

## Configuración SQL

```sql
{{ config(
    materialized='incremental',
    unique_key='order_id',
    on_schema_change='sync_all_columns'
) }}

-- Hecho de pedidos con procesamiento incremental
select *
from {{ ref('int_orders_enriched') }}

{% if is_incremental() %}
    where order_date > (
        select max(order_date)
        from {{ this }}
    )
{% endif %}

```

## Resultados de las ejecuciones

| ejecucion | registros |
| --- | --- |
| Estado inicial | 62 |
| Primera ejecución sin filtro | 62 |
| Segunda ejecución sin filtro | 62 |
| Primera ejecución con filtro | 65 |
| Segunda ejecución con filtro | 65 |
| Incorporación de nuevos pedidos | 65 |
| Reejecución final | 65 |

## Reconciliación de volúmenes

| capa | modelo | registros |
| --- | --- | --- |
| raw | orders | 83 |
| staging | stg_orders | 65 |
| intermediate | int_orders_enriched | 65 |
| marts | fct_orders | 65 |

## Nuevos pedidos incorporados

| order_id | customer_id | order_date | status | currency | total_amount | total_paid | payment_status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ORD-9001 | 1 | 2024-12-01 10:00:00 | delivered | EUR | 49.99 | 0 | unpaid |
| ORD-9002 | 2 | 2024-12-02 11:00:00 | shipped | EUR | 99.98 | 0 | unpaid |
| ORD-9003 | 3 | 2024-12-03 12:00:00 | pending | EUR | 19.99 | 0 | unpaid |

## Controles de calidad

| indicador | errores |
| --- | --- |
| Pedidos duplicados en marts | 0 |
| Identificadores nulos | 0 |
| Fechas de pedido nulas | 0 |
| Pedidos cancelados en marts | 0 |
| Pedidos de intermediate ausentes en marts | 0 |
| Pedidos de marts ausentes en intermediate | 0 |
| Nuevos pedidos duplicados en raw | 0 |

## Criterios de aceptación

- Materialización incremental configurada.
- Clave única order_id declarada.
- Filtro is_incremental incorporado.
- Doble ejecución sin duplicidades.
- Incorporación de tres nuevos pedidos.
- Reejecución posterior sin duplicidades.

## Limitaciones identificadas

- El watermark utiliza order_date.
- No se detectan actualizaciones de pedidos antiguos.
- Los datos recibidos con retraso pueden quedar excluidos.
- Los pagos posteriores pueden no actualizar el mart.
- Las eliminaciones en origen no se propagan.
- La dimensión de clientes requiere su propia actualización.
- Las ejecuciones con filtro incremental se repitieron
después de incorporar los tres pedidos nuevos.
Por este motivo, sus contadores muestran 65 registros.
La idempotencia se mantiene y no se generan duplicados.

## Mejoras propuestas

- Incorporar timestamps de actualización.
- Utilizar metadatos de ingesta.
- Definir ventanas de reprocesamiento.
- Implementar controles de reconciliación periódicos.

## Conclusión

El modelo incremental ha incorporado tres pedidos,
pasando de 62 a 65 registros.

Las reejecuciones sin datos nuevos mantienen
el volumen y los controles de calidad no detectan
duplicidades ni inconsistencias de claves.

Se conserva la implementación académica y se
documentan las limitaciones para entornos productivos.
