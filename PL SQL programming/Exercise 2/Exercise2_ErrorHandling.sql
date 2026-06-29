-- =====================================================================
-- Exercise 2: Error Handling
-- =====================================================================
SET SERVEROUTPUT ON;

-- ---------------------------------------------------------------------
-- Scenario 1: SafeTransferFunds - transfer between accounts with
--             rollback and error logging on failure.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE SafeTransferFunds (
    p_from_account IN NUMBER,
    p_to_account   IN NUMBER,
    p_amount       IN NUMBER
) IS
    v_balance NUMBER;
    e_insufficient_funds EXCEPTION;
BEGIN
    -- Lock the source row and check funds
    SELECT Balance INTO v_balance
    FROM   Accounts
    WHERE  AccountID = p_from_account
    FOR UPDATE;

    IF v_balance < p_amount THEN
        RAISE e_insufficient_funds;
    END IF;

    UPDATE Accounts SET Balance = Balance - p_amount WHERE AccountID = p_from_account;
    UPDATE Accounts SET Balance = Balance + p_amount WHERE AccountID = p_to_account;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transfer of ' || p_amount || ' completed successfully.');
EXCEPTION
    WHEN e_insufficient_funds THEN
        ROLLBACK;
        INSERT INTO Error_Log (ErrorMsg)
        VALUES ('SafeTransferFunds: Insufficient funds in account ' || p_from_account);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Error: Insufficient funds. Transaction rolled back.');
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        INSERT INTO Error_Log (ErrorMsg)
        VALUES ('SafeTransferFunds: Account not found.');
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Error: One of the accounts does not exist.');
    WHEN OTHERS THEN
        ROLLBACK;
        INSERT INTO Error_Log (ErrorMsg)
        VALUES ('SafeTransferFunds: ' || SQLERRM);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;
/

-- ---------------------------------------------------------------------
-- Scenario 2: UpdateSalary - raise salary by a percentage; handle a
--             non-existent employee.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE UpdateSalary (
    p_employee_id IN NUMBER,
    p_percentage  IN NUMBER
) IS
    e_no_employee EXCEPTION;
    v_count NUMBER;
BEGIN
    UPDATE Employees
    SET    Salary = Salary + (Salary * p_percentage / 100)
    WHERE  EmployeeID = p_employee_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE e_no_employee;
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Salary updated for employee ' || p_employee_id);
EXCEPTION
    WHEN e_no_employee THEN
        INSERT INTO Error_Log (ErrorMsg)
        VALUES ('UpdateSalary: Employee ID ' || p_employee_id || ' does not exist.');
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Error: Employee ID ' || p_employee_id || ' not found.');
    WHEN OTHERS THEN
        ROLLBACK;
        INSERT INTO Error_Log (ErrorMsg) VALUES ('UpdateSalary: ' || SQLERRM);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;
/

-- ---------------------------------------------------------------------
-- Scenario 3: AddNewCustomer - insert a customer; handle duplicate ID.
-- ---------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE AddNewCustomer (
    p_customer_id IN NUMBER,
    p_name        IN VARCHAR2,
    p_dob         IN DATE,
    p_balance     IN NUMBER
) IS
BEGIN
    INSERT INTO Customers (CustomerID, Name, DOB, Balance, LastModified)
    VALUES (p_customer_id, p_name, p_dob, p_balance, SYSDATE);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Customer ' || p_name || ' added successfully.');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        INSERT INTO Error_Log (ErrorMsg)
        VALUES ('AddNewCustomer: Customer ID ' || p_customer_id || ' already exists.');
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Error: Customer ID ' || p_customer_id || ' already exists.');
    WHEN OTHERS THEN
        ROLLBACK;
        INSERT INTO Error_Log (ErrorMsg) VALUES ('AddNewCustomer: ' || SQLERRM);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;
/

-- ---------------------------------------------------------------------
-- Quick tests
-- ---------------------------------------------------------------------
BEGIN
    SafeTransferFunds(1, 2, 999999);  -- insufficient funds
    UpdateSalary(999, 10);            -- non-existent employee
    AddNewCustomer(1, 'Dup Test', SYSDATE, 100); -- duplicate ID
END;
/
