-- PREMIOR SOLUTIONS INTERN


-- TASK 1 IMPORT DATA

CREATE DATABASE Primeor_Internship;

USE Primeor_Internship;


CREATE TABLE ecommerce_sales
(
    order_id        VARCHAR(50),
    order_date      text,
    ship_date       text,
    ship_mode       VARCHAR(50),
    customer_name   VARCHAR(150),
    segment         VARCHAR(50),
    state           VARCHAR(100),
    country         VARCHAR(100),
    market          VARCHAR(50),
    region          VARCHAR(50),
    product_id      VARCHAR(50),
    category        VARCHAR(100),
    sub_category    VARCHAR(100),
    product_name    VARCHAR(500),
    sales           DECIMAL(18,2),
    quantity        INT,
    discount        DECIMAL(10,4),
    profit          DECIMAL(18,2),
    shipping_cost   DECIMAL(18,2),
    order_priority  VARCHAR(50),
    `year`            INT
);


DESCRIBE ecommerce_sales;

-- ENABLE LOCAL INFILE

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;


-- IMPORT CSV DATA

LOAD DATA LOCAL INFILE 'C:/Users/K TEJA VARDHAN REDDY/Desktop/DATA ANALYST/INTERNSHIP/PROJECT 1 PRIMEOR SOLUTIONS/Cleaned_Dataset.csv'
INTO TABLE ecommerce_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


SELECT * FROM ecommerce_sales;


set sql_safe_updates = 0;

UPDATE ecommerce_sales
SET
    order_date = STR_TO_DATE(order_date, '%d-%m-%Y'),
    ship_date  = STR_TO_DATE(ship_date, '%d-%m-%Y');
    
    
desc ecommerce_sales;

ALTER TABLE ecommerce_sales
MODIFY COLUMN order_date DATE,
MODIFY COLUMN ship_date DATE;


-- TASK 2 SQL QUERIES

-- SQL ANALYSIS

SELECT * FROM ecommerce_sales;

-- 1. Top 10 profitable products

SELECT 
	Product_name,
    CONCAT("$",ROUND(sum(Profit)/1000,2),"K") as Total_Profit
FROM ecommerce_sales
GROUP BY Product_name
ORDER BY sum(profit) DESC 
LIMIT 10;

--  2.  Top 10 customers by sales
SELECT
	customer_name,
    CONCAT("$",ROUND(sum(sales)/1000,2),"K") as Total_Sales
FROM ecommerce_sales
Group by Customer_name
ORDER BY sum(sales) DESC
LIMIT 10;

-- 3. Region-wise total sales
SELECT 
	region,
    CONCAT("$",ROUND(sum(sales)/1000,2),"K") as Total_sales
FROM ecommerce_sales
GROUP BY region
ORDER BY sum(sales) DESC;

-- 4.  Category-wise average profit
SELECT 
	category,
    CONCAT("$",ROUND(avg(profit),2))as Avg_Profit
FROM ecommerce_sales
GROUP BY category
ORDER BY Avg(profit) desc;

-- 5.  Highest discount category
SELECT 
	category,
    CONCAT(ROUND(max(discount)*100,2),"%")as Highest_Discount
FROM ecommerce_sales
GROUP BY category
HAVING MAX(discount) = 
	(SELECT MAX(discount) 
    FROM ecommerce_sales
);

-- 6. Orders with negative profit

SELECT
    order_id,
    customer_name,
    product_name,
    CONCAT("$",FORMAT(sales,2)) AS Sales,
    CONCAT("$",profit) AS Profit1
FROM ecommerce_sales
WHERE profit < 0
ORDER BY profit asc;

-- 7. Monthly sales trend 

SELECT 
	MONTH(Order_date) AS Month1,
    CONCAT("$",ROUND(sum(sales)/1000,2),"K") as Total_sales
FROM ecommerce_sales
GROUP BY month1
ORDER BY Month1;

 -- 8.  Market-wise revenue analysis 
 DESC ecommerce_sales;
SELECT 
	market,
    CONCAT("$",ROUND(sum(sales)/1000,2),"K") as Total_sales
FROM ecommerce_sales
GROUP BY market
ORDER BY SUM(sales) DESC;

-- 9.  Top-performing sub-categories
SELECT 
	sub_category,
    CONCAT("$",ROUND(sum(sales)/1000,2),"K") as Total_sales,
    CONCAT("$",ROUND(sum(profit)/1000,2),"K") as Total_profit
FROM ecommerce_sales
GROUP BY Sub_category
ORDER BY sum(profit) desc
LIMIT 10;

-- 10. Ship mode usage analysis
SELECT 
	ship_mode,
    COUNT(order_id) AS Total_orders
FROM ecommerce_sales
GROUP BY ship_mode
ORDER BY Total_orders DESC;

