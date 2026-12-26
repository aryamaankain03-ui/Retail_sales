CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

SELECT *
FROM retail_sales_cleaned
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM retail_sales_cleaned;

DESCRIBE retail_sales_cleaned;


-- Q1. Display all sales records
SELECT *
FROM retail_sales_cleaned;

-- Q2. Display product names and categories
SELECT product_name, category
FROM retail_sales_cleaned;

-- Q3. Display all unique product categories
SELECT DISTINCT category
FROM retail_sales_cleaned;

-- Q4. Display all unique regions
SELECT DISTINCT region
FROM retail_sales_cleaned;

-- Q5. Display all transactions from the South region
SELECT *
FROM retail_sales_cleaned
WHERE region = 'South';

-- Q6. Display transactions with sales above $1,000
SELECT *
FROM retail_sales_cleaned
WHERE sales > 1000;

-- Q7. Sort sales in descending order
SELECT *
FROM retail_sales_cleaned
ORDER BY sales DESC;

-- Q8. Sort sales in ascending order
SELECT *
FROM retail_sales_cleaned
ORDER BY sales ASC;

-- Q9. Calculate total transactions
SELECT COUNT(DISTINCT order_id) AS total_transactions
FROM retail_sales_cleaned;

-- Q10. Calculate total sales revenue
SELECT ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales_cleaned;

-- Q11. Calculate total profit
SELECT ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales_cleaned;

-- Q12. Calculate average transaction sales
SELECT ROUND(AVG(sales), 2) AS average_sales
FROM retail_sales_cleaned;

-- Q13. Find the maximum sales value
SELECT MAX(sales) AS maximum_sales
FROM retail_sales_cleaned;

-- Q14. Find the minimum sales value
SELECT MIN(sales) AS minimum_sales
FROM retail_sales_cleaned;

-- Q15. Calculate category-wise total sales
SELECT 
    category,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales_cleaned
GROUP BY category
ORDER BY total_sales DESC;

-- Q16. Calculate region-wise total sales
SELECT 
    region,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales_cleaned
GROUP BY region
ORDER BY total_sales DESC;

-- Q17. Calculate product-wise quantity sold
SELECT 
    product_name,
    SUM(quantity) AS total_quantity_sold
FROM retail_sales_cleaned
GROUP BY product_name
ORDER BY total_quantity_sold DESC;

-- Q18. Calculate category-wise total profit
SELECT 
    category,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales_cleaned
GROUP BY category
ORDER BY total_profit DESC;

-- Q19. Calculate region-wise transaction count
SELECT 
    region,
    COUNT(DISTINCT order_id) AS total_transactions
FROM retail_sales_cleaned
GROUP BY region
ORDER BY total_transactions DESC;

-- Q20. Identify the highest-selling product
SELECT 
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales_cleaned
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 1;


-- Business Metrics Summary
SELECT
    COUNT(DISTINCT order_id) AS total_transactions,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(cost), 2) AS total_cost,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(sales), 2) AS average_transaction_sales,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_percentage
FROM retail_sales_cleaned;


-- Category Performance Summary
SELECT
    category,
    COUNT(DISTINCT order_id) AS total_transactions,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin
FROM retail_sales_cleaned
GROUP BY category
ORDER BY total_sales DESC;





