{{
    config(
        materialized='table',
        database='ECOMMERCE_DB',
        schema='CURATED',
        alias='CUSTOMER_EMAIL_DOMAINS'
    )
}}

SELECT
    SPLIT_PART(email, '@', 2) AS email_domain,

    COUNT(*) AS total_customers

FROM {{ ref('customers') }}

GROUP BY email_domain