-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Phase VI: Audit Logging Procedure

CREATE OR REPLACE PROCEDURE pr_log_audit (
    p_table_name  IN VARCHAR2,
    p_operation   IN VARCHAR2,
    p_result      IN VARCHAR2,
    p_record_id   IN NUMBER DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AUDIT_LOG (
        user_id,
        table_name,
        action_type,
        record_id,
        action_date,
        performed_by,
        result
    )
    VALUES (
        NULL,
        UPPER(p_table_name),
        UPPER(p_operation),
        p_record_id,
        SYSDATE,
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        UPPER(p_result)
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/