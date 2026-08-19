-- 1. States with Sales > 100000
SELECT
    State,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY State
HAVING SUM(Sales) > 100000
ORDER BY Total_Sales DESC;

--2. States with High Profit
SELECT
    State,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_sales
GROUP BY State
HAVING SUM(Profit) > 20000
ORDER BY Total_Profit DESC;

--3. Customer Segments with High Revenue
SELECT
    Segment,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_sales
GROUP BY Segment
HAVING SUM(Sales) > 500000;

--4. Sales Category using CASE
SELECT
    `Order ID`,
    Sales,
    CASE
        WHEN Sales >= 1000 THEN 'High'
        WHEN Sales >= 500 THEN 'Medium'
        ELSE 'Low'
    END AS Sales_Category
FROM superstore_sales;

--5. Profit Status using CASE
SELECT
    `Order ID`,
    Profit,
    CASE
        WHEN Profit > 0 THEN 'Profit'
        WHEN Profit = 0 THEN 'Break Even'
        ELSE 'Loss'
    END AS Profit_Status
FROM superstore_sales;

--6. Products with Sales Above Average
SELECT
    `Product Name`,
    Sales
FROM superstore_sales
WHERE Sales >
(
    SELECT AVG(Sales)
    FROM superstore_sales
);


-- ===========================================
-- CTE Example
WITH RegionalSales AS
(
    SELECT
        Region,
        SUM(Sales) AS Total_Sales
    FROM superstore_sales
    GROUP BY Region
)

SELECT *
FROM RegionalSales
WHERE Total_Sales > 500000;

--Row_number() Example
SELECT
    `Customer Name`,
    Sales,
    ROW_NUMBER() OVER
    (
        ORDER BY Sales DESC
    ) AS Row_Num
FROM superstore_sales;

--Rank()
SELECT
    `Customer Name`,
    Sales,
    RANK() OVER
    (
        ORDER BY Sales DESC
    ) AS Sales_Rank
FROM superstore_sales;

--Dense_rank()
SELECT
    `Customer Name`,
    Sales,
    DENSE_RANK() OVER
    (
        ORDER BY Sales DESC
    ) AS Sales_Rank
FROM superstore_sales;

--Partition_by()
SELECT
    Region,
    `Customer Name`,
    Sales,
    RANK() OVER(
        PARTITION BY Region
        ORDER BY Sales DESC
    ) AS Sales_Rank
FROM superstore_sales;

--Lead()
SELECT
    `Order ID`,
    Sales,
    LEAD(Sales) OVER(
        ORDER BY Sales DESC
    ) AS Next_Sale
FROM superstore_sales;

--Lag()
SELECT
    `Order ID`,
    Sales,
    LAG(Sales) OVER(
        ORDER BY Sales DESC
    ) AS Previous_Sale
FROM superstore_sales;

--Running Total
SELECT
    `Order ID`,
    Sales,
    SUM(Sales) OVER(
        ORDER BY `Row ID`
    ) AS Running_Total
FROM superstore_sales;

--portfolio-quality query(eg)
WITH CustomerSales AS
(
    SELECT
        Region,
        `Customer Name`,
        ROUND(SUM(Sales),2) AS Total_Sales,
        RANK() OVER(
            PARTITION BY Region
            ORDER BY SUM(Sales) DESC
        ) AS Sales_Rank
    FROM superstore_sales
    GROUP BY Region, `Customer Name`
)

SELECT *
FROM CustomerSales
WHERE Sales_Rank <=3;