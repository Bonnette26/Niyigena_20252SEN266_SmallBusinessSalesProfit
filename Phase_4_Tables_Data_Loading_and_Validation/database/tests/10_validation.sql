
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: Final Data Validation
-- =====================================================

-- 1. Verify table record counts
SELECT 'USERS' AS table_name, COUNT(*) AS total_rows FROM users
UNION ALL
SELECT 'SUPPLIERS', COUNT(*) FROM suppliers
UNION ALL
SELECT 'CUSTOMERS', COUNT(*) FROM customers
UNION ALL
SELECT 'PRODUCTS', COUNT(*) FROM products
UNION ALL
SELECT 'SALES', COUNT(*) FROM sales
UNION ALL
SELECT 'SALE_DETAILS', COUNT(*) FROM sale_details
UNION ALL
SELECT 'EXPENSES', COUNT(*) FROM expenses
UNION ALL
SELECT 'AUDIT_LOG', COUNT(*) FROM audit_log;

-- 2. Check orphan records in SALE_DETAILS
SELECT COUNT(*) AS orphan_sale_details
FROM sale_details d
WHERE NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.sale_id = d.sale_id
)
OR NOT EXISTS (
    SELECT 1 FROM products p
    WHERE p.product_id = d.product_id
);

-- 3. Check invalid product values
SELECT COUNT(*) AS invalid_products
FROM products
WHERE selling_price < 0
   OR purchase_cost < 0
   OR stock_quantity < 0;

-- 4. Check invalid sale detail values
SELECT COUNT(*) AS invalid_sale_details
FROM sale_details
WHERE quantity <= 0
   OR unit_price < 0
   OR unit_cost < 0;

-- 5. Check duplicate invoice numbers
SELECT invoice_no, COUNT(*) AS duplicate_count
FROM sales
GROUP BY invoice_no
HAVING COUNT(*) > 1;

-- 6. Check constraints
SELECT status, validated, COUNT(*) AS total_constraints
FROM user_constraints
WHERE table_name IN (
    'SUPPLIERS', 'CUSTOMERS', 'USERS', 'PRODUCTS',
    'SALES', 'SALE_DETAILS', 'EXPENSES', 'AUDIT_LOG'
)
GROUP BY status, validated;

-- 7. Test reporting views
SELECT * FROM vw_sales_summary;

SELECT * FROM vw_sales_report
FETCH FIRST 5 ROWS ONLY;

SELECT * FROM vw_products_readonly
FETCH FIRST 5 ROWS ONLY;

-- 8. Calculate sample sales revenue
SELECT
    SUM(quantity * unit_price) AS total_sales_revenue
FROM sale_details;

-- 9. Calculate estimated gross profit
SELECT
    SUM(quantity * (unit_price - unit_cost)) AS estimated_gross_profit
FROM sale_details;
