--Check for consistency in region, ship_mode, segment, country, category, sub_category and state columns. Checks for duplicate dimension names and inconsistencies in spelling or format. 

SELECT region, COUNT(*) as ROW_COUNT
FROM raw_superstore
GROUP BY region;

SELECT ship_mode, COUNT(*) AS ROW_COUNT
FROM raw_superstore
GROUP BY ship_mode;

SELECT segment, COUNT(*) AS ROW_COUNT
FROM raw_superstore
GROUP BY segment;

SELECT country, COUNT(*) AS ROW_COUNT
FROM raw_superstore
GROUP BY country;

SELECT category, COUNT(*) AS ROW_COUNT
FROM raw_superstore
GROUP BY category;

SELECT sub_category, COUNT(*) AS ROW_COUNT
FROM raw_superstore
GROUP BY sub_category
ORDER BY sub_category DESC;

SELECT state, COUNT(*) AS ROW_COUNT
FROM raw_superstore
GROUP BY state 
ORDER BY state ASC;

--All dimensions consistent in columns: region 4 values,  ship_mode: 4 values, segment: 3 values, country: 1 value (United States), category: 3 values, sub_category: 17 values, state: 49 values (includes District of Columbia, excludes Hawaii and Alaska). 