
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: Constraint Testing
-- =====================================================

-- 1. Test PRIMARY KEY constraint
-- Expected: ORA-00001 (duplicate primary key)

INSERT INTO suppliers (
    supplier_id, supplier_name
)
VALUES (
    1, 'Duplicate Supplier'
);

-- 2. Test UNIQUE constraint
-- Expected: ORA-00001 (duplicate username)

INSERT INTO users (
    username, password_hash, full_name, role, is_active
)
VALUES (
    'cashier01', 'TEST_HASH', 'Duplicate User', 'CASHIER', 1
);

-- 3. Test CHECK constraint
-- Expected: ORA-02290 (invalid selling price)

INSERT INTO products (
    supplier_id, stock_code, product_name,
    selling_price, purchase_cost, stock_quantity
)
VALUES (
    1, 'TEST-INVALID', 'Invalid Product', -10, 5, 0
);

-- 4. Test FOREIGN KEY constraint
-- Expected: ORA-02291 (parent key not found)

INSERT INTO sales (
    customer_id, user_id, invoice_no, sale_date, status
)
VALUES (
    NULL, 999999, 'TEST-FK-001', SYSDATE, 'COMPLETED'
);

-- 5. Display constraint status
SELECT constraint_name, constraint_type,
       status, validated
FROM user_constraints
WHERE table_name IN (
    'SUPPLIERS', 'CUSTOMERS', 'USERS', 'PRODUCTS',
    'SALES', 'SALE_DETAILS', 'EXPENSES', 'AUDIT_LOG'
)
ORDER BY table_name, constraint_type;
