-- SELECT
--     CUSTOMER_ID,
--     UPPER(CUSTOMER_NAME) AS CUSTOMER_NAME,
--     CITY
-- FROM ECOMMERCE_DB.RAW.CUSTOMERS


-- SELECT
--     customer_id,
--     TRIM(customer_name) AS customer_name,
--     LOWER(email) AS email
-- FROM {{ source('raw', 'customers') }}

SELECT
    customer_id,
    UPPER(TRIM(customer_name)) AS customer_name,
    LOWER(TRIM(email)) AS email
FROM {{ ref('raw_customers') }}