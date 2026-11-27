-- 1. Creating Database
CREATE DATABASE primeor_data_analysis;
USE primeor_data_analysis;


-- 2.Craeting Tables
CREATE TABLE orders(
order_id VARCHAR(20) ,
order_date DATE,
ship_date DATE,
ship_mode VARCHAR(30),
customer_name VARCHAR(100),
segment VARCHAR(30),
state VARCHAR(50),
country VARCHAR(60),
market VARCHAR(30),
region VARCHAR(40),
product_id VARCHAR(20),
category VARCHAR(30),
sub_category VARCHAR(30),
product_name VARCHAR(150),
sales DECIMAL(10,2),
quantity INT,
discount DECIMAL(5,2),
profit DECIMAL(12,3),
shipping_cost DECIMAL(10,2),
order_priority VARCHAR(20),
year INT);

ALTER TABLE orders
MODIFY sales DECIMAL(20,10),
MODIFY discount DECIMAL(20,10),
MODIFY profit DECIMAL(20,10);

-- 3.Load Database

LOAD DATA LOCAL INFILE 'F:/Primeor Solution Internship/02_Excel/Primeor_Solutions_Cleaned_Data.csv'
INTO TABLE orders
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    order_id,
    @order_date,
    @ship_date,
    ship_mode,
    @customer_name,
    segment,
    state,
    country,
    market,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    @sales,
    quantity,
    discount,
    @profit,
    shipping_cost,
    order_priority,
    year
)
SET
    order_date = STR_TO_DATE(@order_date, '%d-%m-%Y'),
    ship_date = STR_TO_DATE(@ship_date, '%d-%m-%Y'),
    customer_name = NULLIF(@customer_name, ''),
    sales = CAST(REPLACE(@sales, ',', '') AS DECIMAL(20,10)),
    profit = NULLIF(@profit, '');