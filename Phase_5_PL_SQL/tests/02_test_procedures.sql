-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Task: Phase 5 - Procedure Tests
-- =====================================================

SET SERVEROUTPUT ON;

-- TEST 1: Update Product Stock
DECLARE
    v_product_id products.product_id%TYPE;
    v_old_stock products.stock_quantity%TYPE;
    v_new_stock NUMBER;
BEGIN
    SAVEPOINT test_stock_update;

    DBMS_OUTPUT.PUT_LINE('TEST 1: UPDATE PRODUCT STOCK');

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products;

    IF v_product_id IS NOT NULL THEN

        SELECT stock_quantity
        INTO v_old_stock
        FROM products
        WHERE product_id = v_product_id;

        pr_update_product_stock(
            v_product_id,
            1,
            v_new_stock
        );

        IF v_new_stock = v_old_stock + 1 THEN
            DBMS_OUTPUT.PUT_LINE(
                'PASS: Product stock updated correctly.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Unexpected stock quantity.'
            );
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: No products available.'
        );
    END IF;

    ROLLBACK TO test_stock_update;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_stock_update;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 2: Record Expense
DECLARE
    v_user_id users.user_id%TYPE;
    v_expense_id expenses.expense_id%TYPE;
BEGIN
    SAVEPOINT test_record_expense;

    DBMS_OUTPUT.PUT_LINE('TEST 2: RECORD EXPENSE');

    SELECT MIN(user_id)
    INTO v_user_id
    FROM users;

    IF v_user_id IS NOT NULL THEN

        pr_record_expense(
            v_user_id,
            'TEST',
            100,
            'Phase 5 procedure test',
            v_expense_id
        );

        IF v_expense_id IS NOT NULL THEN
            DBMS_OUTPUT.PUT_LINE(
                'PASS: Expense recorded successfully.'
            );
            DBMS_OUTPUT.PUT_LINE(
                'Expense ID: ' || v_expense_id
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Expense ID was not returned.'
            );
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: No users available.'
        );
    END IF;

    ROLLBACK TO test_record_expense;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_record_expense;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 3: Cancel Sale
DECLARE
    v_sale_id sales.sale_id%TYPE;
    v_old_status sales.status%TYPE;
    v_new_status sales.status%TYPE;
BEGIN
    SAVEPOINT test_cancel_sale;

    DBMS_OUTPUT.PUT_LINE('TEST 3: CANCEL SALE');

    SELECT MIN(sale_id)
    INTO v_sale_id
    FROM sales
    WHERE status = 'COMPLETED';

    IF v_sale_id IS NOT NULL THEN

        pr_cancel_sale(v_sale_id);

        SELECT status
        INTO v_new_status
        FROM sales
        WHERE sale_id = v_sale_id;

        IF v_new_status = 'CANCELLED' THEN
            DBMS_OUTPUT.PUT_LINE(
                'PASS: Sale cancelled successfully.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Sale status was not changed.'
            );
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: No completed sales available.'
        );
    END IF;

    ROLLBACK TO test_cancel_sale;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_cancel_sale;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 4: Add Product
DECLARE
    v_supplier_id suppliers.supplier_id%TYPE;
    v_product_id products.product_id%TYPE;
BEGIN
    SAVEPOINT test_add_product;

    DBMS_OUTPUT.PUT_LINE('TEST 4: ADD PRODUCT');

    SELECT MIN(supplier_id)
    INTO v_supplier_id
    FROM suppliers;

    IF v_supplier_id IS NOT NULL THEN

        pr_add_product(
            v_supplier_id,
            'TEST-PRODUCT-001',
            'Phase 5 Test Product',
            1500,
            1000,
            10,
            v_product_id
        );

        IF v_product_id IS NOT NULL THEN
            DBMS_OUTPUT.PUT_LINE(
                'PASS: Product added successfully.'
            );
            DBMS_OUTPUT.PUT_LINE(
                'Product ID: ' || v_product_id
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Product ID was not returned.'
            );
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: No suppliers available.'
        );
    END IF;

    ROLLBACK TO test_add_product;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_add_product;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 5: Record Sale
