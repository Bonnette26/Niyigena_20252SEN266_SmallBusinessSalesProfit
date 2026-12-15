-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Phase VI: Business Day and Holiday Validation

CREATE OR REPLACE FUNCTION fn_check_business_day (
    p_check_date IN DATE DEFAULT SYSDATE
)
RETURN VARCHAR2
IS
    v_day VARCHAR2(3);
    v_holiday_count NUMBER;
BEGIN
    IF p_check_date IS NULL THEN
        RAISE_APPLICATION_ERROR(-20070, 'Date cannot be NULL.');
    END IF;

    v_day := TO_CHAR(
        p_check_date,
        'DY',
        'NLS_DATE_LANGUAGE=ENGLISH'
    );

    IF v_day IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 'DENIED';
    END IF;

    SELECT COUNT(*)
    INTO v_holiday_count
    FROM HOLIDAYS
    WHERE holiday_date >= TRUNC(p_check_date)
      AND holiday_date < TRUNC(p_check_date) + 1;

    IF v_holiday_count > 0 THEN
        RETURN 'DENIED';
    END IF;

    RETURN 'ALLOWED';

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/