select
    id as payment_id,
    orderid as order_id,
    paymentmethod as payment_method,
    status as payment_status,
    -- amount is stored in cents; keep dollars as decimal (not float)
    cast(amount / 100.0 as decimal(16, 2)) as payment_amount,
    created as created_at
from {{ source('stripe', 'payments') }}