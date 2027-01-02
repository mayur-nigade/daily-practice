{{config(materialized='view')}}


select order_id, customer_id, order_date, quantity, amount, updated_at,loaded_at,UPPER(product_code) as product_code,
case when op='D' then True else False end is_deleted
from {{source('raw','sales_order')}}