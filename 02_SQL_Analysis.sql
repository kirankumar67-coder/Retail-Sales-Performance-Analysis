SELECT *
FROM superstore
LIMIT 10;

-- Total sales, Total profit, Total orders
-- Calculate overall business KPIs

SELECT
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit,
    SUM("Quantity") AS total_quantity,
    COUNT(DISTINCT "Order ID") AS total_orders
FROM superstore;

-- Year-wise Sales and Profit Analysis

SELECT
    EXTRACT(YEAR FROM CAST("Order Date" AS DATE)) AS year,
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit,
    COUNT(DISTINCT "Order ID") AS total_orders
FROM superstore
GROUP BY year
ORDER BY year;


-- Category-wise Sales and Profit Analysis

SELECT
    "Category",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Category"
ORDER BY total_sales DESC;

-- Sub-Category-wise Profit Analysis

SELECT
    "Sub-Category",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Sub-Category"
ORDER BY total_profit DESC;

-- Region-wise Sales and Profit Analysis
SELECT
    "Region",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Region"
ORDER BY total_sales DESC;

-- Segment-wise Sales and Profit Analysis

SELECT
    "Segment",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit,
    COUNT(DISTINCT "Order ID") AS total_orders
FROM superstore
GROUP BY "Segment"
ORDER BY total_sales DESC;

-- Monthly Sales Analysis

SELECT
    EXTRACT(MONTH FROM CAST("Order Date" AS DATE)) AS month,
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY month
ORDER BY month;

-- Top 10 Products by Sales

SELECT
    "Product Name",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Product Name"
ORDER BY total_sales DESC
LIMIT 10;

-- Bottom 10 Products by Profit

SELECT
    "Product Name",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Product Name"
ORDER BY total_profit ASC
LIMIT 10;

-- Discount-wise Sales and Profit Analysis

SELECT
    "Discount",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Discount"
ORDER BY "Discount";

-- Shipping Mode Analysis

SELECT
    "Ship Mode",
    COUNT(DISTINCT "Order ID") AS total_orders,
    AVG("Shipping Days") AS average_shipping_days
FROM superstore
GROUP BY "Ship Mode"
ORDER BY total_orders DESC;

-- Calculate Overall Profit Margin
SELECT
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit,
    (SUM("Profit") / SUM("Sales")) * 100 AS profit_margin
FROM superstore;

-- Count Unique Customers
SELECT
    COUNT(DISTINCT "Customer ID") AS total_customers
FROM superstore;

-- Calculate Average Order Value
SELECT
    SUM("Sales") / COUNT(DISTINCT "Order ID") AS average_order_value
FROM superstore;

-- Find the Year with Lowest Sales
SELECT
    EXTRACT(YEAR FROM CAST("Order Date" AS DATE)) AS year,
    SUM("Sales") AS total_sales
FROM superstore
GROUP BY year
ORDER BY total_sales ASC
LIMIT 1;

-- Category-wise Profit Margin Analysis
SELECT
    "Category",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit,
    (SUM("Profit") / SUM("Sales")) * 100 AS profit_margin
FROM superstore
GROUP BY "Category"
ORDER BY profit_margin ASC;

-- Top 10 Most Profitable Products
SELECT
    "Product Name",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Product Name"
ORDER BY total_profit DESC
LIMIT 10;

-- State-wise Profit Analysis
SELECT
    "State",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "State"
ORDER BY total_profit ASC
LIMIT 1;

-- Top 10 Customers by Sales
SELECT
    "Customer Name",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Customer Name"
ORDER BY total_sales DESC
LIMIT 10;

-- Top 10 Cities by Sales
SELECT
    "City",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "City"
ORDER BY total_sales DESC
LIMIT 10;

-- Customers with Multiple Orders
SELECT
    "Customer Name",
    COUNT(DISTINCT "Order ID") AS total_orders,
    SUM("Sales") AS total_sales
FROM superstore
GROUP BY "Customer Name"
HAVING COUNT(DISTINCT "Order ID") > 1
ORDER BY total_orders DESC;

-- Orders Generating Negative Profit
SELECT
    "Order ID",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Order ID"
HAVING SUM("Profit") < 0
ORDER BY total_profit ASC;