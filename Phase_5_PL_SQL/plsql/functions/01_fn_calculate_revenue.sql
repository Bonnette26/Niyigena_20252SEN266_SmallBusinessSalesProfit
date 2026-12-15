
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Function: FN_CALCULATE_REVENUE
-- Description: Calculates total revenue from completed sales.
-- =====================================================

CREATE OR REPLACE FUNCTION fn_calculate_revenue
RETURN NUMBER
IS
    v_total_revenue NUMBER(14,2);
BEGIN
    SELECT NVL(SUM(sd.quantity * sd.unit_price), 0)
    INTO v_total_revenue
    FROM sales s
    JOIN sale_details sd
        ON s.sale_id = sd.sale_id
    WHERE s.status = 'COMPLETED';

    RETURN v_total_revenue;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20050,
            'Unable to calculate revenue: ' || SQLERRM
        );
END fn_calculate_revenue;
/
