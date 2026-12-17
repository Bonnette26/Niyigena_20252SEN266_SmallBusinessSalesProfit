-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Course: INSY 8311
-- Phase IV: Data Cleaning
-- PDB: I_20252SEN266_BONNETTE_SBS_DB
-- =====================================================

-- 1. Remove leading and trailing spaces.
UPDATE stg_retail_raw
SET invoice_no = TRIM(invoice_no),
    stock_code = TRIM(stock_code),
    description = TRIM(description),
    quantity_text = TRIM(quantity_text),
    invoice_date_text = TRIM(invoice_date_text),
    price_text = TRIM(price_text),
    customer_ref = TRIM(customer_ref),
    country_text = TRIM(country_text);

-- 2. Remove rows with missing essential values.
-- Review the rejected-row count before running this DELETE on the
-- only copy of the imported source data.
DELETE FROM stg_retail_raw
WHERE invoice_no IS NULL
   OR stock_code IS NULL
   OR quantity_text IS NULL
   OR price_text IS NULL;

-- 3. Report possible duplicate invoice/product/customer combinations.
-- Do NOT delete these rows automatically. The same product can appear
-- more than once on an invoice, and quantities/prices may differ.
SELECT
    invoice_no,
    stock_code,
    customer_ref,
    COUNT(*) AS row_count,
    COUNT(DISTINCT quantity_text) AS quantity_variants,
    COUNT(DISTINCT price_text) AS price_variants
FROM stg_retail_raw
GROUP BY invoice_no, stock_code, customer_ref
HAVING COUNT(*) > 1
ORDER BY invoice_no, stock_code;

-- 4. Report exact repeated source rows for manual review.
-- Identical-looking rows are reported, not automatically removed,
-- because the source does not provide a unique transaction-line ID.
SELECT
    invoice_no,
    stock_code,
    description,
    quantity_text,
    invoice_date_text,
    price_text,
    customer_ref,
    country_text,
    COUNT(*) AS repeated_count
FROM stg_retail_raw
GROUP BY
    invoice_no, stock_code, description, quantity_text,
    invoice_date_text, price_text, customer_ref, country_text
HAVING COUNT(*) > 1
ORDER BY invoice_no, stock_code;

-- 5. Check remaining rows.
SELECT COUNT(*) AS remaining_staging_rows
FROM stg_retail_raw;

-- 6. Check for missing essential values.
SELECT COUNT(*) AS invalid_rows
FROM stg_retail_raw
WHERE invoice_no IS NULL
   OR stock_code IS NULL
   OR quantity_text IS NULL
   OR price_text IS NULL;

COMMIT;
