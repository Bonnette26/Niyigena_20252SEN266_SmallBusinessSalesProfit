
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: JOIN Queries
-- =====================================================

-- 1. INNER JOIN: Sales with customers and users
SELECT
    s.sale_id,
    s.invoice_no,
    s.sale_date,
    c.customer_name,
    u.full_name AS cashier_name,
    s.status
FROM sales s
JOIN users u
    ON s.user_id = u.user_id
LEFT JOIN customers c
    ON s.customer_id = c.customer_id
ORDER BY s.sale_date;

-- 2. INNER JOIN: Sale details with products
SELECT
    s.invoice_no,
    p.stock_code,
    p.product_name,
    d.quantity,
    d.unit_price,
    d.quantity * d.unit_price AS line_total
FROM sale_details d
JOIN sales s
    ON d.sale_id = s.sale_id
JOIN products p
    ON d.product_id = p.product_id
ORDER BY s.invoice_no;

-- 3. LEFT JOIN: Suppliers and their products
SELECT
    sp.supplier_name,
    p.stock_code,
    p.product_name
FROM suppliers sp
LEFT JOIN products p
    ON sp.supplier_id = p.supplier_id;

-- 4. JOIN: Expenses with users
SELECT
    e.expense_id,
    e.category,
    e.amount,
    e.expense_date,
    u.full_name AS recorded_by
FROM expenses e
JOIN users u
    ON e.user_id = u.user_id;
