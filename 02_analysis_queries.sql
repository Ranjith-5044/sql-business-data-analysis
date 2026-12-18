-- ============================================================
-- Week 3 - Module 03: Business Data Analysis Using SQL (MySQL)
-- File: 02_analysis_queries.sql
-- Purpose: Analyze sales trends, customers, and product performance
-- ============================================================

USE retail_business_db;

-- 1. SELECT, WHERE & ORDER BY: High-value completed orders (>= $200)
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    p.product_name,
    o.quantity,
    (o.quantity * p.unit_price) AS order_total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Completed'
  AND (o.quantity * p.unit_price) >= 200
ORDER BY order_total DESC, o.order_date ASC;

-- 2. Overall Business KPIs (Aggregate Functions)
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN o.status = 'Completed' THEN 1 ELSE 0 END) AS completed_orders,
    ROUND(SUM(CASE WHEN o.status = 'Completed' THEN o.quantity * p.unit_price ELSE 0 END), 2) AS total_completed_revenue,
    ROUND(AVG(CASE WHEN o.status = 'Completed' THEN o.quantity * p.unit_price END), 2) AS avg_completed_order_value,
    MIN(p.unit_price) AS min_unit_price,
    MAX(p.unit_price) AS max_unit_price
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id;

-- 3. Order Status Breakdown (GROUP BY + COUNT)
SELECT
    status,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 1) AS pct_of_orders
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- 4. Monthly Sales Trend (Completed Orders)
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
    COUNT(o.order_id) AS completed_orders,
    SUM(o.quantity) AS units_sold,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS monthly_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY order_month ASC;

-- 5. Revenue & Units Sold by Product Category (INNER JOIN + GROUP BY)
SELECT
    p.category,
    COUNT(o.order_id) AS completed_orders,
    SUM(o.quantity) AS total_units_sold,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS category_revenue,
    ROUND(AVG(o.quantity * p.unit_price), 2) AS avg_order_value
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 6. Top 5 Customers by Total Spend
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.segment,
    COUNT(o.order_id) AS completed_orders,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS total_spend
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.customer_name, c.city, c.segment
ORDER BY total_spend DESC
LIMIT 5;

-- 7. Revenue by City and Customer Segment
SELECT
    c.city,
    c.segment,
    COUNT(DISTINCT c.customer_id) AS active_customers,
    COUNT(o.order_id) AS completed_orders,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS total_revenue
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN products p ON o.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.city, c.segment
ORDER BY total_revenue DESC;

-- 8. LEFT JOIN: Customers with Zero Completed Orders (Retention Opportunity)
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.segment,
    COUNT(o.order_id) AS total_orders_placed
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
   AND o.status = 'Completed'
GROUP BY c.customer_id, c.customer_name, c.city, c.segment
HAVING COUNT(o.order_id) = 0;

-- 9. Best-Selling Products by Revenue
SELECT
    p.product_name,
    p.category,
    SUM(o.quantity) AS units_sold,
    ROUND(SUM(o.quantity * p.unit_price), 2) AS product_revenue
FROM products p
INNER JOIN orders o ON p.product_id = o.product_id
WHERE o.status = 'Completed'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY product_revenue DESC;