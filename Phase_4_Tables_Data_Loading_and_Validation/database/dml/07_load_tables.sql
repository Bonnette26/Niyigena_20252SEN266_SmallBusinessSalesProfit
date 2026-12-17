-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: Load Final Tables
-- =====================================================

ALTER SESSION SET CONTAINER = I_20252SEN266_BONNETTE_SBS_DB;

-- 1. Load USERS (sample project data)
INSERT INTO users (username, password_hash, full_name, role, is_active)
SELECT 'cashier01', 'DEMO_HASH_NOT_FOR_LOGIN', 'Sample Cashier', 'CASHIER', 1
FROM dual
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'cashier01');

-- 2. Load SUPPLIERS (sample project data)
INSERT INTO suppliers (supplier_name, phone, email, address)
SELECT 'General Sample Supplier', '0000000000',
       'supplier@example.com', 'Kigali, Rwanda'
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM suppliers
    WHERE supplier_name = 'General Sample Supplier'
);

-- 3. Load PRODUCTS from staging
INSERT INTO products (
    supplier_id, stock_code, product_name,
    selling_price, purchase_cost, stock_quantity
)
SELECT
    (SELECT MIN(supplier_id) FROM suppliers),
    r.stock_code,
    MAX(r.description),
    ROUND(AVG(TO_NUMBER(r.price_text)), 2),
    ROUND(AVG(TO_NUMBER(r.price_text)) * 0.70, 2),
    0
FROM stg_retail_raw r
WHERE r.stock_code IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM products p WHERE p.stock_code = r.stock_code
  )
GROUP BY r.stock_code;

-- 4. Load CUSTOMERS from staging
INSERT INTO customers (customer_name, source_customer_ref, country)
SELECT 'Customer ' || r.customer_ref, r.customer_ref, MAX(r.country_text)
FROM stg_retail_raw r
WHERE r.customer_ref IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM customers c
      WHERE c.source_customer_ref = r.customer_ref
  )
GROUP BY r.customer_ref;

-- 5. Load SALES from staging (one row per invoice)
INSERT INTO sales (customer_id, user_id, invoice_no, sale_date, status)
SELECT
    MAX(c.customer_id),
    (SELECT MIN(user_id) FROM users WHERE username = 'cashier01'),
    r.invoice_no,
    MIN(TO_DATE(r.invoice_date_text, 'MM/DD/YYYY HH24:MI')),
    CASE WHEN r.invoice_no LIKE 'C%' THEN 'CANCELLED'
         ELSE 'COMPLETED' END
FROM stg_retail_raw r
LEFT JOIN customers c ON c.source_customer_ref = r.customer_ref
WHERE r.invoice_no IS NOT NULL
  AND NOT EXISTS (
      SELECT 1 FROM sales s WHERE s.invoice_no = r.invoice_no
  )
GROUP BY r.invoice_no;

-- 6. Load SALE_DETAILS while preserving repeated source lines.
-- ROW_NUMBER distinguishes repeated source rows with the same invoice,
-- stock code, quantity and price. Comparing the existing target count
-- makes this step re-runnable without adding the same line count again.
-- The source has no unique line ID; keep the staging data for traceability.
INSERT INTO sale_details (sale_id, product_id, quantity, unit_price, unit_cost)
SELECT
    s.sale_id,
    p.product_id,
    TO_NUMBER(r.quantity_text),
    TO_NUMBER(r.price_text),
    p.purchase_cost
FROM (
    SELECT
        st.invoice_no,
        st.stock_code,
        st.quantity_text,
        st.price_text,
        ROW_NUMBER() OVER (
            PARTITION BY st.invoice_no, st.stock_code,
                         st.quantity_text, st.price_text
            ORDER BY st.ROWID
        ) AS source_line_no
    FROM stg_retail_raw st
    WHERE TO_NUMBER(st.quantity_text) > 0
) r
JOIN sales s ON s.invoice_no = r.invoice_no
JOIN products p ON p.stock_code = r.stock_code
WHERE r.source_line_no > (
    SELECT COUNT(*)
    FROM sale_details d
    WHERE d.sale_id = s.sale_id
      AND d.product_id = p.product_id
      AND d.quantity = TO_NUMBER(r.quantity_text)
      AND d.unit_price = TO_NUMBER(r.price_text)
);

COMMIT;

-- 7. Verify loaded record counts
SELECT 'USERS' AS table_name, COUNT(*) AS total_rows FROM users
UNION ALL
SELECT 'SUPPLIERS', COUNT(*) FROM suppliers
UNION ALL
SELECT 'PRODUCTS', COUNT(*) FROM products
UNION ALL
SELECT 'CUSTOMERS', COUNT(*) FROM customers
UNION ALL
SELECT 'SALES', COUNT(*) FROM sales
UNION ALL
SELECT 'SALE_DETAILS', COUNT(*) FROM sale_details;
