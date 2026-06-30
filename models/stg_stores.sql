select
    store_id,
    store_name,
    city,
    state,
    region
from {{ source('raw','stores') }}