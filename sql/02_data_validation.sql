-- ===========================================
-- DATA VALIDATION
-- ===========================================

-- Total Records
SELECT COUNT(*) AS total_records
FROM superstore_sales;

-- View Table Structure
DESCRIBE superstore_sales;

-- Sales Summary
SELECT
MIN(Sales),
MAX(Sales),
AVG(Sales)
FROM superstore_sales;