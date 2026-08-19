-- ===========================================
-- BUSINESS QUERIES
-- Retail Sales Analytics
-- ===========================================

-- 1. Total Sales
SELECT
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales;

-- 2. Total Profit
SELECT
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales;

-- 3. Total Orders
SELECT
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore_sales;

-- 4. Total Customers
SELECT
    COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM superstore_sales;

-- 5. Average Sales
SELECT
    ROUND(AVG(Sales),2) AS Average_Sales
FROM superstore_sales;

-- 6. Total Sales by Region
SELECT
    Region,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 7. Region earns the highest profit
SELECT
    Region,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY Region
ORDER BY Total_Profit DESC;

--8. Product category generates the highest sales
SELECT
    Category,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY Category
ORDER BY Total_Sales DESC;

--9. Category is the most profitable
SELECT
    Category,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY Category
ORDER BY Total_Profit DESC;

--10. Customer segment contributes the most revenue
SELECT
    Segment,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 11. Top 10 Customers by Sales
SELECT
    `Customer Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- 12. Top 10 Customers by profit
SELECT
    `Customer Name`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY `Customer Name`
ORDER BY Total_Profit DESC
LIMIT 10;

-- 13. Top 10 product by sales
SELECT
    `Product Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- 14. Top 10 product by profit
SELECT
    `Product Name`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;

-- 15. Bottom 10 Products by Profit
SELECT
    `Product Name`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY `Product Name`
ORDER BY Total_Profit ASC
LIMIT 10;

--16. Top 10 States by Sales
SELECT
    State,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

--17. Top 10 States by profit
SELECT
    State,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY State
ORDER BY Total_Profit DESC
LIMIT 10;



