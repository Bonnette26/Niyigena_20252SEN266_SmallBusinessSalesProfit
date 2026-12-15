-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Phase VI: Simple Triggers

-- Trigger 1: Check INSERT operations
CREATE OR REPLACE TRIGGER trg_products_insert
BEFORE INSERT ON PRODUCTS
FOR EACH ROW
DECLARE
    v_result VARCHAR2(10);
BEGIN
    v_result := fn_check_business_day(SYSDATE);

    IF v_result = 'DENIED' THEN
        pr_log_audit('PRODUCTS', 'INSERT', 'DENIED', :NEW.product_id);
        RAISE_APPLICATION_ERROR(
            -20071,
            'INSERT denied: Employees cannot modify data on weekdays or holidays.'
        );
    ELSE
        pr_log_audit('PRODUCTS', 'INSERT', 'ALLOWED', :NEW.product_id);
    END IF;
END;
/

-- Trigger 2: Check UPDATE and DELETE operations
CREATE OR REPLACE TRIGGER trg_products_update_delete
BEFORE UPDATE OR DELETE ON PRODUCTS
FOR EACH ROW
DECLARE
    v_result VARCHAR2(10);
    v_operation VARCHAR2(20);
    v_record_id NUMBER;
BEGIN
    v_result := fn_check_business_day(SYSDATE);

    IF UPDATING THEN
        v_operation := 'UPDATE';
        v_record_id := :OLD.product_id;
    ELSE
        v_operation := 'DELETE';
        v_record_id := :OLD.product_id;
    END IF;

    IF v_result = 'DENIED' THEN
        pr_log_audit('PRODUCTS', v_operation, 'DENIED', v_record_id);
        RAISE_APPLICATION_ERROR(
            -20072,
            'Operation denied: Employees cannot modify data on weekdays or holidays.'
        );
    ELSE
        pr_log_audit('PRODUCTS', v_operation, 'ALLOWED', v_record_id);
    END IF;
END;
/