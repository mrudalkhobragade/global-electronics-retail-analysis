# Global Electronics Retailer – Sales & Business Intelligence Analysis

## Project Overview

This project focuses on analyzing retail sales data to understand business performance across products, customers, countries, and stores.

Using **MySQL and Microsoft Power BI**, I performed data preparation, data validation, SQL-based analysis, data modelling, and interactive dashboard development to turn raw retail data into meaningful business insights.

The project provides an overview of revenue, profitability, customer behaviour, product performance, and store operations through an interactive Power BI report.

## Business Objectives

The main objectives of this project were to:

- Analyze overall sales and profitability.
- Identify top-performing countries, products, and categories.
- Understand customer purchasing behaviour and revenue contribution.
- Evaluate store performance across different locations.
- Identify data-quality issues during data preparation.
- Build an interactive dashboard to support business performance monitoring.

## Dataset Description

The project uses six source files:

| Dataset | Description |
|---|---|
| Customers | Customer information and demographic details |
| Products | Product details, categories, brands, and pricing |
| Sales | Transaction-level sales information |
| Stores | Store information and location details |
| Exchange Rates | Currency exchange rate information |
| Data Dictionary | Dataset field definitions and descriptions |

The datasets were imported into MySQL for preparation and analysis before being used in Power BI.

## Tools & Technologies

- **MySQL** – Data cleaning, validation, SQL queries, joins, and analysis views.
- **Microsoft Power BI** – Interactive dashboard development and reporting.
- **Power Query** – Data transformation and preparation.
- **DAX** – Calculated measures and business metrics.
- **Microsoft Excel** – Source data inspection and validation.

## SQL – Data Preparation & Analysis

The initial data preparation and analysis were performed using MySQL.

### 1. Data Import and Structure

- Imported the source datasets into MySQL.
- Standardized column names for consistency.
- Organized the data into fact and dimension tables.

Main tables used:

- `fact_sales`
- `dim_customers`
- `dim_products`
- `dim_stores`
- `exchange_rates`

### 2. Data Cleaning and Transformation

Performed data preparation tasks including:

- Standardized column names.
- Cleaned currency values containing currency symbols.
- Converted date fields into appropriate date formats using `STR_TO_DATE()`.
- Handled blank delivery-date values as NULL.
- Prepared numeric price and cost fields for calculations.

### 3. Data Validation

Used SQL queries to investigate data quality and consistency.

SQL techniques included:

- `COUNT()` and `COUNT(DISTINCT)` for record and uniqueness checks.
- `IS NULL` to identify missing values.
- `LEFT JOIN` to identify unmatched records between fact and dimension tables.
- Key validation to investigate missing customer and store information.

### 4. SQL Analysis View

Created a `sales_analysis_view` to combine sales information with relevant customer, product, and store details.

The view supported analysis of sales revenue, cost, and profit alongside descriptive business information.

## Power BI – Data Modelling

The prepared data was imported into Power BI to develop the analytical model.

### Data Modelling

Implemented a fact-and-dimension modelling approach:

- Fact table: `fact_sales`
- Customer dimension: `dim_customers`
- Product dimension: `dim_products`
- Store dimension: `dim_stores`

Established many-to-one relationships between the sales fact table and the corresponding dimension tables.

Also created a Date Table to support time-based analysis.

### DAX Measures and Business Metrics

Created DAX measures to calculate and monitor important business KPIs, including:

- Total Revenue
- Total Cost
- Total Profit
- Profit Margin
- Total Orders
- Total Quantity Sold
- Average Order Value

The core business calculations included:

- Revenue = Unit Price × Quantity
- Cost = Unit Cost × Quantity
- Profit = Revenue − Cost
- Profit Margin = Profit ÷ Revenue × 100

## Power BI Dashboard

The report contains multiple analytical pages designed to explore different areas of retail performance.

### Dashboard Pages

