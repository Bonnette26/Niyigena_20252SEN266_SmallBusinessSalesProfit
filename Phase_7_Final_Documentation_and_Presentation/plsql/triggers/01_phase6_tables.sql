-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Phase VI: Advanced Programming and Auditing
-- Purpose: Create HOLIDAYS and extend the existing AUDIT_LOG table.

CREATE TABLE HOLIDAYS (
    holiday_date DATE PRIMARY KEY,
    holiday_name VARCHAR2(100) NOT NULL
);

ALTER TABLE AUDIT_LOG ADD (
    performed_by VARCHAR2(128),
    result VARCHAR2(10)
);

ALTER TABLE AUDIT_LOG ADD CONSTRAINT chk_audit_result
CHECK (result IN ('ALLOWED', 'DENIED'));
