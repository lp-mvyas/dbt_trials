{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='CLEAN',
        alias='CUSTOMERS'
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

),

validated AS (

    SELECT *
    FROM source_data

    WHERE customer_id IS NOT NULL

      AND email IS NOT NULL

      AND REGEXP_LIKE(
          email,
          '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+[.][A-Za-z]{2,}$'
      )

),

deduplicated AS (

    SELECT *

    FROM validated

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY email, first_name, last_name, city, country
    ) = 1

)

SELECT *
FROM deduplicated