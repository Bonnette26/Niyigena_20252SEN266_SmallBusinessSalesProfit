-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Procedure: PR_ADD_PRODUCT
-- Description: Adds a new product to the PRODUCTS table.
-- =====================================================

CREATE OR REPLACE PROCEDURE pr_add_product (
    p_supplier_id    IN  products.supplier_id%TYPE,
    p_stock_code     IN  products.stock_code%TYPE,
    p_product_name   IN  products.product_name%TYPE,
    p_selling_price  IN  products.selling_price%TYPE,
    p_purchase_cost  IN  products.purchase_cost%TYPE,
    p_stock_quantity IN  products.stock_quantity%TYPE,
    p_product_id     OUT products.product_id%TYPE
)
IS
BEGIN
    IF p_selling_price IS NULL OR p_selling_price <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'Selling price must be greater than zero.'
        );
    END IF;

    IF p_purchase_cost IS NULL OR p_purchase_cost < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Purchase cost cannot be negative.'
        );
    END IF;

    IF p_stock_quantity IS NULL OR p_stock_quantity < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'Stock quantity cannot be negative.'
        );
    END IF;

    INSERT INTO products (
        supplier_id,
        stock_code,
        product_name,
        selling_price,
        purchase_cost,
        stock_quantity
    )
    VALUES (
        p_supplier_id,
        p_stock_code,
        p_product_name,
        p_selling_price,
        p_purchase_cost,
        p_stock_quantity
    )
    RETURNING product_id INTO p_product_id;

    DBMS_OUTPUT.PUT_LINE(
        'Product added successfully. ID: ' || p_product_id
    );

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20001, 'Stock code already exists.');

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20002, 'Invalid product data.');

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20003,
                'Unable to add product: ' || SQLERRM
            );
        END IF;
END pr_add_product;
/
