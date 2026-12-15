
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Function: FN_CALCULATE_PROFIT
-- Description: Calculates net profit from completed sales.
-- =====================================================

CREATE OR REPLACE FUNCTION fn_calculate_profit
RETURN NUMBER
IS
    v_revenue NUMBER(14,2);
    v_cost    NUMBER(14,2);
    v_expenses NUMBER(14,2);
BEGIN
    SELECT NVL(SUM(sd.quantity * sd.unit_price), 0),
           NVL(SUM(sd.quantity * sd.unit_cost), 0)
    INTO v_revenue, v_cost
    FROM sales s
    JOIN sale_details sd
        ON s.sale_id = sd.sale_id
    WHERE s.status = 'COMPLETED';

    SELECT NVL(SUM(amount), 0)
    INTO v_expenses
    FROM expenses;

    RETURN v_revenue - v_cost - v_expenses;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'Unable to calculate net profit: ' || SQLERRM
        );
END fn_calculate_profit;
/
