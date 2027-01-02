{{config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='order_id' 
)}}


select * from {{ref('stg_sales')}}
{% if is_incremental()%}
where loaded_at >(select max(loaded_at) from {{this}})
{% endif %}
qualify row_number()
over(partition by order_id 
order by updated_at desc ,loaded_at desc )=1