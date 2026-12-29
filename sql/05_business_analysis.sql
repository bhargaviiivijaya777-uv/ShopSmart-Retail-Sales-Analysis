
USE shopsmart;

-- ==================================================
-- 1. OVERALL SALES PERFORMANCE
-- ==================================================

-- Q1. What is the total revenue from delivered orders?

SELECT
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM orders o
INNER JOIN order_details od
    ON o.order_id = od.order_id
WHERE o.status = 'Delivered';


-- Q2. How many customers made delivered purchases?

SELECT
    COUNT(DISTINCT o.customer_id) AS purchasing_customers
FROM orders o
WHERE o.status = 'Delivered';


-- Q3. How many delivered orders are there?

SELECT
    COUNT(*) AS total_delivered_orders
FROM orders
WHERE status = 'Delivered';


-- Q4. What is the average order value (AOV)?

SELECT
    SUM(od.quantity * od.unit_price) /
    COUNT(DISTINCT o.order_id) AS average_order_value
FROM orders o
INNER JOIN order_details od
    ON o.order_id = od.order_id
WHERE o.status = 'Delivered';


-- ==================================================
-- 2. PRODUCT AND CATEGORY ANALYSIS
-- ==================================================

-- Q5. Which product category generates the highest revenue?

SELECT
    p.category,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
INNER JOIN order_details od
    ON p.product_id = od.product_id
INNER JOIN orders o
    ON od.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY total_revenue DESC;


-- Q6. Which products generate the highest revenue?

SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity_sold,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
INNER JOIN order_details od
    ON p.product_id = od.product_id
INNER JOIN orders o
    ON od.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;


-- Q7. Which products sell the highest quantity?

SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_details od
    ON p.product_id = od.product_id
INNER JOIN orders o
    ON od.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;


-- ==================================================
-- 3. CUSTOMER PURCHASING BEHAVIOUR
-- ==================================================

-- Q8. Who are the top 10 customers by revenue?

SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(od.quantity * od.unit_price) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_details od
    ON o.order_id = od.order_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 10;


-- Q9. Who are the repeat customers?

SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;


-- Q10. Which customers have not made a delivered purchase?

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
      AND o.status = 'Delivered'
);


-- Q11. Which customers have not purchased in the last 90 days?

-- Reference date: 2026-03-31
-- This is a sample analysis cutoff date.

SELECT
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_purchase_date
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
   AND o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING MAX(o.order_date) IS NULL
    OR MAX(o.order_date) < DATE_SUB('2026-03-31', INTERVAL 90 DAY);


-- ==================================================
-- 4. CITY-WISE SALES ANALYSIS
-- ==================================================

-- Q12. Which cities generate the highest revenue?

SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS purchasing_customers,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_details od
    ON o.order_id = od.order_id
WHERE o.status = 'Delivered'
GROUP BY c.city
ORDER BY total_revenue DESC;


-- ==================================================
-- 5. MONTHLY REVENUE AND GROWTH
-- ==================================================

-- Q13. What is the monthly revenue?

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(od.quantity * od.unit_price) AS monthly_revenue
FROM orders o
INNER JOIN order_details od
    ON o.order_id = od.order_id
WHERE o.status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- Q14. What is the month-over-month revenue growth?

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(od.quantity * od.unit_price) AS monthly_revenue
    FROM orders o
    INNER JOIN order_details od
        ON o.order_id = od.order_id
    WHERE o.status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),
growth_analysis AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    monthly_revenue,
    previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS growth_percentage
FROM growth_analysis
ORDER BY sales_month;


-- ==================================================
-- 6. PRODUCT PERFORMANCE BY MONTH
-- ==================================================

-- Q15. How much revenue does each product generate
-- in each month?

SELECT
    p.product_name,
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(od.quantity) AS total_quantity_sold,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
INNER JOIN order_details od
    ON p.product_id = od.product_id
INNER JOIN orders o
    ON od.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY
    p.product_id,
    p.product_name,
    DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY
    p.product_name,
    sales_month;
