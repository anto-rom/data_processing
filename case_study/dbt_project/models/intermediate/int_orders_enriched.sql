{{ config(materialized='view') }}

with orders as (

    select * from {{ ref('stg_orders') }}

),

order_items as (

    select * from {{ ref('stg_order_items') }}

),

transactions as (

    select * from {{ ref('stg_transactions') }}

),

order_totals as (

    select
        order_id,
        sum(case when txn_type = 'income' then amount else 0 end) as total_paid,
        sum(case when txn_type = 'refund' then abs(amount) else 0 end) as total_refunded,
        count(*) filter (where txn_type = 'income') as n_payments,
        max(txn_timestamp) as last_payment_at

    from transactions
    where order_id is not null
    group by order_id

),

items_agg as (

    select
        order_id,
        sum(qty) as total_units,
        sum(qty * unit_price) as items_amount,
        count(*) as n_lines

    from order_items
    group by order_id

)

select
    o.order_id,
    o.customer_id,
    o.customer_name,
    o.order_date,
    o.order_month,
    o.status,
    o.currency,
    o.is_delivered,
    o.shipping_city,
    coalesce(i.total_units, 0) as total_units,
    coalesce(i.items_amount, 0) as items_amount,
    coalesce(i.n_lines, 0) as n_lines,
    coalesce(t.total_paid, 0) as total_paid,
    coalesce(t.total_refunded, 0) as total_refunded,
    coalesce(t.n_payments, 0) as n_payments,
    t.last_payment_at,
    case
        when coalesce(t.total_paid, 0) >= coalesce(i.items_amount, 0) then 'fully_paid'
        when coalesce(t.total_paid, 0) > 0 then 'partially_paid'
        else 'unpaid'
    end as payment_status

from orders o
left join items_agg i on o.order_id = i.order_id
left join order_totals t on o.order_id = t.order_id
