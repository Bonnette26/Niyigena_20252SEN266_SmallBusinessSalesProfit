
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Task: Phase 5 - Function Tests
-- =====================================================

SET SERVEROUTPUT ON;

-- TEST 1: Calculate Revenue - Expected vs Actual
DECLARE
    v_expected NUMBER(14,2);
    v_actual   NUMBER(14,2);
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 1: CALCULATE REVENUE');

    SELECT NVL(SUM(sd.quantity * sd.unit_price), 0)
    INTO v_expected
    FROM sales s
    JOIN sale_details sd ON s.sale_id = sd.sale_id
    WHERE s.status = 'COMPLETED';

    v_actual := fn_calculate_revenue();

    DBMS_OUTPUT.PUT_LINE('Expected Revenue: ' || v_expected);
    DBMS_OUTPUT.PUT_LINE('Actual Revenue: ' || v_actual);

    IF v_expected = v_actual THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Revenue matches expected value.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('FAIL: Revenue does not match.');
    END IF;
END;
/

-- TEST 2: Calculate Profit - Expected vs Actual
DECLARE
    v_expected NUMBER(14,2);
    v_actual   NUMBER(14,2);
    v_revenue  NUMBER(14,2);
    v_cost     NUMBER(14,2);
    v_expenses NUMBER(14,2);
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 2: CALCULATE PROFIT');

    SELECT NVL(SUM(sd.quantity * sd.unit_price), 0),
           NVL(SUM(sd.quantity * sd.unit_cost), 0)
    INTO v_revenue, v_cost
    FROM sales s
    JOIN sale_details sd ON s.sale_id = sd.sale_id
    WHERE s.status = 'COMPLETED';

    SELECT NVL(SUM(amount), 0)
    INTO v_expenses
    FROM expenses;

    v_expected := v_revenue - v_cost - v_expenses;
    v_actual := fn_calculate_profit();

    DBMS_OUTPUT.PUT_LINE('Expected Net Profit: ' || v_expected);
    DBMS_OUTPUT.PUT_LINE('Actual Net Profit: ' || v_actual);

    IF v_expected = v_actual THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Net profit matches expected value.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('FAIL: Net profit does not match.');
    END IF;
END;
/
-- TEST 3: Get Product Stock
DECLARE
    v_product_id products.product_id%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 3: GET PRODUCT STOCK');

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products;

    IF v_product_id IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE(
            'Product ID: ' || v_product_id
        );

        DBMS_OUTPUT.PUT_LINE(
            'Available Stock: ' ||
            fn_get_product_stock(v_product_id)
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No products available.');
    END IF;
END;
/

-- TEST 4: Calculate Sale Total
DECLARE
    v_sale_id sales.sale_id%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 4: CALCULATE SALE TOTAL');

    SELECT MIN(sale_id)
    INTO v_sale_id
    FROM sales
    WHERE status = 'COMPLETED';

    IF v_sale_id IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE(
            'Sale ID: ' || v_sale_id
        );

        DBMS_OUTPUT.PUT_LINE(
            'Sale Total: ' ||
            fn_calculate_sale_total(v_sale_id)
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No completed sales.');
    END IF;
END;
/

-- TEST 5: Validate Stock - Valid Quantity
DECLARE
    v_product_id products.product_id%TYPE;
    v_result NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 5: VALIDATE STOCK');

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products;

    IF v_product_id IS NOT NULL THEN
        v_result := fn_validate_stock(v_product_id, 1);

        DBMS_OUTPUT.PUT_LINE(
            'Stock validation result: ' || v_result
        );

        DBMS_OUTPUT.PUT_LINE(
            '1 = Sufficient stock; 0 = Insufficient stock.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No products available.');
    END IF;
END;
/

-- TEST 6: Validate Stock - Invalid Quantity
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 6: INVALID QUANTITY');

    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Result: ' || fn_validate_stock(1, 0)
        );

        DBMS_OUTPUT.PUT_LINE('FAIL: Invalid quantity was accepted.');

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20055 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: Zero quantity was rejected.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'UNEXPECTED ERROR: ' || SQLERRM
                );
            END IF;
    END;
END;
/

-- TEST 7: Validate Stock - Invalid Product ID
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 7: INVALID PRODUCT ID');

    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Result: ' || fn_validate_stock(-999, 1)
        );

        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Invalid product ID was accepted.'
        );

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20056 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: Invalid product ID was rejected.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'UNEXPECTED ERROR: ' || SQLERRM
                );
            END IF;
    END;
END;
/
-- TEST 8: Validate Stock - NULL Product ID
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 8: NULL PRODUCT ID');

    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Result: ' || fn_validate_stock(NULL, 1)
        );

        DBMS_OUTPUT.PUT_LINE(
            'FAIL: NULL product ID was accepted.'
        );

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20058 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: NULL product ID was rejected.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'UNEXPECTED ERROR: ' || SQLERRM
                );
            END IF;
    END;