1. **Home** – Project landing page and report navigation.
2. **Executive Overview** – Overall business performance, KPI cards, revenue, profit, and country-level analysis.
3. **Product Analytics** – Product and category performance, brand analysis, profitability, and product comparisons.
4. **Customer Analytics** – Customer contribution, revenue per customer, average order value, demographic analysis, and customer insights.
5. **Store & Operations Analytics** – Store performance, country-level comparisons, store size, and revenue analysis.
6. **Business Insights** – Key findings and business observations from the analysis.
7. **Product Details** – Detailed product-level analysis using drill-through functionality.
8. **Product Tooltip** – Custom tooltip page to provide additional product information within report visuals.

## Dashboard Preview

### Home
![Home](Global-Electronics-Retailer-Analysis/Dashboard-Screenshots/Home.png)

### Executive Overview
![Executive Overview](Global-Electronics-Retailer-Analysis/Dashboard-Screenshots/Executive_Overview.png)

### Product Analytics
![Product Analytics](Global-Electronics-Retailer-Analysis/Dashboard-Screenshots/Product_Analytics.png)

### Customer Analytics
![Customer Analytics](Global-Electronics-Retailer-Analysis/Dashboard-Screenshots/Customer_Analytics.png)

### Store & Operations
![Store & Operations](Global-Electronics-Retailer-Analysis/Dashboard-Screenshots/Store_Operations.png)

### Business Insights
![Business Insights](Global-Electronics-Retailer-Analysis/Dashboard-Screenshots/Business_Insights.png)


### Interactive Features

- KPI cards
- Slicers and filters
- Interactive charts and visualizations
- Custom report tooltips
- Drill-through navigation
- Date-based analysis
- Fact and dimension relationships

## Key Business Insights

The analysis highlighted the following findings:

| Business Metric | Result |
|---|---:|
| Total Revenue | $55.76M |
| Total Profit | $32.66M |
| Profit Margin | 58.58% |
| Total Orders | 26K |
| Total Quantity Sold | 198K |
| Average Order Value | $2.12K |

### Additional Findings

- The United States was the highest revenue-generating country, contributing approximately $29.87M.
- Computers was the highest revenue-generating product category.
- Customer and product analysis provided visibility into revenue contribution and purchasing patterns.
- Store-level analysis enabled comparison of revenue performance across locations.

These findings help demonstrate how sales data can be used to understand business performance and identify areas for further investigation.

## Data Quality Challenges & Limitations

During data preparation and validation, some data-quality issues were identified.

- Found 3,283 distinct customer keys in the sales data that did not have matching customer records in the customer dimension.
- Identified 13,165 sales records with a `store_key` value of 0, which did not match a corresponding store record.
- Missing customer and country information required special handling in the reporting layer, including Unknown classifications.

These issues were investigated and considered during the analysis. They are documented as data limitations rather than treated as fully resolved source-data problems.

## Skills Demonstrated

- SQL Querying and Data Analysis
- MySQL
- Data Cleaning and Data Validation
- SQL Joins and Views
- Relational Data Modelling
- Star Schema Concepts
- Microsoft Power BI
- Power Query
- DAX Measures
- KPI Development
- Data Visualization
- Business Intelligence
- Analytical Problem Solving

## Project Structure

The repository contains the SQL scripts, Power BI report, and dashboard screenshots used to document the project.

```
global-electronics-retail-analysis/
│
├── SQL/
│   ├── data_cleaning.sql
│   ├── data_validation.sql
│   └── data_analysis.sql
│
├── PowerBI/
│   └── Global_Electronics_Retailer.pbix
│
├── Dashboard-Screenshots/
│   ├── Executive_Overview.png
│   ├── Product_Analytics.png
│   ├── Customer_Analytics.png
│   ├── Store_Operations.png
│   └── Business_Insights.png
│
└── README.md
```


## Conclusion

This project provided practical experience in working with retail datasets, preparing and validating data using SQL, developing a relational data model, creating DAX measures, and building interactive Power BI dashboards.

It demonstrates the application of SQL and Power BI in transforming raw business data into structured analysis and meaningful business insights.

---

**Project Category:** Data Analytics | Business Intelligence

**Tools Used:** MySQL | Microsoft Power BI | Power Query | DAX | Excel
