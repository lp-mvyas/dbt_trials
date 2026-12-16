{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='STAGING',
        alias='STG_CUSTOMERS'
    )
}}

WITH source_data AS (

    SELECT
        TRY_TO_NUMBER(customer_id) AS customer_id,
        INITCAP(TRIM(first_name)) AS first_name,
        INITCAP(TRIM(last_name)) AS last_name,
        LOWER(TRIM(email)) AS email,
        INITCAP(TRIM(city)) AS city,
        INITCAP(TRIM(country)) AS country
    FROM {{ source('ecommerce_raw', 'customers_s3') }}

)

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    city,
    country
FROM source_data
