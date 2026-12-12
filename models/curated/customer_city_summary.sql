{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='CURATED',
        alias='CUSTOMER_CITY_SUMMARY'
    )
}}

WITH city_counts AS (

    SELECT
        city,
        country,
        COUNT(*) AS total_customers

    FROM {{ ref('customers') }}

    GROUP BY city, country

)

SELECT
    city,
    country,
    total_customers,

    ROUND(
        100.0 * total_customers /
        NULLIF(SUM(total_customers) OVER (), 0),
        2
    ) AS customer_percentage

FROM city_counts