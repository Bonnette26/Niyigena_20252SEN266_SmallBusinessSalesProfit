
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Function: FN_VALIDATE_STOCK
-- Description: Checks whether sufficient stock is available.
-- =====================================================

CREATE OR REPLACE FUNCTION fn_validate_stock (
    p_product_id IN products.product_id%TYPE,
    p_quantity   IN NUMBER
)
RETURN NUMBER
IS
    v_stock products.stock_quantity%TYPE;
BEGIN
    IF p_product_id IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20058,
            'Product ID is required.'
        );
    END IF;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20055,
            'Quantity must be greater than zero.'
        );
    END IF;

    SELECT stock_quantity
    INTO v_stock
    FROM products
    WHERE product_id = p_product_id;

    IF v_stock >= p_quantity THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20056,
            'Product ID not found.'
        );

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20057,
                'Unable to validate stock: ' || SQLERRM
            );
        END IF;
END fn_validate_stock;
/
