CREATE DATABASE global_electronics_retailer;

USE global_electronics_retailer;

-- to check if the tables is imported correctly
SELECT * FROM dim_customers;
SELECT * FROM dim_products;
SELECT * FROM dim_stores;
SELECT * FROM dim_exchange_rates;
SELECT * FROM dim_sales;

-- to check table structure
DESCRIBE dim_customers;
DESCRIBE dim_exchange_rates;
DESCRIBE dim_products;
DESCRIBE fact_sales;
DESCRIBE dim_stores;

-- to check for null values in customers table
SELECT
COUNT(*) AS total_rows,
SUM(CustomerKey IS NULL) AS null_customerkey
FROM dim_customers;

-- to check for null values in products table
SELECT
COUNT(*) AS total_rows,
SUM(ProductKey IS NULL) AS null_productkey
FROM dim_products;

-- to check for null values in store table
SELECT
COUNT(*) AS total_rows,
SUM(StoreKey IS NULL) AS null_storekey
FROM dim_stores;

-- to check for null values in sales table
SELECT
COUNT(*) AS total_rows,
SUM(`Order Number` IS NULL) AS null_ordernumber
FROM fact_sales;

-- now to create primary key for customers table
ALTER TABLE dim_customers
ADD PRIMARY KEY (CustomerKey);

-- now to create primary key for products table
ALTER TABLE dim_products
ADD PRIMARY KEY (ProductKey);

-- now to create primary key for stores table
ALTER TABLE dim_stores
ADD PRIMARY KEY (StoreKey);

-- now to create foreign key relationship (customers-sales), we'll not create FK as it will be forced creation 
ALTER TABLE fact_sales
ADD CONSTRAINT fk_customer
FOREIGN KEY (CustomerKey)
REFERENCES dim_customers(CustomerKey);

-- to check the issues like missing customer keys, invalid keys
SELECT DISTINCT CustomerKey
FROM fact_sales
WHERE CustomerKey NOT IN (
    SELECT CustomerKey
    FROM dim_customers
);

SELECT COUNT(*) AS invalid_customer_keys
FROM fact_sales
WHERE CustomerKey NOT IN (
    SELECT CustomerKey
    FROM dim_customers
);

-- we'll be checking now the tables to correctly set column names avoiding spaces, inconsistent capitalization & messy naming
DESCRIBE dim_customers;
DESCRIBE dim_products;
DESCRIBE dim_stores;
DESCRIBE fact_sales;
DESCRIBE dim_exchange_rates;

-- Renaming unwanted field names or start correcting fields of customers table
ALTER TABLE dim_customers
RENAME COLUMN CustomerKey TO customer_key;

ALTER TABLE dim_customers
RENAME COLUMN Name TO customer_name;

ALTER TABLE dim_customers
RENAME COLUMN `State Code` TO state_code;

ALTER TABLE dim_customers
RENAME COLUMN `Zip Code` TO zip_code;

ALTER TABLE dim_customers
RENAME COLUMN Gender TO gender;

ALTER TABLE dim_customers
RENAME COLUMN City TO city;

ALTER TABLE dim_customers
RENAME COLUMN State TO state;

ALTER TABLE dim_customers
RENAME COLUMN Country TO country;

ALTER TABLE dim_customers
RENAME COLUMN Continent TO continent;

ALTER TABLE dim_customers
RENAME COLUMN Birthday TO birthday;

-- Renaming unwanted field names or start correcting fields of PRODUCTS table
ALTER TABLE dim_products
RENAME COLUMN ProductKey TO product_key;

ALTER TABLE dim_products
RENAME COLUMN `Product Name` TO product_name;

ALTER TABLE dim_products
RENAME COLUMN Brand TO brand;

ALTER TABLE dim_products
RENAME COLUMN Color TO color;

ALTER TABLE dim_products
RENAME COLUMN `Unit Cost USD` TO unit_cost_usd;

ALTER TABLE dim_products
RENAME COLUMN `Unit Price USD` TO unit_price_usd;

ALTER TABLE dim_products
RENAME COLUMN SubcategoryKey TO subcategory_key;

ALTER TABLE dim_products
RENAME COLUMN Subcategory TO subcategory;

ALTER TABLE dim_products
RENAME COLUMN CategoryKey TO category_key;

ALTER TABLE dim_products
RENAME COLUMN Category TO category;

