

-- ====================================
-- SUPERSTORE SALES ANALYSIS
-- ====================================

-- 1. Monthly Sales Trend
SELECT YEAR(order_date) AS Year, MONTH(order_date) AS Month, SUM(sales) AS Total_Sales
FROM superstore
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Total_Sales DESC
LIMIT 10;

-- 2. Regional Sales
SELECT region, SUM(sales) AS Total_Sales
FROM superstore
GROUP BY region
ORDER BY Total_Sales DESC;

-- 3. Sales by Category
SELECT Category, sum(Sales) AS Total_Sales
FROM superstore
GROUP BY category
ORDER BY Total_Sales DESC;

-- 4. Top 10 High Sales by Sub_Category
SELECT Sub_Category, Sum(Sales) AS Total_Sales
FROM superstore
GROUP BY Sub_category
ORDER BY Total_Sales DESC
LIMIT 10;

-- 5. Top 10 Lowest Sales by Sub_Category
SELECT Sub_Category, Sum(Sales) AS Total_Sales
FROM superstore
GROUP BY Sub_category
ORDER BY Total_Sales;

-- 6. Sales by Segment
SELECT segment, SUM(sales) AS total_sales
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC
LIMIT 10;

-- 7. Top 10 Customers by Sales
SELECT customer_name, SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 8. Sales by Year
SELECT YEAR(order_date) AS year, SUM(sales) AS total_sales
FROM superstore
GROUP BY year
ORDER BY year;