# PHASE V: PL/SQL DEVELOPMENT

## Project Information

- **Project:** Small Business Sales and Profit Tracking System
- **Student:** NIYIGENA Bonnette
- **Student ID:** 20252SEN266
- **Group:** I
- **Course:** INSY 8311 - Database Development with PL/SQL
- **Database:** Oracle Database 26ai Free
- **PDB:** I_20252SEN266_BONNETTE_SBS_DB

## 1. Introduction

Phase V develops the business logic of the Small Business Sales and Profit Tracking System using Oracle PL/SQL.

The implementation includes stored procedures, functions, a package, explicit cursors, bulk processing, exception handling, transaction management, and analytical SQL queries.

The code uses the actual tables and columns defined in Phase IV.

## 2. Stored Procedures

Five standalone procedures implement important business operations.

| Procedure | Business purpose |
|---|---|
| `pr_add_product` | Registers a product with supplier information, prices, and initial stock. |
| `pr_update_product_stock` | Updates product stock and prevents negative stock quantities. |
| `pr_record_expense` | Records business expenses and the responsible user. |
| `pr_record_sale` | Records a sale, creates its sale detail, and reduces product stock. |
| `pr_cancel_sale` | Cancels an eligible sale and restores the related product stock. |

### Parameter modes

The procedures demonstrate:
- `IN`: Supplies input values to a procedure.
- `OUT`: Returns generated identifiers or calculated values.
- `IN OUT`: Accepts and returns a value through the package procedure `display_sales_bulk`.

These parameter modes support communication between calling programs and stored procedures.

## 3. Stored Functions

Five standalone functions perform calculations and validation.

| Function | Business purpose |
|---|---|
| `fn_calculate_revenue` | Calculates revenue from completed sales. |
| `fn_calculate_profit` | Calculates net profit using revenue, cost of goods sold, and expenses. |
| `fn_get_product_stock` | Retrieves the stock quantity of a product. |
| `fn_calculate_sale_total` | Calculates the total amount of a completed sale. |
| `fn_validate_stock` | Checks whether a product has sufficient stock for a requested quantity. |

The functions use database values rather than fixed business amounts.

## 4. Package Design

The project implements `pkg_sales_reporting`.

### Public components

- `get_total_revenue`
- `get_net_profit`
- `get_sale_total`
- `get_product_stock`
- `display_sales_bulk`

### Private component

- `validate_product_id`

The private helper validates product identifiers inside the package body and is not exposed through the package specification.

The package groups related reporting operations and helps organize reusable business logic.

## 5. Explicit Cursor and Bulk Processing

The package procedure `display_sales_bulk` uses an explicit cursor named `c_sales`.

It demonstrates:
- Opening and closing an explicit cursor.
- Fetching records with `BULK COLLECT`.
- Processing records in batches using `LIMIT 100`.
- Displaying sales information using `DBMS_OUTPUT`.
- Returning the number of processed sales through an `IN OUT` parameter.

Bulk processing reduces repeated communication between the SQL and PL/SQL engines when processing multiple records.

## 6. Analytical SQL and Window Functions

Three analytical queries are implemented in the `analytics/` directory.

| File | Window function | Business question |
|---|---|---|
| `01_sales_ranking.sql` | `RANK()` | Which sales generate the highest revenue? |
| `02_sales_previous_comparison.sql` | `LAG()` | How does a sale compare with the previous sale? |
| `03_sales_running_total.sql` | `SUM() OVER()` | How does cumulative sales revenue grow over time? |

These queries help analyze sales performance and revenue trends.

## 7. Data Types and Robustness

The implementation uses `%TYPE` and `%ROWTYPE` where appropriate.

- `%TYPE` derives a variable or parameter data type from a table column.
- `%ROWTYPE` represents a complete database row.
- Anchored declarations reduce unnecessary repetition of column data types.

These features help make PL/SQL code easier to maintain when database column definitions change.

## 8. Avoiding Hardcoded Values

Business operations receive changing values through parameters.

Examples include:
- Product identifiers.
- Supplier identifiers.
- Customer identifiers.
- User identifiers.
- Product quantities.
- Selling prices and purchase costs.
- Expense amounts.

This makes the procedures and functions reusable with different business records.

## 9. Exception Handling

The procedures, functions, and package operations include exception handling.

The implementation handles errors such as:

| Exception or error | Purpose |
|---|---|
| `NO_DATA_FOUND` | Handles records that do not exist. |
| `DUP_VAL_ON_INDEX` | Handles duplicate unique values. |
| `VALUE_ERROR` | Handles invalid values or conversions. |
| `OTHERS` | Handles unexpected errors. |
| User-defined application errors | Handle business-rule violations such as insufficient stock or invalid quantities. |

Application errors use `RAISE_APPLICATION_ERROR` to communicate specific business problems.

## 10. Transaction Management

The project uses transaction-control techniques to protect business data.

- `SAVEPOINT` marks a point within a transaction.
- `ROLLBACK TO SAVEPOINT` reverses changes made after that point.
- `ROLLBACK` cancels uncommitted transaction changes.
- `COMMIT` should be controlled by the calling program after a successful business operation.

The sale procedure uses a savepoint and rollback handling to avoid leaving incomplete sale operations.

The procedure tests also include a rollback verification test that compares product stock before and after rollback.

Procedures do not automatically commit business transactions, allowing the caller to control the transaction.

## 11. Testing Strategy

The project contains two main test scripts:

- `tests/01_test_functions.sql`
- `tests/02_test_procedures.sql`

The tests cover:
1. Normal inputs.
2. Invalid inputs.
3. Boundary and edge cases.
4. Expected and actual result comparisons.
5. Package operations and bulk processing.
6. Transaction rollback verification.

The test scripts contain expected-result checks and error-handling tests.

**Execution status:** The SQL files have undergone static code review and editing. Oracle compilation and runtime test results are still pending because the database recovery issue must be resolved first. No successful Oracle execution is claimed in this documentation.

## 12. Naming Conventions

| Object | Convention | Example |
|---|---|---|
| Procedures | `pr_` | `pr_add_product` |
| Functions | `fn_` | `fn_calculate_revenue` |
| Packages | `pkg_` | `pkg_sales_reporting` |
| Cursors | `c_` | `c_sales` |
| Parameters | `p_` | `p_product_id` |
| Variables | `v_` | `v_current_stock` |

Consistent naming improves readability and makes database objects easier to identify.

## 13. Compilation Verification

After database recovery, the following checks must be completed:

- Compile all procedures and functions.
- Compile the package specification and body.
- Check compilation errors using `SHOW ERRORS`.
- Check object validity using `USER_OBJECTS`.
- Check compilation details using `USER_ERRORS`.
- Execute the test scripts and capture actual results.

Screenshots should show genuine Oracle output and the active PDB name.

## 14. Expected Deliverables

The Phase V directory contains:

- `plsql/README.md`
- `plsql/procedures/`
- `plsql/functions/`
- `plsql/packages/`
- `plsql/analytics/`
- `tests/`
- `screenshots/`

SQL scripts include project and student identification in their headers.

## 15. Conclusion

Phase V implements the main business logic and reporting operations of the Small Business Sales and Profit Tracking System.

It demonstrates Oracle PL/SQL procedures, functions, packages, parameter modes, explicit cursors, bulk processing, exception handling, transaction management, and analytical SQL.

The implementation builds on the database structure created in Phase IV. Final compilation and execution verification remain necessary after database recovery.
