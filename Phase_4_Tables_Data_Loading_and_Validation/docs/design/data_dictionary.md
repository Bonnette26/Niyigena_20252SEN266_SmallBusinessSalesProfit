# DATA DICTIONARY
## Small Business Sales and Profit Tracking System Using Oracle PL/SQL

**Student:** NIYIGENA Bonnette  
**Student ID:** 20252SEN266  
**Group:** I  
**Database:** Oracle 26ai Free  
**Data Tablespace:** SBS_DATA

---

## 1. SUPPLIERS

**Purpose:** Stores information about product suppliers.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| supplier_id | NUMBER(10) | NOT NULL | PK | Unique supplier ID |
| supplier_name | VARCHAR2(100) | NOT NULL | | Supplier name |
| phone | VARCHAR2(20) | NULL | | Supplier phone |
| email | VARCHAR2(100) | NULL | | Supplier email |
| address | VARCHAR2(200) | NULL | | Supplier address |

## 2. CUSTOMERS

**Purpose:** Stores customer information.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| customer_id | NUMBER(10) | NOT NULL | PK | Unique customer ID |
| customer_name | VARCHAR2(100) | NOT NULL | | Customer name |
| source_customer_ref | VARCHAR2(30) | NULL | UNIQUE | Original dataset customer reference |
| phone | VARCHAR2(20) | NULL | | Customer phone |
| email | VARCHAR2(100) | NULL | | Customer email |
| country | VARCHAR2(100) | NULL | | Customer country |

## 3. USERS

**Purpose:** Stores system users and their access roles.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| user_id | NUMBER(10) | NOT NULL | PK | Unique user ID |
| username | VARCHAR2(50) | NOT NULL | UNIQUE | Login username |
| password_hash | VARCHAR2(255) | NOT NULL | | Hashed password |
| full_name | VARCHAR2(100) | NOT NULL | | User full name |
| role | VARCHAR2(20) | NOT NULL | CHECK | ADMIN, MANAGER, CASHIER |
| is_active | NUMBER(1) | NOT NULL | CHECK, DEFAULT 1 | 1 active, 0 inactive |

## 4. PRODUCTS

**Purpose:** Stores products, prices, stock and supplier information.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| product_id | NUMBER(10) | NOT NULL | PK | Unique product ID |
| supplier_id | NUMBER(10) | NULL | FK | Product supplier |
| stock_code | VARCHAR2(30) | NOT NULL | UNIQUE | Product stock code |
| product_name | VARCHAR2(150) | NOT NULL | | Product name |
| selling_price | NUMBER(12,2) | NOT NULL | CHECK >= 0 | Selling price |
| purchase_cost | NUMBER(12,2) | NOT NULL | CHECK >= 0 | Purchase cost |
| stock_quantity | NUMBER(10) | NOT NULL | CHECK >= 0, DEFAULT 0 | Available stock |

## 5. SALES

**Purpose:** Stores sales transactions and invoice information.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| sale_id | NUMBER(10) | NOT NULL | PK | Unique sale ID |
| customer_id | NUMBER(10) | NULL | FK | Customer who purchased |
| user_id | NUMBER(10) | NOT NULL | FK | User who recorded sale |
| invoice_no | VARCHAR2(30) | NOT NULL | UNIQUE | Invoice number |
| sale_date | DATE | NOT NULL | DEFAULT SYSDATE | Sale date |
| status | VARCHAR2(20) | NOT NULL | CHECK, DEFAULT 'COMPLETED' | Sale status |

## 6. SALE_DETAILS

**Purpose:** Stores products and quantities belonging to each sale.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| sale_detail_id | NUMBER(10) | NOT NULL | PK | Unique sale detail ID |
| sale_id | NUMBER(10) | NOT NULL | FK | Related sale |
| product_id | NUMBER(10) | NOT NULL | FK | Sold product |
| quantity | NUMBER(10) | NOT NULL | CHECK > 0 | Quantity sold |
| unit_price | NUMBER(12,2) | NOT NULL | CHECK >= 0 | Selling price per unit |
| unit_cost | NUMBER(12,2) | NOT NULL | CHECK >= 0 | Cost per unit |

## 7. EXPENSES

**Purpose:** Records business operating expenses.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| expense_id | NUMBER(10) | NOT NULL | PK | Unique expense ID |
| user_id | NUMBER(10) | NOT NULL | FK | User recording expense |
| category | VARCHAR2(50) | NOT NULL | | Expense category |
| amount | NUMBER(12,2) | NOT NULL | CHECK > 0 | Expense amount |
| expense_date | DATE | NOT NULL | DEFAULT SYSDATE | Expense date |
| description | VARCHAR2(255) | NULL | | Expense description |

## 8. AUDIT_LOG

**Purpose:** Keeps records of actions performed in the system.

| Column | Data Type | NULL? | Constraints | Description |
|---|---|---|---|---|
| audit_id | NUMBER(10) | NOT NULL | PK | Unique audit ID |
| user_id | NUMBER(10) | NULL | FK | User who performed action |
| table_name | VARCHAR2(50) | NOT NULL | | Affected table |
| action_type | VARCHAR2(20) | NOT NULL | CHECK | INSERT, UPDATE, DELETE |
| record_id | NUMBER(10) | NULL | | ID of affected record |
| action_date | DATE | NOT NULL | DEFAULT SYSDATE | Date of action |

---

## 9. RELATIONSHIPS AND REFERENTIAL ACTIONS

| Parent Table | Child Table | Foreign Key | Delete Rule | Reason |
|---|---|---|---|---|
| SUPPLIERS | PRODUCTS | supplier_id | ON DELETE SET NULL | Keep products when supplier is deleted |
| CUSTOMERS | SALES | customer_id | NO ACTION | Protect customer sales history |
| USERS | SALES | user_id | NO ACTION | Preserve sales responsibility |
| SALES | SALE_DETAILS | sale_id | ON DELETE CASCADE | Remove details when sale is deleted |
| PRODUCTS | SALE_DETAILS | product_id | NO ACTION | Preserve sales product history |
| USERS | EXPENSES | user_id | NO ACTION | Preserve expense responsibility |
| USERS | AUDIT_LOG | user_id | ON DELETE SET NULL | Preserve audit history |

---

## 10. NORMALIZATION AND DESIGN JUSTIFICATION

The database is designed to follow Third Normal Form (3NF).

- Each table has a primary key that uniquely identifies each record.
- Each column stores one atomic value, satisfying 1NF.
- Non-key attributes depend on the whole primary key, satisfying 2NF.
- Non-key attributes depend only on the primary key, avoiding transitive dependencies and supporting 3NF.
- Repeated supplier, customer, user, product and transaction information is separated into related tables.
- SALE_DETAILS resolves the many-to-many relationship between SALES and PRODUCTS.

## 11. DATA SOURCE AND LIMITATIONS

The project uses the UCI Online Retail dataset as its source for retail transaction information.

The original dataset contains customer references, invoices, product codes, quantities, unit prices, dates and countries.

The original dataset does not provide supplier details, user accounts, purchase costs, stock quantities or operating expenses. These fields are additional business-system data and must be supplied separately or identified as sample/project data. Actual net profit cannot be calculated from the original dataset alone without reliable cost and expense information.
