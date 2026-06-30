select

o.order_id,
o.order_date,

c.customer_name,
c.segment,

p.product_name,
p.category,

s.store_name,
s.region,

o.quantity,
o.sales_amount,
o.discount_amount,

(o.sales_amount - o.discount_amount) as net_sales

from {{ ref('stg_orders') }} o

join {{ ref('dim_customers') }} c
on o.customer_id = c.customer_id

join {{ ref('dim_products') }} p
on o.product_id = p.product_id

join {{ ref('dim_stores') }} s
on o.store_id = s.store_id