DECLARE
    v_user_id users.user_id%TYPE;
    v_product_id products.product_id%TYPE;
    v_customer_id sales.customer_id%TYPE;
    v_sale_id sales.sale_id%TYPE;
BEGIN
    SAVEPOINT test_record_sale;

    DBMS_OUTPUT.PUT_LINE('TEST 5: RECORD SALE');

    SELECT MIN(user_id) INTO v_user_id FROM users;

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products
    WHERE stock_quantity > 0;

    SELECT MIN(customer_id)
    INTO v_customer_id
    FROM customers;

    IF v_user_id IS NOT NULL
       AND v_product_id IS NOT NULL
       AND v_customer_id IS NOT NULL THEN

        pr_record_sale(
            v_customer_id,
            v_user_id,
            'TEST-INVOICE-001',
            v_product_id,
            1,
            v_sale_id
        );

        IF v_sale_id IS NOT NULL THEN
            DBMS_OUTPUT.PUT_LINE(
                'PASS: Sale recorded successfully.'
            );
            DBMS_OUTPUT.PUT_LINE('Sale ID: ' || v_sale_id);
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Sale ID was not returned.'
            );
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: Customer, user, or product unavailable.'
        );
    END IF;

    ROLLBACK TO test_record_sale;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_record_sale;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 11: Verify Explicit Cursor, BULK COLLECT, and IN OUT
DECLARE
    v_displayed_count NUMBER := 0;
    v_expected_count NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 11: BULK COLLECT AND IN OUT');

    SELECT COUNT(*)
    INTO v_expected_count
    FROM sales;

    pkg_sales_reporting.display_sales_bulk(v_displayed_count);

    DBMS_OUTPUT.PUT_LINE('Expected sales: ' || v_expected_count);
    DBMS_OUTPUT.PUT_LINE('Actual sales: ' || v_displayed_count);

    IF v_displayed_count = v_expected_count THEN
        DBMS_OUTPUT.PUT_LINE('PASS: Sales count matches.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('FAIL: Sales count does not match.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/



-- TEST 13: Transaction Rollback Verification
DECLARE
    v_product_id products.product_id%TYPE;
    v_original_stock products.stock_quantity%TYPE;
    v_stock_after_rollback products.stock_quantity%TYPE;
    v_new_stock NUMBER;
BEGIN
    SAVEPOINT test_transaction_rollback;

    DBMS_OUTPUT.PUT_LINE('TEST 13: TRANSACTION ROLLBACK');

    SELECT product_id, stock_quantity
    INTO v_product_id, v_original_stock
    FROM products
    WHERE product_id = (SELECT MIN(product_id) FROM products);

    pr_update_product_stock(
        v_product_id,
        5,
        v_new_stock
    );

    ROLLBACK TO test_transaction_rollback;

    SELECT stock_quantity
    INTO v_stock_after_rollback
    FROM products
    WHERE product_id = v_product_id;

    IF v_stock_after_rollback = v_original_stock THEN
        DBMS_OUTPUT.PUT_LINE(
            'PASS: Rollback restored the original stock.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Stock was not restored.'
        );
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_transaction_rollback;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 14: Record Sale - Invalid Quantity
DECLARE
    v_customer_id sales.customer_id%TYPE;
    v_user_id users.user_id%TYPE;
    v_product_id products.product_id%TYPE;
    v_sale_id sales.sale_id%TYPE;
BEGIN
    SAVEPOINT test_invalid_sale_quantity;

    DBMS_OUTPUT.PUT_LINE('TEST 14: INVALID SALE QUANTITY');

    SELECT MIN(customer_id)
    INTO v_customer_id
    FROM customers;

    SELECT MIN(user_id)
    INTO v_user_id
    FROM users;

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products;

    IF v_customer_id IS NOT NULL
       AND v_user_id IS NOT NULL
       AND v_product_id IS NOT NULL THEN

        BEGIN
            pr_record_sale(
                v_customer_id,
                v_user_id,
                'TEST-INVALID-QUANTITY',
                v_product_id,
                0,
                v_sale_id
            );

            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Zero sale quantity was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20030 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: Invalid quantity was rejected.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLERRM
                    );
                END IF;
        END;

    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: Required test data is missing.'
        );
    END IF;

    ROLLBACK TO test_invalid_sale_quantity;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_invalid_sale_quantity;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 15: Cancel Sale - Verify Specific Error Code
