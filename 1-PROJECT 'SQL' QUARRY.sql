-- CREATE database SQL_PROJECT;
-- CREATE TABLE RETAIL_STORES
    --  (
--       transactions_id INT PRIMARY KEY,
--       sale_date	DATE,
--       sale_time	TIME,
--       customer_id INT,	
--       gender VARCHAR(15),
--       age int,	
--       category VARCHAR(15),
--       quantiy INT,
--       price_per_unit FLOAT,	
--       cogs	FLOAT,
--       total_sale FLOAT );
-- DATA CLEANING
-- SELECT *FROM RETAIL_STORES 
-- where
-- transactions_id is null
-- or
-- sale_date is null
-- or
-- SALE_TIME IS NULL
-- or
-- CUSTOMER_ID IS NULL
-- or
-- GENDER IS NULL
-- OR
-- AGE IS NULL
-- OR
-- CATEGORY IS NULL
-- OR 
-- QUANTIY IS NULL
-- OR 
-- PRICE_per_unit is null
-- or 
-- cogs is null
-- or 
-- TOTAL_SALE IS NULL;
-- DATA EXPLORATION
--  HOW MANY SALE WE HAVE?-> 1987/
-- SELECT  COUNT(*) AS TOTAL_SALES FROM RETAIL_STORES
-- HOW MANY CUSTOMER WE HAVE? -155
-- SELECT COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_SALES FROM RETAIL_STORES 
-- HOW MANY CATEGORY WE HAVE?-3
-- SELECT COUNT(DISTINCT CATEGORY ) AS TOTAL_SALES FROM RETAIL_STORES
 -- select avg (price_per_unit) from retail_stores;
 -- select * from retail_stores where price_per_unit > (select avg (price_per_unit) from retail_stores);
--  select * from retail_stores where gender = 'male' and price_per_unit > 
--  (select avg (price_per_unit) from retail_stores);
-- select distinct category from retail_stores;
-- select  category = 'beauty' from retail_stores where price_per_unit > 30 ;
-- select * from retail_stores where category = 'beauty' and price_per_unit < 30;

-- 1) write a sql quarry to retrive all colums for sales made on 2022-11-05
-- select * from retail_stores where sale_date= '2022-11-05';

-- 2) Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2023
-- select * from retail_stores where category= 'clothing' and quantiy > 2 
-- and
-- month(sale_date)=11;

-- 3) Write a SQL query to calculate the total sales (total_sale) for each category.
-- SELECT CATEGORY,
--         sum(TOTAL_SALE)AS NET_SAES ,
--         COUNT(*) AS TOTAL_ORDERS
--                        FROM retail_stores
--                        GROUP BY 1;
--                        
-- 4) Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- SELECT AGE FROM RETAIL_STORES
-- WHERE CATEGORY='BEAUTY'; 

-- SELECT AVG(AGE) AS AVG_AGE FROM RETAIL_STORES
-- WHERE CATEGORY='BEAUTY'; 

-- 5)Write a SQL query to find all transactions where the total_sale is greater than 1000.

-- SELECT * FROM retail_stores
--   WHERE total_sale > 1000 AND price_per_unit < 400

-- 6) Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

 --  select
--      gender, category,
--      count(*) as total_transaction
--      from retail_stores
--      group by gender,category
--      order by 1
-- SELECT * FROM RETAIL_STORES     
-- 
-- calculate the average monthly sales and find the best-selling month in each year.
-- SELECT 
--     EXTRACT(YEAR FROM SALE_DATE) AS YEAR ,
--     EXTRACT(MONTH FROM SALE_DATE) AS MONTH ,
--     AVG(TOTAL_SALE)
--     FROM RETAIL_STORES
--     GROUP BY 1,2
--     ORDER BY 1,2

-- 7)Write a SQL query to find the top 5 customers based on the highest total sales

-- SELECT 
-- CUSTOMER_ID,
-- SUM(TOTAL_SALE) AS  TOTAL_SALES
-- FROM retail_stores
-- GROUP BY 1
-- ORDER BY 2 desc 
-- LIMIT 5


-- 8)Write a SQL query to find the number of unique customers who purchased items from each category.
 -- SELECT 
--  COUNT(DISTINCT CUSTOMER_ID) AS DIFFER_ID,
--        CATEGORY 
--        FROM retail_stores
--        GROUP BY  CATEGORY

-- 9)Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

WITH HOURLY_SALES
AS 
(SELECT *, CASE
WHEN EXTRACT( HOUR FROM SALE_TIME) < 12  THEN 'MORNING'
WHEN EXTRACT( HOUR FROM SALE_TIME) BETWEEN 12 AND 17  THEN 'AFTERNOON'  
ELSE 'EVENING'
END AS WAQT
FROM RETAIL_STORES
)
SELECT 
WAQT,
COUNT(*) AS TOTAL_ORDERS
FROM HOURLY_SALES
GROUP BY WAQT

-- END PROJECT