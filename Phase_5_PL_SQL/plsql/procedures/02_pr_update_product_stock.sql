
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Procedure: PR_UPDATE_PRODUCT_STOCK
-- Description: Updates product stock quantity.
-- =====================================================

CREATE OR REPLACE PROCEDURE pr_update_product_stock (
    p_product_id IN products.product_id%TYPE,
    p_quantity_change IN NUMBER,
    p_new_stock OUT products.stock_quantity%TYPE
)
IS
    v_current_stock products.stock_quantity%TYPE;
BEGIN
    IF p_quantity_change = 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Stock change cannot be zero.');
    END IF;

    SELECT stock_quantity
    INTO v_current_stock
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    p_new_stock := v_current_stock + p_quantity_change;

    IF p_new_stock < 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Insufficient stock. Update rejected.');
    END IF;

    UPDATE products
    SET stock_quantity = p_new_stock
    WHERE product_id = p_product_id;

    DBMS_OUTPUT.PUT_LINE(
        'Stock updated successfully. New stock: ' || p_new_stock
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20012, 'Product ID not found.');

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20013, 'Invalid stock quantity.');

WHEN OTHERS THEN
    IF SQLCODE BETWEEN -20099 AND -20000 THEN
        RAISE;
    ELSE
        RAISE_APPLICATION_ERROR(
            -20014,
            'Unable to update stock: ' || SQLERRM
        );
        
    END IF;
END pr_update_product_stock;
/
