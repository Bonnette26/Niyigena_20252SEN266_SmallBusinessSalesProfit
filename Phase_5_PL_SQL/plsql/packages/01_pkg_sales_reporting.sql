-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Package: PKG_SALES_REPORTING
-- Description: Sales reporting functions and bulk cursor.
-- =====================================================

CREATE OR REPLACE PACKAGE pkg_sales_reporting IS

    FUNCTION get_total_revenue RETURN NUMBER;

    FUNCTION get_net_profit RETURN NUMBER;

    FUNCTION get_sale_total (
        p_sale_id IN sales.sale_id%TYPE
    ) RETURN NUMBER;

    FUNCTION get_product_stock (
        p_product_id IN products.product_id%TYPE
    ) RETURN NUMBER;

    PROCEDURE display_sales_bulk (p_displayed_count IN OUT NUMBER);

END pkg_sales_reporting;
/

CREATE OR REPLACE PACKAGE BODY pkg_sales_reporting IS

    PROCEDURE validate_product_id (
        p_product_id IN products.product_id%TYPE
    )
    IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_count
        FROM products
        WHERE product_id = p_product_id;

        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20064,
                'Invalid product ID. Product does not exist.'
            );
        END IF;
    END validate_product_id;


    FUNCTION get_total_revenue RETURN NUMBER
    IS
    BEGIN
        RETURN fn_calculate_revenue();
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20060,
                'Unable to retrieve total revenue: ' || SQLERRM
            );
    END get_total_revenue;


    FUNCTION get_net_profit RETURN NUMBER
    IS
    BEGIN
        RETURN fn_calculate_profit();
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20061,
                'Unable to retrieve net profit: ' || SQLERRM
            );
    END get_net_profit;


    FUNCTION get_sale_total (
        p_sale_id IN sales.sale_id%TYPE
    ) RETURN NUMBER
    IS
    BEGIN
        RETURN fn_calculate_sale_total(p_sale_id);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20062,
                'Unable to retrieve sale total: ' || SQLERRM
            );
    END get_sale_total;


    FUNCTION get_product_stock (
        p_product_id IN products.product_id%TYPE
    ) RETURN NUMBER
    IS
    BEGIN
        validate_product_id(p_product_id);
        RETURN fn_get_product_stock(p_product_id);
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20063,
                'Unable to retrieve product stock: ' || SQLERRM
            );
    END get_product_stock;


    PROCEDURE display_sales_bulk (p_displayed_count IN OUT NUMBER)
    IS
        CURSOR c_sales IS
            SELECT sale_id, invoice_no, sale_date, status
            FROM sales
            ORDER BY sale_id;

        TYPE t_sales_tab IS TABLE OF c_sales%ROWTYPE;
        v_sales t_sales_tab;

    BEGIN
        IF p_displayed_count IS NULL THEN
            p_displayed_count := 0;
        END IF;

        OPEN c_sales;

        LOOP
            FETCH c_sales
            BULK COLLECT INTO v_sales
            LIMIT 100;

            EXIT WHEN v_sales.COUNT = 0;

            p_displayed_count := p_displayed_count + v_sales.COUNT;

            FOR i IN 1 .. v_sales.COUNT LOOP
                DBMS_OUTPUT.PUT_LINE(
                    'Sale ID: ' || v_sales(i).sale_id ||
                    ' | Invoice: ' || v_sales(i).invoice_no ||
                    ' | Date: ' ||
                    TO_CHAR(v_sales(i).sale_date, 'YYYY-MM-DD') ||
                    ' | Status: ' || v_sales(i).status
                );
            END LOOP;
        END LOOP;

        CLOSE c_sales;

    EXCEPTION
        WHEN OTHERS THEN
            IF c_sales%ISOPEN THEN
                CLOSE c_sales;
            END IF;

            RAISE_APPLICATION_ERROR(
                -20065,
                'Unable to display sales using bulk processing: ' || SQLERRM
            );
    END display_sales_bulk;

END pkg_sales_reporting;
/


