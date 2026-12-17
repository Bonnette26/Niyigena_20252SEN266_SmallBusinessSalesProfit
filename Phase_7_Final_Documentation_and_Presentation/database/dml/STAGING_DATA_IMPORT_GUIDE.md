# Importing the UCI Online Retail Workbook into Oracle Staging

This guide documents a repeatable manual import path for the source workbook into the Oracle staging table. It describes the procedure; it does **not** claim that the full 541,909-row workbook has already been imported into the current operational database.

## 1. Source file and target table

Source workbook:

`data/raw/Online Retail.xlsx`

Original source columns:

1. InvoiceNo
2. StockCode
3. Description
4. Quantity
5. InvoiceDate
6. UnitPrice
7. CustomerID
8. Country

Oracle target table:

`STG_RETAIL_RAW`

The staging table is created by `dml/05_staging_load.sql`. Connect SQL Developer to the project PDB as an authorized schema owner before creating or importing into this table.

## 2. Prepare a CSV copy in Excel

1. Open `Online Retail.xlsx` in Microsoft Excel.
2. Confirm the first row contains the eight source column headings listed above.
3. Save a working copy as **CSV UTF-8 (Comma delimited)**. Keep the original XLSX file unchanged.
4. Ensure the InvoiceDate values are represented consistently as `MM/DD/YYYY HH:MI` in 24-hour time, for example `12/01/2010 08:26`. The staging table stores this value as text and the loading script later converts it using the matching Oracle date format.
5. Ensure UnitPrice uses a decimal point and no thousands separator. Do not include currency symbols.
6. Do not add extra columns or change the order of the eight source columns.

If Excel asks whether to keep the CSV format, choose the option to keep the CSV format.

## 3. Create the staging table

Run:

```sql
@dml/05_staging_load.sql
```

Confirm that the table exists:

```sql
SELECT table_name
FROM user_tables
WHERE table_name = 'STG_RETAIL_RAW';
```

The expected result is one row showing `STG_RETAIL_RAW`.

## 4. Import using Oracle SQL Developer

1. In SQL Developer, connect to the project PDB using the schema that owns `STG_RETAIL_RAW`.
2. Expand **Tables**, locate `STG_RETAIL_RAW`, right-click it, and choose **Import Data**. If your SQL Developer version shows a different menu arrangement, use its table import wizard for the existing table.
3. Browse to the CSV UTF-8 copy prepared in Step 2.
4. Select comma as the delimiter and double quote as the text qualifier, if prompted.
5. Confirm that the wizard is importing into the existing table `STG_RETAIL_RAW`; do not create a second table.
6. Map the source columns to the target columns in this exact order:

| CSV source column | Oracle staging column |
|---|---|
| InvoiceNo | INVOICE_NO |
| StockCode | STOCK_CODE |
| Description | DESCRIPTION |
| Quantity | QUANTITY_TEXT |
| InvoiceDate | INVOICE_DATE_TEXT |
| UnitPrice | PRICE_TEXT |
| CustomerID | CUSTOMER_REF |
| Country | COUNTRY_TEXT |

7. Ensure the first row is treated as column headings, not as a data record.
8. Review the preview for shifted columns, broken descriptions, date formatting, and decimal values.
9. Start the import and wait for SQL Developer to report its result. Save a screenshot of the import summary for project evidence.

All target columns are VARCHAR2, so the source values are initially stored as text. Conversion and validation happen in later processing steps.

## 5. Verify the staging import

Run these queries before cleaning:

```sql
SELECT COUNT(*) AS imported_rows
FROM stg_retail_raw;

SELECT *
FROM stg_retail_raw
FETCH FIRST 10 ROWS ONLY;

SELECT COUNT(*) AS rows_missing_required_values
FROM stg_retail_raw
WHERE invoice_no IS NULL
   OR stock_code IS NULL
   OR quantity_text IS NULL
   OR price_text IS NULL;
```

The original UCI workbook contains 541,909 records. If the intention is to import the complete source file, compare the imported row count with 541,909 before cleaning. A different count should be investigated; do not claim a full import until the counts have been reconciled. The import summary and SQL count should be retained as evidence.

## 6. Clean and load only after reviewing the staging data

After confirming the import and reviewing a backup/copy of the raw staging data, run:

```sql
@dml/06_clean.sql
```

This script trims values, deletes rows missing essential values, and removes rows matching its duplicate rule. **It modifies and commits staging data.** Review the duplicate rule before using it on important data: it treats rows with the same invoice number, stock code, and customer reference as duplicates, even if other values differ.

Then run:

```sql
@dml/07_load_tables.sql
```

Review the final row-count queries printed by that script and run the validation scripts in `tests/`.

## 7. Important interpretation notes

- The import procedure above is a documented method, not proof that the full workbook has been loaded in the current database.
- The current operational business tables may contain sample/test records. Report their actual counts separately from the raw staging row count.
- The loading script estimates purchase cost as 70% of average source selling price. This is a project assumption, not an actual supplier cost.
- The loading script initializes product stock quantities to zero.
- The final loading script loads only positive quantities into sale details; negative quantities/returns need a separately defined treatment if they are to be represented.
- The source dataset does not contain all operating expenses or verified purchase costs required for complete accounting profit.
- Take screenshots of the import summary, pre-clean row count, post-clean row count, and final validation results only after actually performing those steps.

## 8. Related scripts and documentation

- Staging table: `dml/05_staging_load.sql`
- Cleaning: `dml/06_clean.sql`
- Final-table loading: `dml/07_load_tables.sql`
- Dataset metadata: `../data/dataset_card.md`
- Normalization and data dictionary: `../docs/design/`
