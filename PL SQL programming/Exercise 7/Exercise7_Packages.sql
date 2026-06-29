-- =====================================================================
-- Exercise 7: Packages
-- =====================================================================
SET SERVEROUTPUT ON;

-- ---------------------------------------------------------------------
-- Scenario 1: CustomerManagement package
-- ---------------------------------------------------------------------
CREATE OR REPLACE PACKAGE CustomerManagement AS
    PROCEDURE AddCustomer (p_id NUMBER, p_name VARCHAR2, p_dob DATE, p_balance NUMBER);
    PROCEDURE UpdateCustomer (p_id NUMBER, p_name VARCHAR2, p_balance NUMBER);
    FUNCTION  GetCustomerBalance (p_id NUMBER) RETURN NUMBER;
END CustomerManagement;
/

CREATE OR REPLACE PACKAGE BODY CustomerManagement AS

    PROCEDURE AddCustomer (p_id NUMBER, p_name VARCHAR2, p_dob DATE, p_balance NUMBER) IS
    BEGIN
        INSERT INTO Customers (CustomerID, Name, DOB, Balance, LastModified)
        VALUES (p_id, p_name, p_dob, p_balance, SYSDATE);
        COMMIT;
    END AddCustomer;

    PROCEDURE UpdateCustomer (p_id NUMBER, p_name VARCHAR2, p_balance NUMBER) IS
    BEGIN
        UPDATE Customers
        SET    Name = p_name, Balance = p_balance, LastModified = SYSDATE
        WHERE  CustomerID = p_id;
        COMMIT;
    END UpdateCustomer;

    FUNCTION GetCustomerBalance (p_id NUMBER) RETURN NUMBER IS
        v_balance NUMBER;
    BEGIN
        SELECT Balance INTO v_balance FROM Customers WHERE CustomerID = p_id;
        RETURN v_balance;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RETURN NULL;
    END GetCustomerBalance;

END CustomerManagement;
/

-- ---------------------------------------------------------------------
-- Scenario 2: EmployeeManagement package
-- ---------------------------------------------------------------------
CREATE OR REPLACE PACKAGE EmployeeManagement AS
    PROCEDURE HireEmployee (p_id NUMBER, p_name VARCHAR2, p_position VARCHAR2,
                            p_salary NUMBER, p_department VARCHAR2, p_hiredate DATE);
    PROCEDURE UpdateEmployee (p_id NUMBER, p_position VARCHAR2,
                              p_salary NUMBER, p_department VARCHAR2);
    FUNCTION  GetAnnualSalary (p_id NUMBER) RETURN NUMBER;
END EmployeeManagement;
/

CREATE OR REPLACE PACKAGE BODY EmployeeManagement AS

    PROCEDURE HireEmployee (p_id NUMBER, p_name VARCHAR2, p_position VARCHAR2,
                            p_salary NUMBER, p_department VARCHAR2, p_hiredate DATE) IS
    BEGIN
        INSERT INTO Employees (EmployeeID, Name, Position, Salary, Department, HireDate)
        VALUES (p_id, p_name, p_position, p_salary, p_department, p_hiredate);
        COMMIT;
    END HireEmployee;

    PROCEDURE UpdateEmployee (p_id NUMBER, p_position VARCHAR2,
                              p_salary NUMBER, p_department VARCHAR2) IS
    BEGIN
        UPDATE Employees
        SET    Position = p_position, Salary = p_salary, Department = p_department
        WHERE  EmployeeID = p_id;
        COMMIT;
    END UpdateEmployee;

    FUNCTION GetAnnualSalary (p_id NUMBER) RETURN NUMBER IS
        v_salary NUMBER;
    BEGIN
        SELECT Salary * 12 INTO v_salary FROM Employees WHERE EmployeeID = p_id;
        RETURN v_salary;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RETURN NULL;
    END GetAnnualSalary;

END EmployeeManagement;
/

-- ---------------------------------------------------------------------
-- Scenario 3: AccountOperations package
-- ---------------------------------------------------------------------
CREATE OR REPLACE PACKAGE AccountOperations AS
    PROCEDURE OpenAccount (p_account_id NUMBER, p_customer_id NUMBER,
                           p_type VARCHAR2, p_balance NUMBER);
    PROCEDURE CloseAccount (p_account_id NUMBER);
    FUNCTION  GetTotalBalance (p_customer_id NUMBER) RETURN NUMBER;
END AccountOperations;
/

CREATE OR REPLACE PACKAGE BODY AccountOperations AS

    PROCEDURE OpenAccount (p_account_id NUMBER, p_customer_id NUMBER,
                           p_type VARCHAR2, p_balance NUMBER) IS
    BEGIN
        INSERT INTO Accounts (AccountID, CustomerID, AccountType, Balance, LastModified)
        VALUES (p_account_id, p_customer_id, p_type, p_balance, SYSDATE);
        COMMIT;
    END OpenAccount;

    PROCEDURE CloseAccount (p_account_id NUMBER) IS
    BEGIN
        DELETE FROM Accounts WHERE AccountID = p_account_id;
        COMMIT;
    END CloseAccount;

    FUNCTION GetTotalBalance (p_customer_id NUMBER) RETURN NUMBER IS
        v_total NUMBER;
    BEGIN
        SELECT NVL(SUM(Balance), 0) INTO v_total
        FROM   Accounts
        WHERE  CustomerID = p_customer_id;
        RETURN v_total;
    END GetTotalBalance;

END AccountOperations;
/

-- ---------------------------------------------------------------------
-- Quick tests
-- ---------------------------------------------------------------------
BEGIN
    CustomerManagement.AddCustomer(10, 'Tom Hardy', TO_DATE('1980-01-01','YYYY-MM-DD'), 2000);
    DBMS_OUTPUT.PUT_LINE('Customer 10 balance: ' || CustomerManagement.GetCustomerBalance(10));

    EmployeeManagement.HireEmployee(10, 'Sara Lee', 'Analyst', 55000, 'Finance', SYSDATE);
    DBMS_OUTPUT.PUT_LINE('Employee 10 annual salary: ' || EmployeeManagement.GetAnnualSalary(10));

    AccountOperations.OpenAccount(10, 10, 'Savings', 2000);
    DBMS_OUTPUT.PUT_LINE('Customer 10 total balance: ' || AccountOperations.GetTotalBalance(10));
END;
/
