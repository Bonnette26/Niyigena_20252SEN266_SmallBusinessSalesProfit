
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Course: INSY 8311
-- Project: Small Business Sales and Profit Tracking System
-- Phase IV: Staging Data
-- PDB: I_20252SEN266_BONNETTE_SBS_DB

-- Create staging table.
-- Raw source values are stored as text before cleaning.

CREATE TABLE stg_retail_raw (
    invoice_no       VARCHAR2(50),
    stock_code      VARCHAR2(50),
    description     VARCHAR2(255),
    quantity_text   VARCHAR2(50),
    invoice_date_text VARCHAR2(50),
    price_text      VARCHAR2(50),
    customer_ref    VARCHAR2(50),
    country_text    VARCHAR2(100)
)
TABLESPACE SBS_DATA;

-- Verify staging table
SELECT table_name
FROM user_tables
WHERE table_name = 'STG_RETAIL_RAW';
