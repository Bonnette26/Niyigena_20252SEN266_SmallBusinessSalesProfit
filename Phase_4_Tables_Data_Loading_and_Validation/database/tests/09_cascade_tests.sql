
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: Referential Action Tests
-- =====================================================

-- TEST 1: ON DELETE CASCADE
-- Create a temporary sale and its detail.
-- Deleting the sale should delete its detail automatically.

INSERT INTO sales (
    customer_id, user_id, invoice_no, sale_date, status
)
VALUES (
    NULL, 1, 'TEST-CASCADE-001', SYSDATE, 'COMPLETED'
);

INSERT INTO sale_details (
    sale_id, product_id, quantity, unit_price, unit_cost
)
SELECT
    s.sale_id, p.product_id, 1,
    p.selling_price, p.purchase_cost
FROM sales s
CROSS JOIN (
    SELECT product_id, selling_price, purchase_cost
    FROM products
    WHERE ROWNUM = 1
) p
WHERE s.invoice_no = 'TEST-CASCADE-001';

-- Check detail before deleting sale
SELECT COUNT(*) AS details_before
FROM sale_details d
JOIN sales s ON s.sale_id = d.sale_id
WHERE s.invoice_no = 'TEST-CASCADE-001';

-- Delete parent sale
DELETE FROM sales
WHERE invoice_no = 'TEST-CASCADE-001';

-- Check that child detail was deleted automatically
SELECT COUNT(*) AS details_after
FROM sale_details d
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.sale_id = d.sale_id
);

ROLLBACK;


-- TEST 2: ON DELETE SET NULL
-- Create a temporary supplier and product.
-- Deleting the supplier should set supplier_id to NULL.

INSERT INTO suppliers (supplier_name)
VALUES ('TEMP TEST SUPPLIER');

INSERT INTO products (
    supplier_id, stock_code, product_name,
    selling_price, purchase_cost, stock_quantity
)
SELECT
    s.supplier_id, 'TEST-SETNULL-001',
    'Temporary Test Product', 10, 7, 0
FROM suppliers s
WHERE s.supplier_name = 'TEMP TEST SUPPLIER';

DELETE FROM suppliers
WHERE supplier_name = 'TEMP TEST SUPPLIER';

-- Check that supplier_id became NULL
SELECT stock_code, supplier_id
FROM products
WHERE stock_code = 'TEST-SETNULL-001';

ROLLBACK;


-- TEST 3: NO ACTION / RESTRICT
-- Attempting to delete a user referenced by sales
-- should fail with ORA-02292.

DELETE FROM users
WHERE user_id = 1;

-- Expected: ORA-02292 (child record found)

ROLLBACK;
