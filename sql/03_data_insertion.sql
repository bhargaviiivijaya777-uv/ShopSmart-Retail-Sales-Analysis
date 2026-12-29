
USE shopsmart;

-- ==========================================
-- 1. Insert customer records
-- ==========================================

INSERT INTO customers
(customer_id, customer_name, city, email)
VALUES
(1, 'Ravi Kumar', 'Hyderabad', 'ravi@gmail.com'),
(2, 'Priya Sharma', 'Warangal', 'priya@gmail.com'),
(3, 'Arun Reddy', 'Vijayawada', 'arun@gmail.com'),
(4, 'Sneha Rao', 'Hyderabad', 'sneha@gmail.com'),
(5, 'Kiran Kumar', 'Guntur', 'kiran@gmail.com'),
(6, 'Divya Reddy', 'Warangal', 'divya@gmail.com'),
(7, 'Rahul Verma', 'Hyderabad', 'rahul@gmail.com'),
(8, 'Anjali Sharma', 'Vizag', 'anjali@gmail.com');


-- ==========================================
-- 2. Insert product records
-- ==========================================

INSERT INTO products
(product_id, product_name, category, price)
VALUES
(1, 'Laptop', 'Electronics', 55000.00),
(2, 'Mouse', 'Electronics', 800.00),
(3, 'Office Chair', 'Furniture', 4500.00),
(4, 'Notebook', 'Stationery', 100.00),
(5, 'Headphones', 'Electronics', 1500.00),
(6, 'Study Table', 'Furniture', 6500.00),
(7, 'Pen Pack', 'Stationery', 50.00),
(8, 'Smartphone', 'Electronics', 25000.00);


-- ==========================================
-- 3. Insert order records
-- ==========================================

INSERT INTO orders
(order_id, customer_id, order_date, status)
VALUES
(1, 1, '2026-01-05', 'Delivered'),
(2, 1, '2026-01-10', 'Shipped'),
(3, 1, '2026-01-15', 'Cancelled'),
(4, 2, '2026-01-07', 'Delivered'),
(5, 2, '2026-02-02', 'Delivered'),
(6, 3, '2026-02-10', 'Delivered'),
(7, 4, '2026-02-15', 'Shipped'),
(8, 5, '2026-03-01', 'Delivered'),
(9, 6, '2026-03-05', 'Delivered'),
(10, 7, '2026-03-10', 'Cancelled'),
(11, 8, '2026-03-15', 'Delivered');


-- ==========================================
-- 4. Insert order detail records
-- ==========================================

INSERT INTO order_details
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 50000.00),
(1, 2, 2, 750.00),
(1, 5, 1, 1200.00),
(2, 3, 1, 4200.00),
(2, 4, 5, 90.00),
(3, 2, 1, 800.00),
(3, 5, 1, 1500.00),
(4, 4, 10, 100.00),
(4, 7, 2, 45.00),
(5, 8, 1, 24000.00),
(5, 2, 1, 800.00),
(6, 1, 1, 52000.00),
(6, 3, 2, 4500.00),
(7, 5, 2, 1400.00),
(8, 6, 1, 6200.00),
(8, 4, 5, 100.00),
(9, 7, 3, 50.00),
(10, 8, 1, 25000.00),
(11, 3, 1, 4500.00),
(11, 2, 2, 800.00);


-- ==========================================
-- 5. Verify inserted records
-- ==========================================

SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_order_details FROM order_details;