-- Renaming unwanted field names or start correcting fields of store table
ALTER TABLE dim_stores
RENAME COLUMN StoreKey TO store_key;

ALTER TABLE dim_stores
RENAME COLUMN Country TO country;

ALTER TABLE dim_stores
RENAME COLUMN State TO state;

ALTER TABLE dim_stores
RENAME COLUMN `Square Meters` TO square_meters;

ALTER TABLE dim_stores
RENAME COLUMN `Open Date` TO open_date;

-- Renaming unwanted field names or start correcting fields of fact_sales table
ALTER TABLE fact_sales
RENAME COLUMN `Order Number` TO order_number;

ALTER TABLE fact_sales
RENAME COLUMN `Line Item` TO line_item;

ALTER TABLE fact_sales
RENAME COLUMN `Order Date` TO order_date;

ALTER TABLE fact_sales
RENAME COLUMN `Delivery Date` TO delivery_date;

ALTER TABLE fact_sales
RENAME COLUMN CustomerKey TO customer_key;

ALTER TABLE fact_sales
RENAME COLUMN StoreKey TO store_key;

ALTER TABLE fact_sales
RENAME COLUMN ProductKey TO product_key;

ALTER TABLE fact_sales
RENAME COLUMN Quantity TO quantity;

ALTER TABLE fact_sales
RENAME COLUMN `Currency Code` TO currency_code;

-- Renaming unwanted field names or start correcting fields of exchange rates table
ALTER TABLE dim_exchange_rates
RENAME COLUMN `Date` TO exchange_date;

ALTER TABLE dim_exchange_rates
RENAME COLUMN Currency TO currency;

ALTER TABLE dim_exchange_rates
RENAME COLUMN `Exchange` TO exchange_rate;	

-- to avoid repeatedly joining tables we are going to create a master analytics view
CREATE VIEW sales_analysis_view AS
SELECT 
    fs.order_number,
    fs.line_item,
    fs.order_date,
    fs.delivery_date,
    fs.customer_key,
    dc.customer_name,
    dc.gender,
    dc.city,
    dc.state,
    dc.country,
    dc.continent,
    dp.product_name,
    dp.brand,
    dp.category,
    dp.subcategory,
    dp.unit_cost_usd,
    dp.unit_price_usd,
    fs.quantity,
    fs.currency_code,
    ds.store_key,
    ds.square_meters,
    ds.open_date,
    
    (dp.unit_price_usd * fs.quantity) AS total_revenue,
    
    (dp.unit_cost_usd * fs.quantity) AS total_cost,
    
    ((dp.unit_price_usd - dp.unit_cost_usd) * fs.quantity) AS total_profit

FROM fact_sales fs

LEFT JOIN dim_customers dc
ON fs.customer_key = dc.customer_key

LEFT JOIN dim_products dp
ON fs.product_key = dp.product_key

LEFT JOIN dim_stores ds
ON fs.store_key = ds.store_key;

-- now to verify the view is created 
SELECT *
FROM sales_analysis_view
LIMIT 10;

-- query to get total revenue, total profit and average order value
SELECT 
ROUND(SUM(total_revenue), 2) AS total_revenue,
ROUND(SUM(total_profit), 2) AS total_profit,
ROUND(AVG(total_revenue), 2) AS avg_order_value
FROM sales_analysis_view;

-- query to get top selling products
SELECT 
product_name,
SUM(quantity) AS total_quantity_sold,
ROUND(SUM(total_revenue), 2) AS revenue
FROM sales_analysis_view
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- query to get top countries by revenue
SELECT 
country,
ROUND(SUM(total_revenue), 2) AS revenue,
ROUND(SUM(total_profit), 2) AS profit
FROM sales_analysis_view
GROUP BY country
ORDER BY revenue DESC;

-- checking data types
DESCRIBE dim_products;
DESCRIBE fact_sales;

-- this query shows that there are text values instead of int/decimal and dollar signs are present
SELECT 
unit_price_usd,
unit_cost_usd
FROM dim_products
LIMIT 10;

SELECT quantity
FROM fact_sales
LIMIT 10;

-- now to create clean numeric values we'll create  new columns
ALTER TABLE dim_products
ADD COLUMN clean_unit_cost DECIMAL(10,2);

ALTER TABLE dim_products
ADD COLUMN clean_unit_price DECIMAL(10,2);

