
--Separates discount rates into buckets. Shows total items count, total_sales, total_profit and profit margin by discount buckets.
SELECT
    CASE 
        WHEN discount = 0 THEN 'no discount (0)'
        WHEN discount > 0 AND discount <= 0.20 THEN 'up to 20%'     
        WHEN discount <= 0.40 THEN '21%-40%'
        ELSE 'over 40%'
            END AS discount_band, 
    COUNT(*) AS row_count, 
    SUM(sales) AS total_sales, 
    SUM(profit) AS total_profit, 
    ROUND(100 * SUM(profit) / SUM(sales),2) AS profit_margin
FROM stg_superstore
GROUP BY discount_band
ORDER BY MIN(discount);
--Discounts above 20% show a profit loss. Further investigation into region and categories is necessary to determine granular causes. 

--Shows average discount by region and the correlated total_sales, total_profit and profit margin percentage. 
SELECT region, 
SUM(sales) AS total_sales, 
SUM(profit) AS total_profit, 
ROUND (100 * SUM(profit) / SUM(sales), 2) AS profit_margin,
ROUND(AVG(discount),2) AS avg_discount
FROM stg_superstore
GROUP BY region 
ORDER BY avg_discount DESC;
--Central shows the highest average discount with the lowest profit margin. West shows the lowest avg discount with the highest profit margin. South and East regions show the same average discount with slight variations in profit margin. This pattern suggests a negative relationship between discount and profit margin. 

--Shows company-wide subcategory average discount along with correlated total sales, total profit and profit margin percentage. 
SELECT sub_category, 
SUM(sales) AS total_sales, 
SUM(profit) AS total_profit, 
ROUND (100 * SUM(profit) / SUM(sales), 2) AS profit_margin,
ROUND(AVG(discount),2) AS avg_discount
FROM stg_superstore
GROUP BY sub_category
ORDER BY avg_discount DESC;
--Binders, Machines, Tables and Bookcases all show an average discount above 20%. Of these 4 tables and bookcases are the only sub_categories showing negative profit margins and profit loss. Binders and machines alone are not bad products, the problem appears to be large state discounts. 
--Appliances, Binders, Furnishings, Bookcases, Chairs and Tables in both Illinois and Texas show a profit loss with discounts of 30% or greater. Machines sold in Texas show a profit loss at 40% while Machines in Illinois show a profit gain at 30%. Discount caps below 30% could prevent substantial loss in both Texas and Illinois *Please reference 20_region_performance

--Shows discount bucket by region and the correlated item counts, total sales, total profit and profit margin percentage. 
SELECT
    region,
    CASE 
        WHEN discount = 0 THEN 'no discount (0)'
        WHEN discount > 0 AND discount <= 0.20 THEN 'up to 20%'     
        WHEN discount <= 0.40 THEN '21%-40%'
        ELSE 'over 40%'
            END AS discount_band, 
    COUNT(*) AS row_count, 
    SUM(sales) AS total_sales, 
    SUM(profit) AS total_profit, 
    ROUND(100 * SUM(profit) / SUM(sales),2) AS profit_margin
FROM stg_superstore
GROUP BY discount_band, region
ORDER BY region, MIN(discount);
--Regional discounts of 21% or greater all show total_profit losses. The western region also shows a loss at 40% + discount rate, but a low amount of discounted items and no items discounted in the 21% to 40% range, which shows that the Western region is not discounting at higher rates. 

--Following the western regions data, keeping discounts below 20% would prove profitable. 