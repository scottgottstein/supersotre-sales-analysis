-- Check for blank values in columns
SELECT *
FROM raw_superstore
    WHERE TRIM(order_id) = ''
    OR TRIM(customer_id) = ''
    OR TRIM(customer_name) = ''
    OR TRIM(segment) = ''
    OR TRIM(country) = ''
    OR TRIM(city) = ''
    OR TRIM(state) = ''
    OR TRIM(region) = ''
    OR TRIM(product_id) = ''
    OR TRIM(category) = ''
    OR TRIM(sub_category) = ''
    OR TRIM(product_name) = '';

--Check for NULL values in columns
SELECT *
FROM raw_superstore t 
WHERE NOT (t IS NOT NULL);