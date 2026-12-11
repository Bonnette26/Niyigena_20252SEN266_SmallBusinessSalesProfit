
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: VIEW QUERIES
-- =====================================================

-- 1. Display sales report
SELECT *
FROM vw_sales_report
ORDER BY sale_date;

-- 2. Display sales summary by status
SELECT *
FROM vw_sales_summary
ORDER BY status;

-- 3. Display products using read-only view
SELECT *
FROM vw_products_readonly
ORDER BY product_name;

-- 4. Count records in each view
SELECT 'VW_SALES_REPORT' AS view_name,
       COUNT(*) AS total_rows
FROM vw_sales_report
UNION ALL
SELECT 'VW_SALES_SUMMARY',
       COUNT(*)
FROM vw_sales_summary
UNION ALL
SELECT 'VW_PRODUCTS_READONLY',
       COUNT(*)
FROM vw_products_readonly;
