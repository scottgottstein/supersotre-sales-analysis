--Checking uniqeness of product_id's to product_name
SELECT product_id, COUNT(DISTINCT product_name) AS prod_name_count
FROM raw_superstore
GROUP BY product_id
HAVING COUNT(DISTINCT product_name) > 1;

--Check to see if duplicate product_ids have similar or different unit_price
SELECT DISTINCT product_id, product_name, ROUND((sales / quantity) / (1 - discount), 2) AS unit_price
FROM raw_superstore
WHERE product_id IN (
  'FUR-BO-10002213','FUR-CH-10001146','FUR-FU-10001473','FUR-FU-10004017',
  'FUR-FU-10004091','FUR-FU-10004270','FUR-FU-10004848','FUR-FU-10004864',
  'OFF-AP-10000576','OFF-AR-10001149','OFF-BI-10002026','OFF-BI-10004632',
  'OFF-BI-10004654','OFF-PA-10000357','OFF-PA-10000477','OFF-PA-10000659',
  'OFF-PA-10001166','OFF-PA-10001970','OFF-PA-10002195','OFF-PA-10002377',
  'OFF-PA-10003022','OFF-ST-10001228','OFF-ST-10004950','TEC-AC-10002049',
  'TEC-AC-10002550','TEC-AC-10003832','TEC-MA-10001148','TEC-PH-10001530',
  'TEC-PH-10001795','TEC-PH-10002200','TEC-PH-10002310','TEC-PH-10004531'
)
ORDER BY product_id ASC, unit_price ASC;
--Some product_id and product_name combinations have large variations between price and unsimilar product names, while others have close product_name correlation and marginal pricing difference. Creating a table with product_id and product_name can be one resolution to prevent collision in future queries. 


--Check for uniqness in customer_name and customer_ids
SELECT customer_id, COUNT(DISTINCT customer_name) AS cus_name_count
FROM raw_superstore
GROUP BY customer_id
HAVING COUNT(DISTINCT customer_name) > 1
ORDER BY customer_id ASC;
--Customer uniqness check returned zero conflicts

--Check  uniqness of post_code by city
SELECT postal_code, COUNT(DISTINCT city) AS city_post_code_count
FROM raw_superstore
GROUP BY postal_code
HAVING COUNT(DISTINCT city) > 1 
ORDER BY postal_code ASC;
--Postal code 92024 has a uniqness conflict. 92024 is listed as San Diego, CA and Encitas, CA. 92024 is unique to Encitas, CA. 

--Check for dropped zero's in postal_code
SELECT DISTINCT postal_code as postal_code, city 
FROM raw_superstore
WHERE LENGTH(postal_code::varchar) < 5;
--Check returned 52 postal codes containing less than 5 digits. This was due to data type error in intial table creation. 



