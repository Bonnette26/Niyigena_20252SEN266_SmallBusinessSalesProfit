
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Course: INSY 8311
-- Project: Small Business Sales and Profit Tracking System
-- Phase IV: Data Cleaning
-- PDB: I_20252SEN266_BONNETTE_SBS_DB

-- 1. Remove leading and trailing spaces
UPDATE stg_retail_raw
SET invoice_no = TRIM(invoice_no),
    stock_code = TRIM(stock_code),
    description = TRIM(description),
    quantity_text = TRIM(quantity_text),
    invoice_date_text = TRIM(invoice_date_text),
    price_text = TRIM(price_text),
    customer_ref = TRIM(customer_ref),
    country_text = TRIM(country_text);

-- 2. Remove rows with missing essential values
DELETE FROM stg_retail_raw
WHERE invoice_no IS NULL
   OR stock_code IS NULL
   OR quantity_text IS NULL
   OR price_text IS NULL;

-- 3. Remove duplicate transaction rows
DELETE FROM stg_retail_raw a
WHERE ROWID > (
    SELECT MIN(ROWID)
    FROM stg_retail_raw b
    WHERE b.invoice_no = a.invoice_no
      AND b.stock_code = a.stock_code
      AND NVL(b.customer_ref, 'NO_CUSTOMER') =
          NVL(a.customer_ref, 'NO_CUSTOMER')
);

-- 4. Check remaining rows
SELECT COUNT(*) AS remaining_staging_rows
FROM stg_retail_raw;

-- 5. Check for missing essential values
SELECT COUNT(*) AS invalid_rows
FROM stg_retail_raw
WHERE invoice_no IS NULL
   OR stock_code IS NULL
   OR quantity_text IS NULL
   OR price_text IS NULL;

COMMIT;
