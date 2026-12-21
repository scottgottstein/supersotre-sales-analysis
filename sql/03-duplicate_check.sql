SELECT row_id, COUNT(*) AS dup_count
FROM raw_superstore
GROUP BY row_id;

SELECT Order_ID,
     Order_Date, 
     Ship_Date, 
     Ship_Mode, 
     Customer_ID, 
     Customer_Name, 
     Segment, 
     Country, 
     City, 
     State, 
     Postal_Code, 
     Region, 
     Product_ID, 
     Category,
     Sub_Category, 
     Product_Name, 
     Sales, 
     Quantity, 
     Discount, 
     Profit, 
     COUNT(*) AS dup_count
FROM raw_superstore
GROUP BY Order_ID,
    Order_Date,
    Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    Sales,
    Quantity,
    Discount,
    Profit
    HAVING COUNT(*) > 1;
   
--Verify order id uniqueness
SELECT order_id, COUNT(*) as dup_count
FROM raw_superstore
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT CONCAT(order_id, '-' , product_id) AS unique_order_num, COUNT(*) as dup_count
FROM raw_superstore
GROUP BY product_id, order_id
HAVING COUNT(*) > 1 

SELECT *
FROM raw_superstore
WHERE order_id = 'CA-2015-103135' OR order_id = 'US-2014-150119' 

