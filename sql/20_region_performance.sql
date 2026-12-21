--Show total sales, total profit, profit margin and average discount by region
--South and Central have the lowest total sales and total profit as well as lower profit margins. Central shows a higher average discount as compared to other regions (see next query)
SELECT region, SUM(sales) AS total_sales, 
SUM(profit) AS total_profit,
ROUND((SUM(profit) / SUM(sales)) * 100.0, 2) AS profit_margin,
ROUND(AVG(discount),2) AS avg_discount
FROM stg_superstore
GROUP BY region
ORDER BY total_profit DESC;

--In the central region Illinois and Texas have the largest loss. Texas's total loss was -25729.29 and Illinois' total loss was -12,607.89. Losses correlate strongly with discounts as both states have average discounts of 37% and 39% respectively. While other states fall in the 0% -1% range.
SELECT state, SUM(sales) AS total_sales, 
SUM(profit) AS total_profit,
ROUND((SUM(profit) / SUM(sales)) * 100.0, 2) AS profit_margin,
ROUND(AVG(discount),2) AS avg_discount
FROM stg_superstore
WHERE region = 'Central'
GROUP BY state
ORDER BY total_profit ASC

--Sub categories with a discount rate above 15% all have shown losses. Further investigation is needed to show if this is a national, regional or state problem. 
SELECT sub_category, state, SUM(sales) AS total_sales, 
SUM(profit) AS total_profit,
ROUND((SUM(profit) / SUM(sales)) * 100.0, 2) AS profit_margin,
ROUND(AVG(discount),2) AS avg_discount
FROM stg_superstore
WHERE state IN ('Texas', 'Illinois')
GROUP BY sub_category, state
ORDER BY avg_discount DESC, total_profit DESC;