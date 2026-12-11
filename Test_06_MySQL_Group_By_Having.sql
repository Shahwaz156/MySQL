-- 1. CREATE DATABASE
DROP DATABASE IF EXISTS groupby_exercise;
CREATE DATABASE groupby_exercise;
USE groupby_exercise;

-- 2. CREATE TABLE
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    region VARCHAR(20),
    category VARCHAR(30),
    salesperson VARCHAR(30),
    quantity INT,
    amount DECIMAL(10,2)
);

-- 3. INSERT SAMPLE DATA
INSERT INTO sales
(order_id, order_date, region, category, salesperson, quantity, amount)
VALUES
(1, '2026-01-05', 'North', 'Laptop', 'Amit', 2, 120000.00),
(2, '2026-01-08', 'North', 'Mobile', 'Neha', 5, 75000.00),
(3, '2026-01-12', 'South', 'Laptop', 'Ravi', 1, 62000.00),
(4, '2026-01-15', 'East', 'Accessories', 'Pooja', 8, 16000.00),
(5, '2026-01-18', 'West', 'Mobile', 'Karan', 3, 48000.00),
(6, '2026-01-22', 'North', 'Accessories', 'Amit', 10, 22000.00),
(7, '2026-01-25', 'South', 'Mobile', 'Ravi', 4, 60000.00),
(8, '2026-01-28', 'East', 'Laptop', 'Pooja', 2, 118000.00),
(9, '2026-02-02', 'West', 'Accessories', 'Karan', 6, 15000.00),
(10, '2026-02-05', 'North', 'Laptop', 'Neha', 1, 65000.00),
(11, '2026-02-09', 'South', 'Accessories', 'Ravi', 12, 24000.00),
(12, '2026-02-12', 'East', 'Mobile', 'Pooja', 3, 51000.00),
(13, '2026-02-15', 'West', 'Laptop', 'Karan', 2, 126000.00),
(14, '2026-02-18', 'North', 'Mobile', 'Amit', 6, 90000.00),
(15, '2026-02-22', 'South', 'Laptop', 'Ravi', 2, 124000.00),
(16, '2026-02-25', 'East', 'Accessories', 'Pooja', 5, 11000.00),
(17, '2026-03-01', 'West', 'Mobile', 'Karan', 4, 64000.00),
(18, '2026-03-04', 'North', 'Accessories', 'Neha', 7, 17500.00),
(19, '2026-03-08', 'South', 'Mobile', 'Ravi', 5, 78000.00),
(20, '2026-03-12', 'East', 'Laptop', 'Pooja', 1, 60000.00),
(21, '2026-03-16', 'West', 'Accessories', 'Karan', 9, 21000.00),
(22, '2026-03-20', 'North', 'Laptop', 'Amit', 3, 186000.00),
(23, '2026-03-24', 'South', 'Accessories', 'Ravi', 6, 13500.00),
(24, '2026-03-28', 'East', 'Mobile', 'Pooja', 7, 112000.00);

select * from sales;


-- QUESTION 1
-- Number of orders in each region

SELECT
    region,
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY region;



-- QUESTION 2
-- Total sales amount for each category

SELECT
    category,
    SUM(amount) AS total_sales_amount
FROM sales
GROUP BY category;



-- QUESTION 3
-- Average order amount for each salesperson

SELECT
    salesperson,
    AVG(amount) AS average_order_amount
FROM sales
GROUP BY salesperson;



-- QUESTION 4
-- Total quantity sold in each region

SELECT
    region,
    SUM(quantity) AS total_quantity_sold
FROM sales
GROUP BY region;



-- QUESTION 5
-- Total sales for each region and category

SELECT
    region,
    category,
    SUM(amount) AS total_sales_amount
FROM sales
GROUP BY region, category;



-- QUESTION 6
-- Group by region, category and salesperson
-- Display orders and total sales

SELECT
    region,
    category,
    salesperson,
	SUM(quantity) as total_orders,
	SUM(amount) as total_sales_amount
FROM sales
GROUP BY region, category, salesperson;



-- QUESTION 7
-- Regions having more than 5 orders

SELECT
    region,
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY region
HAVING COUNT(order_id) > 5;



-- QUESTION 8
-- Categories having total sales above 150000

SELECT
    category,
    SUM(amount) AS total_sales_amount
FROM sales
GROUP BY category
HAVING total_sales_amount > 150000;



-- QUESTION 9
-- Salespersons having average order above 60000

SELECT
    salesperson,
    AVG(amount) AS average_order_amount
FROM sales
GROUP BY salesperson
HAVING average_order_amount > 60000;



-- QUESTION 10
-- Region and category groups with quantity >= 12

SELECT
    region,
    category,
    SUM(quantity) AS total_quantity_sold
FROM sales
GROUP BY region, category
HAVING total_quantity_sold >= 12;



-- QUESTION 11
-- Orders from 2026-02-01 onwards
-- Group by region and salesperson
-- Total sales greater than 100000

SELECT
    region,
    salesperson,
    SUM(amount) AS total_sales_amount
FROM sales
WHERE order_date >= '2026-02-01'
GROUP BY region, salesperson
HAVING total_sales_amount > 100000;



-- QUESTION 12
-- Group by region, category and salesperson
-- Show orders, quantity and total sales
-- Total sales >= 50000
-- Sort highest to lowest


SELECT
    region,
    category,
    salesperson,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(amount) AS total_sales_amount
FROM sales
GROUP BY region, category, salesperson
HAVING total_sales_amount >= 50000
ORDER BY total_sales_amount DESC;

