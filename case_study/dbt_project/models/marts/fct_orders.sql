{{ config(
    materialized='incremental',
    unique_key='order_id',
    on_schema_change='sync_all_columns'
) }}

with orders as (

    select * from {{ ref('int_orders_enriched') }}

)

select *
from orders

{% if is_incremental() %}
-- Solo procesar pedidos desde la última ejecución
where order_date > (select coalesce(max(order_date), '1900-01-01') from {{ this }})
{% endif %}
