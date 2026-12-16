{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='INTERMEDIATE',
        alias='INT_CUSTOMERS_DEDUPLICATED'
    )
}}

WITH ranked_customers AS (

    SELECT
        customer_id,
        first_name,
        last_name,
        email,
        city,
        country,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY email, first_name, last_name, city, country
        ) AS row_num
    FROM {{ ref('int_customers_validated') }}

)

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    city,
    country
FROM ranked_customers
WHERE row_num = 1
