{{ config(materialized='table') }}

with customers as (

    select * from {{ ref('stg_customers') }}

),

orders as (

    select * from {{ ref('int_orders_enriched') }}

),

customer_stats as (

    select
        customer_id,
        count(*) as total_orders,
        sum(case when is_delivered then 1 else 0 end) as delivered_orders,
        sum(total_paid) as lifetime_value,
        min(order_date) as first_order_at,
        max(order_date) as last_order_at

    from orders
    group by customer_id

)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    c.country_code,
    c.signup_date,
    c.segment,
    coalesce(s.total_orders, 0) as total_orders,
    coalesce(s.delivered_orders, 0) as delivered_orders,
    coalesce(s.lifetime_value, 0) as lifetime_value,
    s.first_order_at,
    s.last_order_at,
    case
        when s.lifetime_value >= 500 then 'high'
        when s.lifetime_value >= 100 then 'medium'
        when s.total_orders > 0 then 'low'
        else 'inactive'
    end as value_tier

from customers c
left join customer_stats s on c.customer_id = s.customer_id
