-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Task: 02 - Constraints
-- Database: Oracle 26ai Free
-- =====================================================

-- 1. UNIQUE constraints

ALTER TABLE CUSTOMERS
ADD CONSTRAINT uq_customers_source_ref
UNIQUE (source_customer_ref);

ALTER TABLE USERS
ADD CONSTRAINT uq_users_username
UNIQUE (username);

ALTER TABLE PRODUCTS
ADD CONSTRAINT uq_products_stock_code
UNIQUE (stock_code);

ALTER TABLE SALES
ADD CONSTRAINT uq_sales_invoice_no
UNIQUE (invoice_no);


-- 2. CHECK constraints

ALTER TABLE USERS
ADD CONSTRAINT ck_users_role
CHECK (role IN ('ADMIN', 'MANAGER', 'CASHIER'));

ALTER TABLE USERS
ADD CONSTRAINT ck_users_is_active
CHECK (is_active IN (0, 1));

ALTER TABLE PRODUCTS
ADD CONSTRAINT ck_products_selling_price
CHECK (selling_price >= 0);

ALTER TABLE PRODUCTS
ADD CONSTRAINT ck_products_purchase_cost
CHECK (purchase_cost >= 0);

ALTER TABLE PRODUCTS
ADD CONSTRAINT ck_products_stock_quantity
CHECK (stock_quantity >= 0);

ALTER TABLE SALES
ADD CONSTRAINT ck_sales_status
CHECK (status IN ('COMPLETED', 'PENDING', 'CANCELLED'));

ALTER TABLE SALE_DETAILS
ADD CONSTRAINT ck_sale_details_quantity
CHECK (quantity > 0);

ALTER TABLE SALE_DETAILS
ADD CONSTRAINT ck_sale_details_unit_price
CHECK (unit_price >= 0);

ALTER TABLE SALE_DETAILS
ADD CONSTRAINT ck_sale_details_unit_cost
CHECK (unit_cost >= 0);

ALTER TABLE EXPENSES
ADD CONSTRAINT ck_expenses_amount
CHECK (amount > 0);

ALTER TABLE AUDIT_LOG
ADD CONSTRAINT ck_audit_log_action_type
CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'));


-- 3. FOREIGN KEY constraints and delete rules

-- Supplier deletion keeps products and sets supplier_id to NULL.
ALTER TABLE PRODUCTS
ADD CONSTRAINT fk_products_suppliers
FOREIGN KEY (supplier_id)
REFERENCES SUPPLIERS (supplier_id)
ON DELETE SET NULL;

-- Customer deletion is restricted when sales reference that customer.
-- Oracle default behavior is NO ACTION.
ALTER TABLE SALES
ADD CONSTRAINT fk_sales_customers
FOREIGN KEY (customer_id)
REFERENCES CUSTOMERS (customer_id);

-- A user with recorded sales cannot be deleted.
ALTER TABLE SALES
ADD CONSTRAINT fk_sales_users
FOREIGN KEY (user_id)
REFERENCES USERS (user_id);

-- Deleting a sale automatically deletes its sale details.
ALTER TABLE SALE_DETAILS
ADD CONSTRAINT fk_sale_details_sales
FOREIGN KEY (sale_id)
REFERENCES SALES (sale_id)
ON DELETE CASCADE;

-- A product referenced by sale details cannot be deleted.
ALTER TABLE SALE_DETAILS
ADD CONSTRAINT fk_sale_details_products
FOREIGN KEY (product_id)
REFERENCES PRODUCTS (product_id);

-- A user with recorded expenses cannot be deleted.
ALTER TABLE EXPENSES
ADD CONSTRAINT fk_expenses_users
FOREIGN KEY (user_id)
REFERENCES USERS (user_id);

-- User deletion keeps audit history and sets user_id to NULL.
ALTER TABLE AUDIT_LOG
ADD CONSTRAINT fk_audit_log_users
FOREIGN KEY (user_id)
REFERENCES USERS (user_id)
ON DELETE SET NULL;


-- 4. Verify all constraints

SELECT
    table_name,
    constraint_name,
    constraint_type,
    status,
    validated,
    delete_rule
FROM user_constraints
WHERE table_name IN (
    'SUPPLIERS', 'CUSTOMERS', 'USERS', 'PRODUCTS',
    'SALES', 'SALE_DETAILS', 'EXPENSES', 'AUDIT_LOG'
)
ORDER BY table_name, constraint_type, constraint_name;
