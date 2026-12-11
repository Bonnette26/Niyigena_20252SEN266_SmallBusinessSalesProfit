
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: GROUP BY Queries
-- =====================================================

-- 1. Count sales by status
SELECT
    status,
    COUNT(*) AS total_sales
FROM sales
GROUP BY status;

-- 2. Total revenue by invoice
SELECT
    s.invoice_no,
    SUM(d.quantity * d.unit_price) AS invoice_revenue
FROM sales s
JOIN sale_details d
    ON s.sale_id = d.sale_id
GROUP BY s.invoice_no
ORDER BY invoice_revenue DESC;

-- 3. Best-selling products by quantity
SELECT
    p.stock_code,
    p.product_name,
    SUM(d.quantity) AS total_quantity_sold
FROM products p
JOIN sale_details d
    ON p.product_id = d.product_id
GROUP BY p.stock_code, p.product_name
ORDER BY total_quantity_sold DESC;

-- 4. Estimated gross profit by product
SELECT
    p.stock_code,
    p.product_name,
    SUM(d.quantity * (d.unit_price - d.unit_cost))
        AS estimated_gross_profit
FROM products p
JOIN sale_details d
    ON p.product_id = d.product_id
GROUP BY p.stock_code, p.product_name
ORDER BY estimated_gross_profit DESC;

-- 5. Total expenses by category
SELECT
    category,
    SUM(amount) AS total_expenses
FROM expenses
GROUP BY category
ORDER BY total_expenses DESC;
