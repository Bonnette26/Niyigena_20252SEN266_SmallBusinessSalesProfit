
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Function: FN_GET_PRODUCT_STOCK
-- Description: Returns the current stock of a product.
-- =====================================================

CREATE OR REPLACE FUNCTION fn_get_product_stock (
    p_product_id IN products.product_id%TYPE
)
RETURN NUMBER
IS
    v_stock products.stock_quantity%TYPE;
BEGIN
    SELECT stock_quantity
    INTO v_stock
    FROM products
    WHERE product_id = p_product_id;

    RETURN v_stock;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20052,
            'Product ID not found.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20053,
            'Unable to retrieve product stock: ' || SQLERRM
        );
END fn_get_product_stock;
/
