# Phase IV – Data Loading Verification

**Project:** Small Business Sales and Profit Tracking System  
**Student:** NIYIGENA Bonnette  
**Student ID:** 20252SEN266  
**Group:** I  
**Course:** INSY 8311  
**PDB:** `I_20252SEN266_BONNETTE_SBS_DB`  
**Verification date:** 17 December 2026

## 1. Purpose

This document records the checks performed in Oracle SQL Developer on the staging and operational tables during Phase IV. It records the database state observed during verification; it does not claim that the complete source dataset was imported or that the loading script was executed successfully.

## 2. Row counts observed

| Table | Rows observed | Additional check |
|---|---:|---|
| `STG_RETAIL_RAW` | 500 | Staging rows |
| `USERS` | 1 | — |
| `SUPPLIERS` | 2 | — |
| `PRODUCTS` | 341 | 341 distinct stock codes |
| `CUSTOMERS` | 31 | 31 distinct source customer references |
| `SALES` | 49 | — |
| `SALE_DETAILS` | 502 | — |

These are the counts returned by the user's SQL Developer queries during this verification session.

## 3. Duplicate checks

### Possible invoice/product/customer combinations

The staging check found two combinations occurring twice:

| Invoice | Stock code | Customer reference | Count |
|---|---|---|---:|
| 536409 | 90199C | 17908 | 2 |
| 536381 | 71270 | 15311 | 2 |

Inspection showed that each pair had different quantities (1 and 3), while the displayed unit prices matched. These are distinct source lines and were not treated as rows to delete.

### Exact repeated rows

A grouping check across invoice, stock code, quantity, price, customer reference, and related descriptive fields returned no rows. No automatic duplicate deletion was performed based on the two possible-duplicate combinations.

### Existing sale-detail combinations

A grouping check of `SALE_DETAILS` by sale, product, quantity, and unit price returned no repeated combinations.

## 4. Invoice number 0

The staging table contained two rows with invoice number `0`:

- Stock code `D`, quantity `-1`, description `Discount`.
- Stock code `16098`, quantity `12`, description `INFLATABLE POLITICAL GLOBE`.

The invoice number `0` was treated as a special/invalid invoice identifier for the operational sales load. The local working copy of `07_load_tables.sql` was edited to exclude `TRIM(invoice_no) = '0'` from both the sales and sale-detail loading logic. The original staging rows are retained for traceability.

**Important:** The edited local script was not executed as part of this verification session. Therefore, this document does not claim that the exclusion has been applied by a successful database load.

## 5. Missing-record checks

- Missing invoices query: **0**.
- Candidate sale-detail rows from the read-only preview query: **0**.

The preview query result of zero means that, under the tested matching logic, it found no additional positive-quantity sale-detail rows to insert into the current target table. It is not proof that every source transaction line has been represented correctly.

## 6. Constraints reviewed

The following constraints and indexes were inspected:

- `SALES` has a primary key, a unique constraint on `INVOICE_NO`, foreign keys to users and customers, and a check constraint on status.
- `SALE_DETAILS` has a primary key on `SALE_DETAIL_ID`, foreign keys to sales and products, and check constraints requiring positive quantity and non-negative unit price and unit cost.
- The indexes on `SALE_ID` and `PRODUCT_ID` in `SALE_DETAILS` are non-unique; the primary-key index is unique.

## 7. Execution and commit status

The counts above describe the database state observed during the checks. The complete `07_load_tables.sql` script was **not run** during this verification session, and no new commit was issued for that script. The database row counts remained at the observed values while the read-only checks were performed.

Do not interpret this report as proof that the latest local script has passed a full execution test. Before running it, review the complete local script and test it in a controlled way. In particular, the source dataset has no guaranteed unique transaction-line identifier, so repeated-line matching based on available columns and `ROWID` has limitations.

## 8. Dataset limitation

The staging table contained **500 rows** at the time of verification. The referenced UCI Online Retail source dataset contains 541,909 records. The full source dataset was not demonstrated to be imported into this Oracle staging table during this verification. Operational table counts therefore describe the current project database, not a complete import of all 541,909 source records.

The purchase cost used by the project is an assumption (70% of average selling price), not a verified supplier purchase cost. Profit measures based on that value should be described as estimates.

## 9. Conclusion

Phase IV verification checks were completed for the current staging and operational table state, duplicate patterns, invoice `0`, key constraints, and missing-invoice counts. The observed values are documented above. Full loading-script execution and end-to-end validation remain separate tasks and must not be claimed as completed until actually performed and evidenced.
