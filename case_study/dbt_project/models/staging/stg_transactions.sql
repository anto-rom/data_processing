{{ config(materialized='view') }}

with source as (

    select * from {{ source('raw', 'transactions') }}

),

renamed as (

    select
        txn_id,
        nullif(trim(order_id), '') as order_id,
        cast(amount as numeric(12, 2)) as amount,
        currency,
        payment_method,
        cast(txn_timestamp as timestamp) as txn_timestamp,
        status

    from source

),

ranked as (

    -- Los duplicados de txn_id se resuelven quedándose con el primero
    select
        renamed.*,
        row_number() over (
            partition by txn_id
            order by txn_timestamp
        ) as rn

    from renamed

)

select
    txn_id,
    order_id,
    amount,
    currency,
    payment_method,
    txn_timestamp,
    status,
    -- Clasificación del efecto en caja
    case
        when status = 'completed' and amount > 0 then 'income'
        when status = 'refunded' or amount < 0 then 'refund'
        else 'other'
    end as txn_type
from ranked
where rn = 1
