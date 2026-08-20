with customers as (
    select * from {{ ref('stg_tpch_customers') }}
),

nations as (
    select * from {{ ref('stg_tpch_nations') }}
),

regions as (
    select * from {{ ref('stg_tpch_regions') }}
),

final as (
    select
        customers.customer_id,
        customers.customer_name,
        customers.market_segment,
        customers.account_balance,
        nations.nation_name,
        regions.region_name
    from customers
    inner join nations on customers.nation_id = nations.nation_id
    inner join regions on nations.region_id = regions.region_id
)

select * from final
