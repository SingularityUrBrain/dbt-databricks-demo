with

orders as (
    select * from {{ ref('int_orders') }}
),

customers as (
    select * from {{ ref('int_customers') }}
),

final as (
    select
        orders.order_id,
        orders.customer_id,
        orders.order_placed_at,
        orders.order_status,
        orders.total_amount_paid,
        orders.payment_finalized_date,
        customers.first_name as customer_first_name,
        customers.last_name as customer_last_name,
        row_number() over (order by orders.order_id) as transaction_seq,
        row_number() over (
            partition by orders.customer_id
            order by orders.order_id
        ) as customer_sales_seq,
        case
            when customers.first_order_date = orders.order_placed_at
                then 'new'
            else 'return'
        end as nvsr,
        sum(orders.total_amount_paid) over (
            partition by orders.customer_id
            order by orders.order_id
            rows between unbounded preceding and current row
        ) as customer_lifetime_value,
        customers.first_order_date as fdos
    from orders
    left join customers
        on orders.customer_id = customers.customer_id
)

select * from final
