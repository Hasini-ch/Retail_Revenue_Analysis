-- =====================================
-- Retail Revenue & Profitability Analysis
-- Database: retail_analysis
-- =====================================

USE retail_analysis;

-- 1 Total Revenue
SELECT 
    SUM(sales) AS total_revenue
FROM retail_sales;

-- 2 Total Profit
SELECT 
    SUM(profit) AS total_profit
FROM retail_sales;

-- 3 Profit Margin
SELECT 
    SUM(profit) / SUM(sales) * 100 AS profit_margin_percentage
FROM retail_sales;

-- 4 Total Orders
SELECT 
    COUNT(order_id) AS total_orders
FROM retail_sales;

-- 5 Sales by Category
SELECT 
    category,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

-- 6 Profit by Category
SELECT 
    category,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;

-- 7 Sales by Sub-Category
SELECT 
    sub_category,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY sub_category
ORDER BY total_sales DESC;

-- 8 Profit by Sub-Category
SELECT 
    sub_category,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY sub_category
ORDER BY total_profit ASC;

-- 9 Sales by Region
SELECT 
    region,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

-- 10 Profit by Region
SELECT 
    region,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY region
ORDER BY total_profit DESC;

-- 11 Sales by Segment
SELECT 
    segment,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- 12 Average Discount
SELECT 
    AVG(discount) AS average_discount
FROM retail_sales;

-- 13 Impact of Discount on Profit
SELECT 
    discount,
    AVG(profit) AS avg_profit
FROM retail_sales
GROUP BY discount
ORDER BY discount;

-- 14 Top 10 Revenue Generating Products
SELECT 
    product_name,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 15 Worst Performing Sub-Categories
SELECT 
    sub_category,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY sub_category
ORDER BY total_profit ASC
LIMIT 10;

-- 16 Sales by Year
SELECT 
    YEAR(order_date) AS order_year,
    SUM(sales) AS yearly_sales
FROM retail_sales
GROUP BY order_year
ORDER BY order_year;

-- 17 Monthly Sales Trend
SELECT 
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    SUM(sales) AS monthly_sales
FROM retail_sales
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- 18 State-wise Sales
SELECT 
    state,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY state
ORDER BY total_sales DESC;

-- 19 Top Customers by Revenue
SELECT 
    customer_name,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 20 Shipping Cost Analysis
SELECT 
    ship_mode,
    AVG(shipping_cost) AS avg_shipping_cost
FROM retail_sales
GROUP BY ship_mode
ORDER BY avg_shipping_cost DESC;