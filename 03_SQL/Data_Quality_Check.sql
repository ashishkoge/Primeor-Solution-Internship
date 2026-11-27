SELECT
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date,
    MIN(ship_date) AS earliest_ship_date,
    MAX(ship_date) AS latest_ship_date,
    COUNT(*) - COUNT(order_date) AS missing_order_dates,
    COUNT(*) - COUNT(ship_date) AS missing_ship_dates
FROM orders;

SELECT
    MIN(sales) AS min_sales,
    MAX(sales) AS max_sales,
    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity,
    MIN(discount) AS min_discount,
    MAX(discount) AS max_discount
FROM orders;

SELECT
    MIN(profit) AS min_profit,
    MAX(profit) AS max_profit,
    MIN(shipping_cost) AS min_shipping_cost,
    MAX(shipping_cost) AS max_shipping_cost,
    COUNT(*) - COUNT(profit) AS missing_profit,
    COUNT(*) - COUNT(shipping_cost) AS missing_shipping_cost
FROM orders;

SELECT
    COUNT(*) - COUNT(order_id) AS missing_order_id,
    COUNT(*) - COUNT(customer_name) AS missing_customer_name,
    COUNT(*) - COUNT(product_name) AS missing_product_name,
    COUNT(*) - COUNT(category) AS missing_category,
    COUNT(*) - COUNT(region) AS missing_region
FROM orders;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM orders;

SELECT *
FROM orders
WHERE order_id = (
    SELECT order_id
    FROM orders
    GROUP BY order_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(DISTINCT CONCAT_WS('|',
        order_id,
        order_date,
        ship_date,
        ship_mode,
        customer_name,
        segment,
        state,
        country,
        market,
        region,
        product_id,
        category,
        sub_category,
        product_name,
        sales,
        quantity,
        discount,
        profit,
        shipping_cost,
        order_priority,
        year
    )) AS duplicate_rows
FROM orders;