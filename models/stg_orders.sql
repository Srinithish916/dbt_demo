select
    order_id,
    customer_id,
    product_id,
    store_id,
    order_date,
    quantity,
    sales_amount,
    discount_amount
from {{ source('raw','orders') }}