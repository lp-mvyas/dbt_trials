{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='CLEAN',
        alias='CUSTOMERS'
    )
}}

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    city,
    country
FROM {{ ref('int_customers_deduplicated') }}