DECLARE
    v_invalid_sale_id NUMBER := -999999;
BEGIN
    SAVEPOINT test_invalid_cancel;

    DBMS_OUTPUT.PUT_LINE('TEST 15: INVALID SALE ID - ERROR CODE');

    BEGIN
        pr_cancel_sale(v_invalid_sale_id);

        DBMS_OUTPUT.PUT_LINE('FAIL: Invalid sale ID was accepted.');

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20042 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: Expected error -20042 was raised.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                );
            END IF;
    END;

    ROLLBACK TO test_invalid_cancel;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_invalid_cancel;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 16: Record Expense - Verify Specific Error Code
DECLARE
    v_user_id users.user_id%TYPE;
    v_expense_id expenses.expense_id%TYPE;
BEGIN
    SAVEPOINT test_expense_error_code;

    DBMS_OUTPUT.PUT_LINE('TEST 16: INVALID EXPENSE - ERROR CODE');

    SELECT MIN(user_id)
    INTO v_user_id
    FROM users;

    IF v_user_id IS NOT NULL THEN
        BEGIN
            pr_record_expense(
                v_user_id,
                'TEST',
                0,
                'Invalid zero expense',
                v_expense_id
            );

            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Zero expense amount was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20020 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: Expected error -20020 was raised.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                    );
                END IF;
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No users available.');
    END IF;

    ROLLBACK TO test_expense_error_code;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_expense_error_code;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 17: Update Stock - Verify Zero Quantity Error
DECLARE
    v_product_id products.product_id%TYPE;
    v_new_stock NUMBER;
BEGIN
    SAVEPOINT test_zero_stock_error;

    DBMS_OUTPUT.PUT_LINE('TEST 17: ZERO STOCK CHANGE - ERROR CODE');

    SELECT MIN(product_id)
    INTO v_product_id
    FROM products;

    IF v_product_id IS NOT NULL THEN
        BEGIN
            pr_update_product_stock(
                v_product_id,
                0,
                v_new_stock
            );

            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Zero quantity was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20010 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: Expected error -20010 was raised.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                    );
                END IF;
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No products available.');
    END IF;

    ROLLBACK TO test_zero_stock_error;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_zero_stock_error;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 18: Negative Stock - Verify Specific Error Code
DECLARE
    v_product_id products.product_id%TYPE;
    v_stock products.stock_quantity%TYPE;
    v_new_stock NUMBER;
BEGIN
    SAVEPOINT test_negative_stock_error;

    DBMS_OUTPUT.PUT_LINE('TEST 18: NEGATIVE STOCK - ERROR CODE');

    SELECT product_id, stock_quantity
    INTO v_product_id, v_stock
    FROM products
    WHERE product_id = (SELECT MIN(product_id) FROM products);

    BEGIN
        pr_update_product_stock(
            v_product_id,
            -(v_stock + 1),
            v_new_stock
        );

        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Negative stock was accepted.'
        );

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20011 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS: Expected error -20011 was raised.'
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                );
            END IF;
    END;

    ROLLBACK TO test_negative_stock_error;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_negative_stock_error;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 19: Add Product - Verify Invalid Selling Price
DECLARE
    v_supplier_id products.supplier_id%TYPE;
    v_product_id products.product_id%TYPE;
BEGIN
    SAVEPOINT test_invalid_selling_price;

    DBMS_OUTPUT.PUT_LINE('TEST 19: INVALID SELLING PRICE');

    SELECT MIN(supplier_id)
    INTO v_supplier_id
    FROM suppliers;

    IF v_supplier_id IS NOT NULL THEN
        BEGIN
            pr_add_product(
                v_supplier_id,
                'TEST-INVALID-PRICE',
                'Invalid Price Test',
                -100,
                50,
                10,
                v_product_id
            );

            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Negative selling price was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20004 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: Expected error -20004 was raised.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                    );
                END IF;
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'SKIPPED: No supplier available.'
        );
    END IF;

    ROLLBACK TO test_invalid_selling_price;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_invalid_selling_price;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 20: Add Product - Negative Purchase Cost
