
-- =====================================================
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Project: Small Business Sales and Profit Tracking System
-- Procedure: PR_RECORD_EXPENSE
-- Description: Records a business expense.
-- =====================================================

CREATE OR REPLACE PROCEDURE pr_record_expense (
    p_user_id       IN  expenses.user_id%TYPE,
    p_category      IN  expenses.category%TYPE,
    p_amount        IN  expenses.amount%TYPE,
    p_description   IN  expenses.description%TYPE,
    p_expense_id    OUT expenses.expense_id%TYPE
)
IS
BEGIN
    IF p_amount IS NULL OR p_amount <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20020,
            'Expense amount must be greater than zero.'
        );
    END IF;

    INSERT INTO expenses (
        user_id,
        category,
        amount,
        expense_date,
        description
    )
    VALUES (
        p_user_id,
        p_category,
        p_amount,
        SYSDATE,
        p_description
    )
    RETURNING expense_id INTO p_expense_id;

    DBMS_OUTPUT.PUT_LINE(
        'Expense recorded successfully. ID: ' || p_expense_id
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20021, 'User was not found.');

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20022, 'Invalid expense data.');

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20023,
                'Unable to record expense: ' || SQLERRM
            );
        END IF;
END pr_record_expense;
/

