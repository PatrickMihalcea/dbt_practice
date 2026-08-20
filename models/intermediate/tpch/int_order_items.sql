with orders as (
    select * from {{ ref('stg_tpch_orders') }}
),

lineitems as (
    select * from {{ ref('stg_tpch_lineitem') }}
),

order_items as (
    select
        lineitems.order_id,
        lineitems.line_number,
        lineitems.part_id,
        lineitems.supplier_id,
        lineitems.quantity,
        lineitems.extended_price,
        lineitems.discount,
        lineitems.tax,
        lineitems.return_flag,
        lineitems.line_status,
        lineitems.ship_date,
        orders.customer_id,
        orders.order_date,
        orders.order_status,
        orders.order_priority,
        {{ discounted_amount('lineitems.extended_price', 'lineitems.discount') }} as item_discounted_amount
    from lineitems
    left join orders on lineitems.order_id = orders.order_id
)

select * from order_items
