
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: SUBQUERIES
-- =====================================================

-- 1. Products with selling price above average
SELECT
    stock_code,
    product_name,
    selling_price
FROM products
WHERE selling_price > (
    SELECT AVG(selling_price)
    FROM products
);

-- 2. Customers who have made sales
SELECT
    customer_id,
    customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);

-- 3. Products that have never been sold
SELECT
    product_id,
    stock_code,
    product_name
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM sale_details d
    WHERE d.product_id = p.product_id
);

-- 4. Sales with revenue above average invoice revenue
SELECT
    s.invoice_no,
    SUM(d.quantity * d.unit_price) AS invoice_revenue
FROM sales s
JOIN sale_details d
    ON s.sale_id = d.sale_id
GROUP BY s.invoice_no
HAVING SUM(d.quantity * d.unit_price) > (
    SELECT AVG(invoice_total)
    FROM (
        SELECT SUM(quantity * unit_price) AS invoice_total
        FROM sale_details
        GROUP BY sale_id
    )
);

-- 5. Expenses above average expense amount
SELECT
    expense_id,
    category,
    amount
FROM expenses
WHERE amount > (
    SELECT AVG(amount)
    FROM expenses
);
