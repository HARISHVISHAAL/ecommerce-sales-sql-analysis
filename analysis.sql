```sql
USE ecommerce_analytics;

-- Total customers
SELECT COUNT(*) AS total_customers
FROM customers;


-- Total orders
SELECT COUNT(*) AS total_orders
FROM orders;


-- Total revenue
SELECT SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;


-- Orders with customer details
SELECT o.order_id,
       c.name AS customer_name,
       o.order_date
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;


-- Products sold and their quantities
SELECT p.product_name,
       SUM(oi.quantity) AS quantity_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY quantity_sold DESC;


-- Revenue by category
SELECT p.category,
       SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- Total spending by customer
SELECT c.name,
       SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;


-- Top 3 customers by spending
SELECT c.name,
       SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 3;


-- Customers spending above the average
SELECT c.name,
       SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
HAVING SUM(oi.quantity * p.price) > (
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(oi2.quantity * p2.price) AS total_spent
        FROM orders o2
        JOIN order_items oi2
        ON o2.order_id = oi2.order_id
        JOIN products p2
        ON oi2.product_id = p2.product_id
        GROUP BY o2.customer_id
    ) t
);


-- Most expensive product
SELECT product_name, price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
);


-- Customers with multiple orders
SELECT c.name,
       COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 1;


-- Products that have not been ordered
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;


-- Customers from Chennai
SELECT name, city
FROM customers
WHERE city = 'Chennai';


-- Average product price by category
SELECT category,
       AVG(price) AS average_price
FROM products
GROUP BY category;


-- Customers who have placed an order
SELECT c.name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
