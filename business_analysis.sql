
USE business_analysis;

-- 1. Display all customers
SELECT * FROM customers;

-- 2. Display all orders
SELECT * FROM orders;

-- 3. Filter orders above Rs. 5000
SELECT *
FROM orders
WHERE price > 5000;

-- 4. Sort orders by price
SELECT *
FROM orders
ORDER BY price DESC;

-- 5. Total sales by product
SELECT
    product,
    SUM(quantity) AS total_quantity,
    SUM(quantity * price) AS total_sales
FROM orders
GROUP BY product;

-- 6. Calculate business metrics
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity * price) AS total_revenue,
    AVG(price) AS average_price,
    MAX(price) AS highest_price,
    MIN(price) AS lowest_price
FROM orders;

-- 7. JOIN customers and orders
SELECT
    customers.customer_name,
    customers.city,
    orders.product,
    orders.quantity,
    orders.price,
    (orders.quantity * orders.price) AS total_amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;
