{{ config(materialized='view') }}

with source as (

    select * from {{ source('raw', 'orders') }}

),

renamed as (

    select
        order_id,
        cast(customer_id as integer) as customer_id,
        customer_name,
        customer_email,
        cast(order_date as timestamp) as order_date,
        status,
        coalesce(currency, 'EUR') as currency,
        shipping_address,
        shipping_city,
        shipping_zip,
        cast(n_items as integer) as n_items,
        cast(total_amount as numeric(12, 2)) as total_amount,
        -- Derivados útiles
        date_trunc('month', cast(order_date as timestamp)) as order_month,
        case
            when status = 'delivered' then true
            else false
        end as is_delivered

    from source
    where status != 'cancelled'

)

select * from renamed
