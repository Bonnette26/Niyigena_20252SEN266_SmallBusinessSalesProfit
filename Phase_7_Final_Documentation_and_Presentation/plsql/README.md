# Phase V: PL/SQL Development

This folder contains the PL/SQL business logic for the Small Business Sales and Profit Tracking System.

## Contents

- `procedures/`: Five procedures for product management, stock updates, expense recording, sales recording, and sale cancellation.
- `functions/`: Five functions for revenue, profit, stock, sale totals, and stock validation.
- `packages/`: `pkg_sales_reporting`, including reporting functions and bulk sales processing.
- `analytics/`: SQL analytical queries using `RANK()`, `LAG()`, and `SUM() OVER()`.

## Tests

The test scripts are located in the project's `tests/` folder:

- `01_test_functions.sql`
- `02_test_procedures.sql`

## Screenshots

Phase V screenshots are stored in `screenshots/phase5/`.

## Execution Status

The SQL files and test scripts are included in this repository. Compilation and runtime verification remain pending until the Oracle database recovery issue is resolved. The screenshots document the earlier development work; they should not be interpreted as proof that the current copied scripts have been recompiled.

## Important

Connect to the correct project PDB and review each script before execution. Run the procedures and functions before compiling the package that depends on them. Use the test scripts only after the required database objects and sample data are available.
