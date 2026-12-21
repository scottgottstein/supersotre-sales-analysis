CREATE TABLE stg_superstore AS
 SELECT * from raw_superstore;

 SELECT COUNT(*) FROM stg_superstore

 UNION ALL

 SELECT COUNT(*) FROM raw_superstore;


DROP TABLE IF EXISTS stg_superstore;

CREATE TABLE stg_superstore AS
SELECT row_id, 
order_id, 
order_date, 
ship_date, 
ship_mode,
customer_id, 
customer_name, 
segment, 
country, 
CASE WHEN postal_code = '92024' THEN 'Encinitas' ELSE city END AS city,
state, 
LPAD(CAST(postal_code AS VARCHAR), 5, '0') AS postal_code, 
region, 
product_id, 
category,
sub_category, 
product_name, 
sales, 
quantity, 
discount, 
profit
FROM raw_superstore;


SELECT city, postal_code
FROM stg_superstore
WHERE postal_code = '92024';


SELECT COUNT(*)
FROM stg_superstore;


