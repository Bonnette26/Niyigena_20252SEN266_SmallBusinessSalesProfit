
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Procedure: PR_RECORD_SALE
-- Description: Records a sale and updates product stock.
-- =====================================================

CREATE OR REPLACE PROCEDURE pr_record_sale (
    p_customer_id IN sales.customer_id%TYPE,
    p_user_id     IN sales.user_id%TYPE,
    p_invoice_no  IN sales.invoice_no%TYPE,
    p_product_id  IN sale_details.product_id%TYPE,
    p_quantity    IN sale_details.quantity%TYPE,
    p_sale_id     OUT sales.sale_id%TYPE
)
IS
    v_stock        products.stock_quantity%TYPE;
    v_unit_price   products.selling_price%TYPE;
    v_unit_cost    products.purchase_cost%TYPE;
BEGIN
    SAVEPOINT sale_start;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
    RAISE_APPLICATION_ERROR(
        -20030,
        'Sale quantity must be greater than zero.'
    );
END IF;

IF TRIM(p_invoice_no) IS NULL THEN
    RAISE_APPLICATION_ERROR(
        -20034,
        'Invoice number is required.'
    );
END IF;

    SELECT stock_quantity, selling_price, purchase_cost
    INTO v_stock, v_unit_price, v_unit_cost
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF v_stock < p_quantity THEN
        RAISE_APPLICATION_ERROR(-20031, 'Insufficient stock for this sale.');
    END IF;

    INSERT INTO sales (
        customer_id, user_id, invoice_no, sale_date, status
    )
    VALUES (
        p_customer_id, p_user_id, p_invoice_no, SYSDATE, 'COMPLETED'
    )
    RETURNING sale_id INTO p_sale_id;

    INSERT INTO sale_details (
        sale_id, product_id, quantity, unit_price, unit_cost
    )
    VALUES (
        p_sale_id, p_product_id, p_quantity, v_unit_price, v_unit_cost
    );

    UPDATE products
    SET stock_quantity = stock_quantity - p_quantity
    WHERE product_id = p_product_id;

    DBMS_OUTPUT.PUT_LINE('Sale recorded successfully. Sale ID: ' || p_sale_id);
    DBMS_OUTPUT.PUT_LINE('Remaining stock: ' || (v_stock - p_quantity));

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO sale_start;
        RAISE_APPLICATION_ERROR(-20032, 'Product was not found.');

    WHEN OTHERS THEN
        ROLLBACK TO sale_start;

        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20033,
                'Sale failed: ' || SQLERRM
            );
        END IF;
END pr_record_sale;
/
