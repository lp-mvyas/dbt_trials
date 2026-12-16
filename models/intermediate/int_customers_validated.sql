{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='INTERMEDIATE',
        alias='INT_CUSTOMERS_VALIDATED'
    )
}}

WITH validated AS (

    SELECT
        customer_id,
        first_name,
        last_name,
        email,
        city,
        country
    FROM {{ ref('stg_customers') }}
    WHERE customer_id IS NOT NULL
      AND email IS NOT NULL
      AND REGEXP_LIKE(
          email,
          '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+[.][A-Za-z]{2,}$'
      )

)

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    city,
    country
FROM validated
