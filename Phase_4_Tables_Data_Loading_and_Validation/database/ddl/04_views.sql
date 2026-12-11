
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Course: INSY 8311
-- Project: Small Business Sales and Profit Tracking System
-- Phase IV: Views
-- PDB: I_20252SEN266_BONNETTE_SBS_DB

-- VIEW 1: Sales report joining customers, users and sales
CREATE OR REPLACE VIEW vw_sales_report AS
SELECT
    s.sale_id,
    s.invoice_no,
    s.sale_date,
    s.status,
    c.customer_name,
    u.full_name AS cashier_name
FROM sales s
LEFT JOIN customers c ON s.customer_id = c.customer_id
JOIN users u ON s.user_id = u.user_id;

-- VIEW 2: Sales summary grouped by status
CREATE OR REPLACE VIEW vw_sales_summary AS
SELECT
    status,
    COUNT(*) AS total_sales
FROM sales
GROUP BY status;

-- VIEW 3: Protected product view (read only)
CREATE OR REPLACE VIEW vw_products_readonly AS
SELECT
    product_id,
    stock_code,
    product_name,
    selling_price,
    purchase_cost,
    stock_quantity
FROM products
WITH READ ONLY;

-- VERIFY VIEWS
SELECT view_name
FROM user_views
WHERE view_name IN (
    'VW_SALES_REPORT',
    'VW_SALES_SUMMARY',
    'VW_PRODUCTS_READONLY'
)
ORDER BY view_name;
