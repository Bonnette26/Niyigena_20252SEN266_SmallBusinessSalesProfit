
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Function: FN_CALCULATE_SALE_TOTAL
-- Description: Calculates the total value of one sale.
-- =====================================================

CREATE OR REPLACE FUNCTION fn_calculate_sale_total (
    p_sale_id IN sales.sale_id%TYPE
)
RETURN NUMBER
IS
    v_total NUMBER(14,2);
BEGIN
    SELECT NVL(SUM(sd.quantity * sd.unit_price), 0)
    INTO v_total
    FROM sales s
    JOIN sale_details sd
        ON s.sale_id = sd.sale_id
    WHERE s.sale_id = p_sale_id
      AND s.status = 'COMPLETED';

    RETURN v_total;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20054,
            'Unable to calculate sale total: ' || SQLERRM
        );
END fn_calculate_sale_total;
/
