{{ config(materialized='view') }}

with source as (

    -- ctid es una columna de sistema: hay que pedirla explícitamente
    select *, ctid from {{ source('raw', 'customers') }}

),

renamed as (

    select
        cast(customer_id as integer) as customer_id,
        trim(first_name) as first_name,
        trim(last_name) as last_name,
        nullif(trim(email), '') as email,
        initcap(trim(city)) as city,
        case
            when upper(trim(country)) in ('ES', 'ESP', 'ESPAÑA') then 'ES'
            else upper(trim(country))
        end as country_code,
        case
            -- Formato DD/MM/YYYY
            when signup_date ~ '^\d{2}/\d{2}/\d{4}$'
                then to_date(signup_date, 'DD/MM/YYYY')
            -- Formato YYYY-MM-DD
            else cast(signup_date as date)
        end as signup_date,
        lower(trim(segment)) as segment,
        -- ctid es el orden físico de la tabla: el primer registro en llegar
        row_number() over (partition by customer_id order by ctid) as rn

    from source

)

select
    customer_id,
    first_name,
    last_name,
    email,
    city,
    country_code,
    signup_date,
    segment
from renamed
where rn = 1
