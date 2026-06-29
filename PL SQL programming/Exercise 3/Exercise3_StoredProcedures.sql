-- =====================================================================
-- Exercise 3: Stored Procedures
-- =====================================================================
SET SERVEROUTPUT ON;

-- ---------------------------------------------------------------------
-- Scenario 1: ProcessMonthlyInterest - add 1% interest to all savings
--             accounts.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE ProcessMonthlyInterest IS
BEGIN
    UPDATE Accounts
    SET    Balance = Balance + (Balance * 0.01),
           LastModified = SYSDATE
    WHERE  AccountType = 'Savings';

    COMMIT;
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' savings account(s) credited with 1% interest.');
END;
/

-- ---------------------------------------------------------------------
-- Scenario 2: UpdateEmployeeBonus - add a bonus % to salaries in a
--             given department.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE UpdateEmployeeBonus (
    p_department IN VARCHAR2,
    p_bonus_pct  IN NUMBER
) IS
BEGIN
    UPDATE Employees
    SET    Salary = Salary + (Salary * p_bonus_pct / 100)
    WHERE  Department = p_department;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' employee(s) in ' || p_department ||
                         ' received a ' || p_bonus_pct || '% bonus.');
END;
/

-- ---------------------------------------------------------------------
-- Scenario 3: TransferFunds - move money between accounts after a
--             sufficient-balance check.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE TransferFunds (
    p_from_account IN NUMBER,
    p_to_account   IN NUMBER,
    p_amount       IN NUMBER
) IS
    v_balance NUMBER;
BEGIN
    SELECT Balance INTO v_balance
    FROM   Accounts
    WHERE  AccountID = p_from_account
    FOR UPDATE;

    IF v_balance >= p_amount THEN
        UPDATE Accounts SET Balance = Balance - p_amount WHERE AccountID = p_from_account;
        UPDATE Accounts SET Balance = Balance + p_amount WHERE AccountID = p_to_account;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Transferred ' || p_amount || ' from account '
                             || p_from_account || ' to ' || p_to_account || '.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Transfer failed: insufficient balance in account '
                             || p_from_account || '.');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Transfer failed: source account not found.');
END;
/

-- ---------------------------------------------------------------------
-- Quick tests
-- ---------------------------------------------------------------------
BEGIN
    ProcessMonthlyInterest;
    UpdateEmployeeBonus('IT', 10);
    TransferFunds(3, 1, 500);
END;
/
