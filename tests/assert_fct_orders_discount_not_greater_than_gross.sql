-- Singular test: a discounted amount should never exceed the gross amount
-- it was discounted from. If this returns any rows, the discount math (or
-- the join in int_order_items) has produced a nonsensical result.

select
    order_id,
    gross_item_sales_amount,
    item_discounted_amount
from {{ ref('fct_orders') }}
where item_discounted_amount > gross_item_sales_amount
