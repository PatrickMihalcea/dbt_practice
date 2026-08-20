with order_items as (
    select * from {{ ref('int_order_items') }}
),

orders as (
    select * from {{ ref('stg_tpch_orders') }}
),

final as (
    select
        orders.order_id,
        orders.customer_id,
        orders.order_date,
        orders.order_status,
        orders.order_priority,
        orders.total_price,
        count(distinct order_items.line_number) as line_item_count,
        sum(order_items.extended_price) as gross_item_sales_amount,
        sum(order_items.item_discounted_amount) as item_discounted_amount
    from orders
    left join order_items on orders.order_id = order_items.order_id
    group by 1, 2, 3, 4, 5, 6
)

select * from final
