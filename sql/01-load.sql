-- Active: 1797621919798@@localhost@5432@postgres
 CREATE DATABASE PORTFOLIO;
 
 DROP TABLE IF EXISTS raw_superstore;
 CREATE TABLE raw_superstore(
    Row_ID INTEGER,
    Order_ID VARCHAR,
    Order_Date DATE ,
    Ship_Date DATE,
    Ship_Mode VARCHAR(20),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR,
    Segment VARCHAR(20),
    Country VARCHAR(20),
    City VARCHAR,
    State VARCHAR(50),
    Postal_Code INTEGER ,
    Region VARCHAR(20),
    Product_ID VARCHAR,
    Category VARCHAR(20),
    Sub_Category VARCHAR(20),
    Product_Name VARCHAR,
    Sales NUMERIC(10,2),
    Quantity INTEGER,
    Discount NUMERIC(10,2),
    Profit NUMERIC(10,2)
    );


COPY raw_superstore
FROM 'C:/Users/Public/Sample - Superstore.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'WIN1252');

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
    
select * from raw_superstore;

select COUNT(*) from raw_superstore;