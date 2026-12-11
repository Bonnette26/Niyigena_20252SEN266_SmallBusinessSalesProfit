
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Course: INSY 8311
-- Phase IV: EXECUTION PLANS
-- =====================================================

-- 1. Explain plan before using index
EXPLAIN PLAN SET STATEMENT_ID = 'BEFORE_INDEX'
FOR
SELECT *
FROM sales
WHERE status = 'COMPLETED'
AND sale_date >= DATE '2010-12-01';

SELECT *
FROM TABLE(
    DBMS_XPLAN.DISPLAY(
        NULL,
        'BEFORE_INDEX',
        'BASIC +PREDICATE'
    )
);

-- 2. Explain plan using indexed columns
EXPLAIN PLAN SET STATEMENT_ID = 'AFTER_INDEX'
FOR
SELECT *
FROM sales
WHERE status = 'COMPLETED'
AND sale_date >= DATE '2010-12-01';

SELECT *
FROM TABLE(
    DBMS_XPLAN.DISPLAY(
        NULL,
        'AFTER_INDEX',
        'BASIC +PREDICATE'
    )
);

-- 3. Verify indexes created in SBS_IDX
SELECT
    index_name,
    table_name,
    tablespace_name,
    status
FROM user_indexes
WHERE tablespace_name = 'SBS_IDX'
ORDER BY table_name, index_name;

-- 4. Verify index columns
SELECT
    index_name,
    table_name,
    column_name,
    column_position
FROM user_ind_columns
WHERE index_name IN (
    'IDX_SALES_DATE_STATUS',
    'IDX_CUSTOMERS_UPPER_NAME'
)
ORDER BY index_name, column_position;
