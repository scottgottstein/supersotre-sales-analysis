--Check for orders that were shipped before they were ordered
SELECT order_id, order_date, ship_date
FROM raw_superstore
WHERE ship_date < order_date;
--0 rows returned. Shows all orders places before shipped

--Check first order date and ship date and last order date and ship date.
SELECT MIN(order_date) AS min_order_date, MAX(order_date) AS max_order_date, MIN(ship_date) AS min_ship_date, MAX(ship_date) AS max_ship_date
FROM raw_superstore;
--Check shows first order was place on 2014-01-03 and last order was placed on 2017-12-30. The check also shows the first ship date as 2014-01-07 and the last ship date as 2018-01-05. 

--Check for typical time from order being placed to order being shipped. 
SELECT MIN(ship_date - order_date) AS min_order_ship_diff, MAX(ship_date - order_date) AS max_order_ship_diff, ROUND(AVG(ship_date - order_date),2) AS avg_order_to_ship_time
FROM raw_superstore;
--Check concludes that orders typically ship within 0 to 7 days. With an average order to shipping timeframe of 3.96 days. 