
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Procedure: PR_CANCEL_SALE
-- Description: Cancels a sale and restores all product stock.
-- =====================================================

CREATE OR REPLACE PROCEDURE pr_cancel_sale (
    p_sale_id IN sales.sale_id%TYPE
)
IS
    v_status sales.status%TYPE;

    CURSOR c_sale_details IS
        SELECT product_id, quantity
        FROM sale_details
        WHERE sale_id = p_sale_id
        FOR UPDATE;

BEGIN
    SAVEPOINT cancel_sale_start;

    SELECT status
    INTO v_status
    FROM sales
    WHERE sale_id = p_sale_id
    FOR UPDATE;

    IF v_status = 'CANCELLED' THEN
        RAISE_APPLICATION_ERROR(
            -20040,
            'This sale is already cancelled.'
        );
    END IF;

    IF v_status <> 'COMPLETED' THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Only completed sales can be cancelled.'
        );
    END IF;

    FOR rec IN c_sale_details LOOP

        UPDATE products
        SET stock_quantity = stock_quantity + rec.quantity
        WHERE product_id = rec.product_id;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20044,
                'Product not found while restoring stock.'
            );
        END IF;

    END LOOP;

    UPDATE sales
    SET status = 'CANCELLED'
    WHERE sale_id = p_sale_id;

    DBMS_OUTPUT.PUT_LINE(
        'Sale cancelled successfully. All product stocks restored.'
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO cancel_sale_start;
        RAISE_APPLICATION_ERROR(
            -20042,
            'Sale was not found.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO cancel_sale_start;

        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20043,
                'Unable to cancel sale: ' || SQLERRM
            );
        END IF;
END pr_cancel_sale;
/
