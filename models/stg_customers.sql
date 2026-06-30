select
    customer_id,
    customer_name,
    city,
    state,
    country,
    segment,
    signup_date
from {{ source('raw','customers') }}