DECLARE
    v_supplier_id products.supplier_id%TYPE;
    v_product_id products.product_id%TYPE;
BEGIN
    SAVEPOINT test_negative_purchase_cost;

    DBMS_OUTPUT.PUT_LINE('TEST 20: NEGATIVE PURCHASE COST');

    SELECT MIN(supplier_id)
    INTO v_supplier_id
    FROM suppliers;

    IF v_supplier_id IS NOT NULL THEN
        BEGIN
            pr_add_product(
                v_supplier_id,
                'TEST-NEGATIVE-COST',
                'Negative Cost Test',
                150,
                -50,
                10,
                v_product_id
            );

            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Negative purchase cost was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20005 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: Expected error -20005 was raised.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                    );
                END IF;
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No supplier available.');
    END IF;

    ROLLBACK TO test_negative_purchase_cost;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_negative_purchase_cost;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 21: Add Product - Negative Stock Quantity
DECLARE
    v_supplier_id products.supplier_id%TYPE;
    v_product_id products.product_id%TYPE;
BEGIN
    SAVEPOINT test_negative_stock_quantity;

    DBMS_OUTPUT.PUT_LINE('TEST 21: NEGATIVE STOCK QUANTITY');

    SELECT MIN(supplier_id)
    INTO v_supplier_id
    FROM suppliers;

    IF v_supplier_id IS NOT NULL THEN
        BEGIN
            pr_add_product(
                v_supplier_id,
                'TEST-NEGATIVE-STOCK',
                'Negative Stock Test',
                150,
                50,
                -10,
                v_product_id
            );

            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Negative stock quantity was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20006 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: Expected error -20006 was raised.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                    );
                END IF;
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No supplier available.');
    END IF;

    ROLLBACK TO test_negative_stock_quantity;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_negative_stock_quantity;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/

-- TEST 22: Add Product - Zero Selling Price
DECLARE
    v_supplier_id products.supplier_id%TYPE;
    v_product_id products.product_id%TYPE;
BEGIN
    SAVEPOINT test_zero_selling_price;

    DBMS_OUTPUT.PUT_LINE('TEST 22: ZERO SELLING PRICE');

    SELECT MIN(supplier_id)
    INTO v_supplier_id
    FROM suppliers;

    IF v_supplier_id IS NOT NULL THEN
        BEGIN
            pr_add_product(
                v_supplier_id,
                'TEST-ZERO-PRICE',
                'Zero Price Test',
                0,
                50,
                10,
                v_product_id
            );

            DBMS_OUTPUT.PUT_LINE(
                'FAIL: Zero selling price was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20004 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: Expected error -20004 was raised.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLCODE || ' - ' || SQLERRM
                    );
                END IF;
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No supplier available.');
    END IF;

    ROLLBACK TO test_zero_selling_price;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_zero_selling_price;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/




-- TEST 23: Record Expense - Reject NULL Amount
DECLARE
    v_user_id users.user_id%TYPE;
    v_expense_id expenses.expense_id%TYPE;
BEGIN
    SAVEPOINT test_null_expense_amount;

    DBMS_OUTPUT.PUT_LINE('TEST 23: REJECT NULL EXPENSE AMOUNT');

    SELECT MIN(user_id)
    INTO v_user_id
    FROM users;

    IF v_user_id IS NOT NULL THEN
        BEGIN
            pr_record_expense(
                p_user_id     => v_user_id,
                p_category    => 'Testing',
                p_amount      => NULL,
                p_description => 'NULL amount validation test',
                p_expense_id  => v_expense_id
            );

            DBMS_OUTPUT.PUT_LINE('FAIL: NULL amount was accepted.');

        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -20020 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'PASS: NULL amount rejected with -20020.'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'FAIL: Unexpected error: ' || SQLERRM
                    );
                END IF;
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE('SKIPPED: No user is available.');
    END IF;

    ROLLBACK TO test_null_expense_amount;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO test_null_expense_amount;
        DBMS_OUTPUT.PUT_LINE('FAIL: ' || SQLERRM);
END;
/







