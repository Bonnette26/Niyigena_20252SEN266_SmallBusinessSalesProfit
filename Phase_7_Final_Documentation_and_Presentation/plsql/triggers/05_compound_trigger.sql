-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Phase VI: Compound Trigger

CREATE OR REPLACE TRIGGER trg_sales_compound
FOR INSERT OR UPDATE OR DELETE ON SALES
COMPOUND TRIGGER

    v_operation VARCHAR2(20);
    v_result VARCHAR2(10);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            v_operation := 'INSERT';
        ELSIF UPDATING THEN
            v_operation := 'UPDATE';
        ELSE
            v_operation := 'DELETE';
        END IF;

        v_result := fn_check_business_day(SYSDATE);

        IF v_result = 'DENIED' THEN
            pr_log_audit(
                'SALES',
                v_operation,
                'DENIED'
            );

            RAISE_APPLICATION_ERROR(
                -20073,
                'Operation denied: Weekdays and holidays are restricted.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        pr_log_audit(
            'SALES',
            v_operation,
            'ALLOWED'
        );
    END AFTER STATEMENT;

END trg_sales_compound;
/