# Phase IV – Tables, Data Loading and Validation

Project: Small Business Sales and Profit Tracking System
Student: NIYIGENA Bonnette
Student ID: 20252SEN266
Group: I
Course: INSY 8311
PDB: I_20252SEN266_BONNETTE_SBS_DB

## Objective

This phase creates the relational database structure, loads staging data, cleans records, populates final tables, and validates database integrity.

## Database Scripts

### DDL
1. `ddl/01_create_tables.sql` – Creates project tables.
2. `ddl/02_constraints.sql` – Defines integrity constraints.
3. `ddl/03_indexes.sql` – Creates indexes.
4. `ddl/04_views.sql` – Creates database views.

### DML
5. `dml/05_staging_load.sql` – Creates the raw staging table.
6. `dml/06_clean.sql` – Trims values and removes invalid and duplicate staging records.
7. `dml/07_load_tables.sql` – Loads sample and cleaned data into final tables.

### Tests
8. `tests/08_constraint_tests.sql` – Tests constraints.
9. `tests/09_cascade_tests.sql` – Tests referential actions.
10. `tests/10_validation.sql` – Validates tables and database objects.

## Queries

The `queries/phase4/` folder contains examples of:
- Joins
- GROUP BY and aggregation
- Subqueries
- View queries
- Execution plans

## Execution Notes

- Connect to the Oracle database using an authorized account.
- Ensure the session is connected to `I_20252SEN266_BONNETTE_SBS_DB`.
- Create tables before applying constraints, indexes, and views.
- Create the staging table before loading or cleaning staging data.
- Load the source data into the staging table before running the cleaning script.
- Run the final loading script after staging data has been cleaned.
- Run validation scripts after loading.
- Review each script before execution. Some scripts modify or delete data and include COMMIT statements.
- The final loading script includes sample project records.

## Design and Evidence

- `docs/design/data_dictionary.md` – Documents the database fields.
- `docs/design/ERD.drawio` – Editable ERD.
- `docs/design/phase4_erd.png` – ERD image.
- `screenshots/phase4/` – Evidence of table creation, constraints, data loading, and validation.

## Important Data Note

The Online Retail source data is processed through a staging table. The operational project schema contains business entities such as PRODUCTS, SALES, SALE_DETAILS, CUSTOMERS, SUPPLIERS, and USERS.
