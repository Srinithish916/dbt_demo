select

region,

category,

sum(quantity) as total_quantity,

sum(sales_amount) as total_sales,

sum(discount_amount) as total_discount,

sum(net_sales) as total_net_sales

from {{ ref('fact_sales') }}

group by

region,
category