CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Ravi', 'Bangalore'),
(3, 'Priya', 'Chennai'),
(4, 'Kumar', 'Coimbatore'),
(5, 'Divya', 'Madurai');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 60000),
(102, 'Phone', 'Electronics', 30000),
(103, 'Headphones', 'Accessories', 3000),
(104, 'Keyboard', 'Accessories', 2000),
(105, 'Monitor', 'Electronics', 15000);

INSERT INTO orders VALUES
(1001, 1, '2026-01-10'),
(1002, 2, '2026-01-15'),
(1003, 1, '2026-02-05'),
(1004, 3, '2026-02-12'),
(1005, 4, '2026-03-01'),
(1006, 5, '2026-03-15'),
(1007, 2, '2026-03-20');

INSERT INTO order_items VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1003, 105, 2),
(5, 1004, 101, 1),
(6, 1005, 104, 3),
(7, 1006, 102, 2),
(8, 1007, 103, 4);