END;
/
-- TEST 9: Validate Stock - Negative Quantity
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 9: NEGATIVE QUANTITY');

    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Result: ' || fn_validate_stock(1, -5)
        );

        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Negative quantity was accepted.'
        );

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20055 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: Negative quantity was rejected.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'UNEXPECTED ERROR: ' || SQLERRM
                );
            END IF;
    END;
END;
/
-- TEST 10: Validate Stock - NULL Quantity
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 10: NULL QUANTITY');

    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Result: ' || fn_validate_stock(1, NULL)
        );

        DBMS_OUTPUT.PUT_LINE(
            'FAIL: NULL quantity was accepted.'
        );

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20055 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: NULL quantity was rejected.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'UNEXPECTED ERROR: ' || SQLERRM
                );
            END IF;
    END;
END;
/
-- TEST 11: Validate Stock - Insufficient Stock
DECLARE
    v_product_id products.product_id%TYPE;
    v_stock products.stock_quantity%TYPE;
    v_result NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 11: INSUFFICIENT STOCK');

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products;

    IF v_product_id IS NOT NULL THEN

        SELECT stock_quantity
        INTO v_stock
        FROM products
        WHERE product_id = v_product_id;

        v_result := fn_validate_stock(v_product_id, v_stock + 1);

        IF v_result = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'PASS: Insufficient stock was detected.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Insufficient stock was not detected.'
            );
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: No products available.'
        );
    END IF;
END;
/
-- TEST 12: Package Function Tests
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 12: PACKAGE FUNCTIONS');

    DBMS_OUTPUT.PUT_LINE(
        'Package Revenue: ' ||
        pkg_sales_reporting.get_total_revenue()
    );

    DBMS_OUTPUT.PUT_LINE(
        'Package Net Profit: ' ||
        pkg_sales_reporting.get_net_profit()
    );

    DBMS_OUTPUT.PUT_LINE(
        'PASS: Package functions returned results.'
    );

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(
            'FAIL: ' || SQLERRM
        );
END;
/
-- TEST 13: Package - Get Product Stock
DECLARE
    v_product_id products.product_id%TYPE;
    v_stock NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 13: PACKAGE PRODUCT STOCK');

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products;

    IF v_product_id IS NOT NULL THEN
        v_stock := pkg_sales_reporting.get_product_stock(v_product_id);

        DBMS_OUTPUT.PUT_LINE('Product ID: ' || v_product_id);
        DBMS_OUTPUT.PUT_LINE('Available Stock: ' || v_stock);
        DBMS_OUTPUT.PUT_LINE('PASS: Package returned product stock.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No products available.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/
-- TEST 14: Package - Invalid Product ID
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 14: PACKAGE INVALID PRODUCT ID');

    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Result: ' ||
            pkg_sales_reporting.get_product_stock(-999)
        );

        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Invalid product ID was accepted.'
        );

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20063 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: Invalid product ID was rejected.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'UNEXPECTED ERROR: ' || SQLERRM
                );
            END IF;
    END;
END;
/
-- TEST 15: Package - Calculate Sale Total
DECLARE
    v_sale_id sales.sale_id%TYPE;
    v_total NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 15: PACKAGE SALE TOTAL');

    SELECT MIN(sale_id)
    INTO v_sale_id
    FROM sales
    WHERE status = 'COMPLETED';

    IF v_sale_id IS NOT NULL THEN
        v_total := pkg_sales_reporting.get_sale_total(v_sale_id);

        DBMS_OUTPUT.PUT_LINE('Sale ID: ' || v_sale_id);
        DBMS_OUTPUT.PUT_LINE('Sale Total: ' || v_total);
        DBMS_OUTPUT.PUT_LINE('PASS: Package returned sale total.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No completed sales.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/
-- TEST 16: Package - Invalid Sale ID
DECLARE
    v_total NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 16: PACKAGE INVALID SALE ID');

    v_total := pkg_sales_reporting.get_sale_total(-999);

    IF v_total = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'PASS: Non-existing sale returned zero.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Unexpected sale total: ' || v_total
        );
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/
-- TEST 17: Compare Package and Standalone Revenue
DECLARE
    v_package_revenue NUMBER;
    v_function_revenue NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 17: REVENUE COMPARISON');

    v_package_revenue :=
        pkg_sales_reporting.get_total_revenue();

    v_function_revenue :=
        fn_calculate_revenue();

    IF v_package_revenue = v_function_revenue THEN
        DBMS_OUTPUT.PUT_LINE(
            'PASS: Both revenue calculations match.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Revenue values do not match.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Package Revenue: ' || v_package_revenue
    );

    DBMS_OUTPUT.PUT_LINE(
        'Function Revenue: ' || v_function_revenue
    );

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/