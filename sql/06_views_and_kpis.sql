--Query 1 - Create Regional Sales View
CREATE VIEW vw_region_sales AS
SELECT
    Region,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY Region;

Run:

SELECT * FROM vw_region_sales;


--Query 2 - Category Performance View
CREATE VIEW vw_category_performance AS
SELECT
    Category,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore_sales
GROUP BY Category;

Run:

SELECT * FROM vw_category_performance;


Query 3 - Customer Performance View
CREATE VIEW vw_customer_performance AS
SELECT
    `Customer Name`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY `Customer Name`;

Run:

SELECT *
FROM vw_customer_performance
ORDER BY Total_Sales DESC
LIMIT 10;

--------------------------------------

--KPI 1 - Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales;

--KPI 2 - Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales;

--KPI 3 - Total Customers
SELECT COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM superstore_sales;

--KPI 4 - Total Orders
SELECT COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore_sales;

--KPI 5 - Average Discount
SELECT ROUND(AVG(Discount),2) AS Average_Discount
FROM superstore_sales;