-- now to remove dollar sign and convert to decimal
		-- clean unit cost
UPDATE dim_products
SET clean_unit_cost = 
CAST(REPLACE(REPLACE(unit_cost_usd, '$', ''), ',', '') AS DECIMAL(10,2));

		-- clean cost price
UPDATE dim_products
SET clean_unit_price = 
CAST(REPLACE(REPLACE(unit_price_usd, '$', ''), ',', '') AS DECIMAL(10,2));

-- now to verify the clean data -- the clean unit price is showing null values
SELECT 
unit_price_usd,
clean_unit_price,
unit_cost_usd,
clean_unit_cost
FROM dim_products
LIMIT 10;

-- inspect raw values
SELECT DISTINCT unit_cost_usd
FROM dim_products
LIMIT 20;

-- stronger cleaning query to remove space
UPDATE dim_products
SET clean_unit_cost =
CAST(
    TRIM(
        REPLACE(
            REPLACE(unit_cost_usd, '$', ''),
        ',', '')
    ) AS DECIMAL(10,2)
);

-- verify again -- now it is showing correct values
SELECT 
unit_cost_usd,
clean_unit_cost
FROM dim_products
LIMIT 20;

-- drop the previous master view as it has null values
DROP VIEW sales_analysis_view;

-- create new master view
CREATE VIEW sales_analysis_view AS
SELECT 
    fs.order_number,
    fs.line_item,
    fs.order_date,
    fs.delivery_date,
    fs.customer_key,

    dc.customer_name,
    dc.gender,
    dc.city,
    dc.state,
    dc.country,
    dc.continent,

    dp.product_name,
    dp.brand,
    dp.category,
    dp.subcategory,

    dp.clean_unit_cost,
    dp.clean_unit_price,

    fs.quantity,
    fs.currency_code,

    ds.store_key,
    ds.square_meters,
    ds.open_date,

    (dp.clean_unit_price * fs.quantity) AS total_revenue,

    (dp.clean_unit_cost * fs.quantity) AS total_cost,

    ((dp.clean_unit_price - dp.clean_unit_cost) * fs.quantity) AS total_profit

FROM fact_sales fs

LEFT JOIN dim_customers dc
ON fs.customer_key = dc.customer_key

LEFT JOIN dim_products dp
ON fs.product_key = dp.product_key

LEFT JOIN dim_stores ds
ON fs.store_key = ds.store_key;

-- test kpi queries again
SELECT 
ROUND(SUM(total_revenue), 2) AS total_revenue,
ROUND(SUM(total_profit), 2) AS total_profit,
ROUND(AVG(total_revenue), 2) AS avg_order_value
FROM sales_analysis_view;

-- query top 10 products by revenue
SELECT 
product_name,
brand,
ROUND(SUM(total_revenue), 2) AS revenue,
SUM(quantity) AS total_quantity_sold
FROM sales_analysis_view
GROUP BY product_name, brand
ORDER BY revenue DESC
LIMIT 10;

-- query for top countries by revenue
SELECT 
COALESCE(country, 'Unknown') AS country,
ROUND(SUM(total_revenue), 2) AS revenue,
ROUND(SUM(total_profit), 2) AS profit
FROM sales_analysis_view
GROUP BY country
ORDER BY revenue DESC;

-- query for monthly sales trend -- the date column's data type is text which is why it is giving null
SELECT 
YEAR(order_date) AS sales_year,
MONTH(order_date) AS sales_month,
ROUND(SUM(total_revenue), 2) AS monthly_revenue
FROM sales_analysis_view
GROUP BY sales_year, sales_month
ORDER BY sales_year, sales_month;

-- lets correct this issue -- check current format
SELECT 
order_date,
delivery_date
FROM fact_sales
LIMIT 10;

-- create clean order date instead of adjusting current -- clean order date
ALTER TABLE fact_sales
ADD COLUMN clean_order_date DATE;

-- clean delivery date
ALTER TABLE fact_sales
ADD COLUMN clean_delivery_date DATE;

-- to get clean order date
UPDATE fact_sales
SET clean_order_date =
STR_TO_DATE(order_date, '%m/%d/%Y');

-- to get clean delivery date
UPDATE fact_sales
SET clean_delivery_date =
STR_TO_DATE(delivery_date, '%m/%d/%Y');

