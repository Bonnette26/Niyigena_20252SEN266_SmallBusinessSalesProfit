-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Phase VI: Testing Queries

-- 1. Test weekday
SELECT fn_check_business_day(DATE '2026-12-14')
FROM dual;

-- 2. Test weekend
SELECT fn_check_business_day(DATE '2026-12-19')
FROM dual;

-- 3. View registered holidays
SELECT * FROM HOLIDAYS;

-- 4. Test holiday
SELECT fn_check_business_day(DATE '2026-12-19')
FROM dual;

-- 5. View audit records
SELECT audit_id, performed_by, table_name,
       action_type, action_date, result
FROM AUDIT_LOG
ORDER BY audit_id DESC;

-- 6. Test INSERT restriction
INSERT INTO PRODUCTS (
    supplier_id, stock_code, product_name,
    selling_price, purchase_cost, stock_quantity
)
VALUES (
    1, 'TEST-P6', 'Phase 6 Test Product',
    100, 70, 10
);

-- 7. Test UPDATE restriction
UPDATE PRODUCTS
SET selling_price = selling_price + 1
WHERE product_id = 264;

-- 8. Test DELETE restriction
DELETE FROM PRODUCTS
WHERE product_id = 265;

-- 9. SQL injection protection using bind variable
VARIABLE p_name VARCHAR2(100);
EXEC :p_name := q'[' OR '1'='1]';

SELECT COUNT(*)
FROM PRODUCTS
WHERE product_name = :p_name;

-- 10. SQL Trace
ALTER SESSION SET SQL_TRACE = TRUE;

SELECT COUNT(*) FROM PRODUCTS;
SELECT COUNT(*) FROM SALES;

ALTER SESSION SET SQL_TRACE = FALSE;