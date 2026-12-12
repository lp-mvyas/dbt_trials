{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='CURATED',
        alias='CUSTOMER_COUNTRY_SUMMARY'
    )
}}

SELECT
    country,

    COUNT(*) AS total_customers,

    COUNT(DISTINCT city) AS total_cities

FROM {{ ref('customers') }}

GROUP BY country