-- verify cleaned dates
SELECT 
order_date,
clean_order_date,
delivery_date,
clean_delivery_date
FROM fact_sales
LIMIT 10;

SELECT 
order_date,
delivery_date
FROM fact_sales
LIMIT 20;

-- clean delivery dates again 
UPDATE fact_sales
SET clean_delivery_date = 
CASE
    WHEN delivery_date IS NULL OR delivery_date = ''
    THEN NULL
    ELSE STR_TO_DATE(delivery_date, '%m/%d/%Y')
END;

-- now to verify 
SELECT 
order_date,
delivery_date
FROM fact_sales
LIMIT 20;

-- query for store efficiency KPI
SELECT 
store_key,
ROUND(SUM(total_revenue), 2) AS total_revenue,
square_meters,
ROUND(
SUM(total_revenue) / square_meters,
2
) AS revenue_per_square_meter
FROM sales_analysis_view
GROUP BY store_key, square_meters
ORDER BY revenue_per_square_meter DESC;

-- now drop old master view
DROP VIEW sales_analysis_view;

-- add new master view 
CREATE VIEW sales_analysis_view AS
SELECT 
    fs.order_number,
    fs.line_item,

    fs.clean_order_date AS order_date,
    fs.clean_delivery_date AS delivery_date,

    fs.customer_key,

    dc.customer_name,
    dc.gender,
    dc.city,
    dc.state,
    dc.country,
    dc.continent,

    dp.product_name,
    dp.brand,
    dp.category,
    dp.subcategory,

    dp.clean_unit_cost,
    dp.clean_unit_price,

    fs.quantity,
    fs.currency_code,

    ds.store_key,
    ds.square_meters,
    ds.open_date,

    (dp.clean_unit_price * fs.quantity) AS total_revenue,

    (dp.clean_unit_cost * fs.quantity) AS total_cost,

    ((dp.clean_unit_price - dp.clean_unit_cost) * fs.quantity) AS total_profit

FROM fact_sales fs

LEFT JOIN dim_customers dc
ON fs.customer_key = dc.customer_key

LEFT JOIN dim_products dp
ON fs.product_key = dp.product_key

LEFT JOIN dim_stores ds
ON fs.store_key = ds.store_key;


-- To create an online/unknown store record 
INSERT INTO dim_stores
(
    store_key,
    country,
    state,
    square_meters,
    open_date
)
VALUES
(
    0,
    'Online',
    'Online',
    0,
    NULL
);

-- To verify the insertion
SELECT *
FROM dim_stores
WHERE store_key = 0;

-- Now to rebuilt the view drop it first
DROP VIEW sales_analysis_view;

-- To verify 
SELECT
    COUNT(*)
FROM sales_analysis_view
WHERE store_key IS NULL;

-- Recreate the View
CREATE VIEW sales_analysis_view AS
SELECT 
    fs.order_number,
    fs.line_item,

    fs.clean_order_date AS order_date,
    fs.clean_delivery_date AS delivery_date,

    fs.customer_key,
    fs.store_key,
    fs.product_key,

    dc.customer_name,
    dc.gender,
    dc.city,
    dc.state,
    dc.country,
    dc.continent,

    dp.product_name,
    dp.brand,
    dp.category,
    dp.subcategory,

    dp.clean_unit_cost,
    dp.clean_unit_price,

    fs.quantity,
    fs.currency_code,

    ds.square_meters,
    ds.open_date,

    (dp.clean_unit_price * fs.quantity) AS total_revenue,

    (dp.clean_unit_cost * fs.quantity) AS total_cost,

    ((dp.clean_unit_price - dp.clean_unit_cost) * fs.quantity) AS total_profit

FROM fact_sales fs

LEFT JOIN dim_customers dc
    ON fs.customer_key = dc.customer_key

LEFT JOIN dim_products dp
    ON fs.product_key = dp.product_key

LEFT JOIN dim_stores ds
    ON fs.store_key = ds.store_key;
    
-- Now to verify
SELECT
    COUNT(*) AS null_store_keys
FROM sales_analysis_view
WHERE store_key IS NULL;

--  Let's check monthly revenue now
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    ROUND(SUM(total_revenue), 2) AS monthly_revenue
FROM sales_analysis_view
GROUP BY sales_year, sales_month
ORDER BY sales_year, sales_month;