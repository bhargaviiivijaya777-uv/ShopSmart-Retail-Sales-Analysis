
USE shopsmart;

-- ==========================================
-- 1. Check total records in each table
-- ==========================================

SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_order_details FROM order_details;


-- ==========================================
-- 2. Check duplicate customer emails
-- ==========================================

SELECT email, COUNT(*) AS duplicate_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;


-- ==========================================
-- 3. Check missing customer details
-- ==========================================

SELECT *
FROM customers
WHERE customer_name IS NULL
   OR email IS NULL;


-- ==========================================
-- 4. Check invalid product prices
-- ==========================================

SELECT *
FROM products
WHERE price <= 0 OR price IS NULL;


-- ==========================================
-- 5. Check invalid order details
-- ==========================================

SELECT *
FROM order_details
WHERE quantity <= 0
   OR unit_price <= 0
   OR quantity IS NULL
   OR unit_price IS NULL;


-- ==========================================
-- 6. Check invalid order statuses
-- ==========================================

SELECT *
FROM orders
WHERE status NOT IN ('Delivered', 'Shipped', 'Cancelled')
   OR status IS NULL;


-- ==========================================
-- 7. Check orders without valid customers
-- ==========================================

SELECT o.*
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- ==========================================
-- 8. Check order details without valid orders
-- ==========================================

SELECT od.*
FROM order_details od
LEFT JOIN orders o
ON od.order_id = o.order_id
WHERE o.order_id IS NULL;


-- ==========================================
-- 9. Check order details without valid products
-- ==========================================

SELECT od.*
FROM order_details od
LEFT JOIN products p
ON od.product_id = p.product_id
WHERE p.product_id IS NULL;


-- ==========================================
-- 10. Check duplicate product names
-- ==========================================

SELECT product_name, COUNT(*) AS duplicate_count
FROM products
GROUP BY product_name
HAVING COUNT(*) > 1;
