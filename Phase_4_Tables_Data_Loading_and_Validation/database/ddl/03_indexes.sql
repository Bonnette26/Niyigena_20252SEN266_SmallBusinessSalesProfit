
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Course: INSY 8311
-- Project: Small Business Sales and Profit Tracking System
-- Phase IV: Index Creation
-- PDB: I_20252SEN266_BONNETTE_SBS_DB

-- 1. Index foreign keys
CREATE INDEX idx_products_supplier_id
ON products(supplier_id)
TABLESPACE SBS_IDX;

CREATE INDEX idx_sales_customer_id
ON sales(customer_id)
TABLESPACE SBS_IDX;

CREATE INDEX idx_sales_user_id
ON sales(user_id)
TABLESPACE SBS_IDX;

CREATE INDEX idx_sale_details_sale_id
ON sale_details(sale_id)
TABLESPACE SBS_IDX;

CREATE INDEX idx_sale_details_product_id
ON sale_details(product_id)
TABLESPACE SBS_IDX;

CREATE INDEX idx_expenses_user_id
ON expenses(user_id)
TABLESPACE SBS_IDX;

CREATE INDEX idx_audit_log_user_id
ON audit_log(user_id)
TABLESPACE SBS_IDX;

-- 2. Composite index for date and status searches
CREATE INDEX idx_sales_date_status
ON sales(sale_date, status)
TABLESPACE SBS_IDX;

-- 3. Function-based index for case-insensitive customer searches
CREATE INDEX idx_customers_upper_name
ON customers(UPPER(customer_name))
TABLESPACE SBS_IDX;

-- 4. Verify created indexes
SELECT index_name, table_name, tablespace_name, status
FROM user_indexes
WHERE index_name LIKE 'IDX_%'
ORDER BY table_name, index_name;
