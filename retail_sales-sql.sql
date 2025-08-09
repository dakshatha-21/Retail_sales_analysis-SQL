SELECT * FROM retail_sales_table
 WHERE transactions_id IS NULL
 OR 
 sale_date IS NULL
 OR
 sale_time IS NULL
 OR
 customer_id IS NULL
 OR
 gender IS NULL
 OR
 age IS NULL
 OR 
 category IS NULL
 OR
 quantiy IS NULL
 OR
 price_per_unit IS NULL
 OR
 cogs IS NULL 
 or
 total_sale IS NULL;

/*DATA EXPLORATION*/
/* TOTAL SALES*/
SELECT COUNT(*) as total_sales FROM retail_sales_table;
/*TOTAL CUSTOMERS*/

SELECT COUNT(DISTINCT customer_id) AS total_customers FROM retail_sales_table; 
SELECT DISTINCT customer_id FROM retail_sales_table; 

/*Category types*/

SELECT COUNT(DISTINCT category) AS types_of_categories FROM retail_sales_table;
SELECT DISTINCT category  FROM retail_sales_table;

/*data analysis and business key problems and answers*/

/*Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'*/

SELECT * 
FROM retail_sales_table
WHERE sale_date ='2022-11-05';

/*Q.2 Write a SQL query to retrieve all transactions 
where the category is 'Clothing' and the quantity sold is more than or equalto  3 in the month of Nov-2022*/

SELECT *
FROM retail_sales_table
WHERE 
  category = 'Clothing'
  AND sale_date >= '2022-11-01'
  AND sale_date < '2022-12-01'
  AND quantiy >=3;
  
/*Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.*/

SELECT 
category,
SUM(total_sale) as net_sales,
COUNT(*) as total_orders
FROM retail_sales_table
GROUP BY 1;

/*Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.*/

SELECT 
ROUND(AVG(age),2) as avg_age
FROM retail_sales_table
WHERE
category='beauty';

/*Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.*/

SELECT *
FROM retail_sales_table
WHERE total_sale>1000;

/*Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.*/

SELECT
category,
gender,
COUNT(*) as total_transactions
FROM retail_sales_table
group by
    category,
    gender
Order by 1;

/*Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year*/

SELECT * FROM 
(
SELECT
YEAR(sale_date) as year,
MONTH(sale_date) as month,
ROUND(AVG(total_sale),2) as average_sales,
RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC) as ranking
FROM retail_sales_table
GROUP BY 1,2
/*ORDER BY 1,3 desc*/
) as t1
WHERE ranking=1;

SELECT 
year,
month,
average_sales
FROM 
(
SELECT
     YEAR(sale_date) as year,
     MONTH(sale_date) as month,
     AVG(total_sale) as average_sales,
     RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC) as ranking
     FROM retail_sales_table
     GROUP BY 1,2
     /*ORDER BY 1,3 desc*/
) as t1
WHERE ranking=1;

/*Q.8 Write a SQL query to find the top 5 customers based on the highest total sales*/

SELECT 
customer_id,
SUM(total_sale) as total_sales
FROM retail_sales_table
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

/*Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.*/

SELECT 
category,
count(DISTINCT customer_id)
FROM retail_sales_table
GROUP BY category;
 
/*Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17,
 Evening >17)*/
 
 WITH hourly_based_sales
 AS
 (
SELECT *,
CASE 
    WHEN HOUR(sale_time) <12 THEN 'Morning'
    WHEN HOUR(sale_time) between 12 and 17 THEN 'Afternoon'
    ELSE 'Evening'
END as shift
FROM retail_sales_table
)
SELECT 
shift,
COUNT(*) as total_orders 
FROM hourly_based_sales 
GROUP BY 1

/*CREATE VIEWS FOR ANALYSIS */


CREATE VIEW monthly_revenue_by_category AS
SELECT
    DATE_FORMAT(sale_date, '%Y-%m') AS sale_month,
    category,
    SUM(quantiy) AS total_units_sold,
    SUM(price_per_unit * quantiy) AS total_revenue
FROM retail_sales_table
GROUP BY sale_month, category;

SELECT * FROM monthly_revenue_by_category

/*End of Project*/
 
 
 