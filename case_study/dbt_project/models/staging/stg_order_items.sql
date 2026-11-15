{{ config(materialized='view') }}

-- Nota: en el proyecto real, order_items se genera desde el JSON aplanado.
-- Este modelo asume que la tabla raw.order_items ya existe tras la ingesta Python.
with source as (

    select * from {{ source('raw', 'order_items') }}

)

select
    order_id,
    product_id,
    product_name,
    cast(qty as integer) as qty,
    cast(unit_price as numeric(10, 2)) as unit_price,
    cast(qty as numeric(10, 2)) * cast(unit_price as numeric(10, 2)) as line_amount

from source
