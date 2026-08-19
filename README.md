# Retail Sales Analytics Dashboard

## Project Overview

This project analyzes retail sales data to identify sales trends, customer performance, product performance, and regional insights. The data was cleaned and transformed using Python and Power Query, analyzed using SQL, and visualized through an interactive Power BI dashboard.

The goal of this project is to demonstrate an end-to-end data analytics workflow and convert raw sales data into meaningful business insights.

## Tools & Technologies

- **Python (Pandas)** – Data cleaning and preprocessing
- **SQL (MySQL)** – Data querying and analysis
- **Power BI** – Data visualization and interactive dashboard development
- **Power Query** – Data transformation and data type correction
- **DAX** – Creating measures and KPI calculations
- **Excel** – Initial data exploration
- **Git & GitHub** – Version control and project documentation

## Dataset

The project uses the Superstore retail dataset, which contains information about customer orders, products, sales, discounts, quantities, profit, shipping methods, and geographical regions.

### Key Columns

- Order Date
- Ship Date
- Customer Name
- Segment
- Region
- Category
- Sub-Category
- Sales
- Quantity
- Discount
- Profit

## Data Cleaning & Preparation

The dataset was cleaned and prepared before analysis to improve data quality and ensure accurate results.

### Steps Performed

- Removed duplicate records
- Checked for missing and null values
- Verified that all columns had 0% errors and 0% empty values
- Converted Order Date and Ship Date to the correct Date data type
- Converted Sales, Discount, and Profit to Decimal Number
- Converted Quantity and Postal Code to Whole Number
- Verified and standardized column names
- Used Power Query and Pandas for data preparation

## Dashboard Features

The Power BI dashboard provides an interactive view of retail sales performance.

### Key Visuals

- Total Sales KPI
- Sales by Segment
- Sales by Region
- Sales by Ship Mode
- Sales by Category
- Monthly Sales Trend
- Top 10 Customers
- Top 10 Sub-Categories

### Interactive Filters

Users can filter the dashboard using:

- Region
- Segment
- Ship Mode

## Key Insights

- The Consumer segment generates the highest sales compared with Corporate and Home Office.
- The West region contributes the highest sales among all regions.
- Standard Class is the most commonly used shipping mode.
- Technology is one of the strongest-performing product categories.
- A small group of top customers contributes significantly to overall sales.
- Monthly sales fluctuate over time, with several noticeable peak periods.

## Dashboard Preview

![Retail Sales Analytics Dashboard](powerbi/Retail_Sales_Dashboard.png)

## Project Structure

retail_sales_analytics/
├── dataset/
├── sql/
├── python/
├── powerbi/
│   ├── Retail_Sales_Analytics_Dashboard.pbix
│   └── Retail_Sales_Dashboard.png
└── README.md

## Conclusion

This project demonstrates an end-to-end data analytics workflow, including data cleaning, SQL analysis, data transformation, and interactive dashboard development using Power BI.

The dashboard helps identify important sales trends, customer behavior, regional performance, and product-level insights to support data-driven decision-making.