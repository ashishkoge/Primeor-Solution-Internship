-- 1. Top 10 Profitable Products

SELECT
 product_name,
 SUM(profit) AS total_profit
FROM orders
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 2. Top 10 Customer By Sales

SELECT
 customer_name,
 COUNT(DISTINCT order_id) AS Total_Orders,
 SUM(sales) AS total_Sales
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Region-Wise Sales

SELECT 
 region,
 SUM(Sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- 4. Category-Wise Average Profit

SELECT
 category,
 AVG(profit) AS Average_Profit
FROM orders
GROUP BY category
ORDER BY Average_Profit DESC;

-- 5. Highest Discount Category
/*
Business interpretation:
Since The task wording "Highest discount category" is ambiguous, So I use average discount rate instead of
summing all discount. Since discount is
a rate applied at the order-line level.
*/

SELECT
 category,
 AVG(discount) AS Average_Discount
FROM orders
GROUP BY category
ORDER BY Average_Discount DESC;

-- 6. Orders With Negative Profit

SELECT
 order_id,
 profit
FROM orders
WHERE profit < 0;

-- 7. Monthly Sales Trend
/*
Business interpretation:
"Monthly sales trend" is interpreted as total sales by month
for each year, ordered chronologically from 2011 to 2014.
*/
SELECT
  YEAR(order_date) AS Year,
  MONTHNAME(order_date) AS Month_Name,
  MONTH(order_date) AS Month_No,
  SUM(sales) AS Sales
FROM orders
GROUP BY 
  YEAR(order_date),
  MONTHNAME(order_date),
  MONTH(order_date)
ORDER BY
    Year,
    MONTH(order_date);
    
-- 8. Market-Wise Revenue Analysis

SELECT
 market,
 SUM(sales) AS Total_Revenue
FROM orders
GROUP BY market
ORDER BY Total_Revenue DESC;

-- 9. Top-performing sub-categories
/*
Business interpretation:
"Top-performing sub-categories" is interpreted as
sub-categories with the highest total sales.
*/
SELECT
 sub_category,
 SUM(sales) AS Total_Sales
FROM orders
GROUP BY sub_category
ORDER BY Total_Sales DESC;

-- 10.Ship Mode Usage analysis
/*
Business interpretation:
Ship-Mode "Usage" is Interpreted as in How much frequency
they have been Used
*/
SELECT
 ship_mode,
 COUNT(DISTINCT(order_id)) AS Total_Orders
FROM orders
GROUP BY ship_mode
ORDER BY Total_Orders DESC;