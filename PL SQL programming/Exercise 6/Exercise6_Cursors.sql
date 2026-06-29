-- =====================================================================
-- Exercise 6: Cursors (explicit cursors)
-- =====================================================================
SET SERVEROUTPUT ON;

-- ---------------------------------------------------------------------
-- Scenario 1: GenerateMonthlyStatements - print each transaction for
--             the current month, per customer.
-- ---------------------------------------------------------------------
DECLARE
    CURSOR c_statements IS
        SELECT c.CustomerID, c.Name, t.TransactionID, t.Amount,
               t.TransactionType, t.TransactionDate
        FROM   Customers c
        JOIN   Accounts a   ON a.CustomerID = c.CustomerID
        JOIN   Transactions t ON t.AccountID = a.AccountID
        WHERE  TRUNC(t.TransactionDate, 'MM') = TRUNC(SYSDATE, 'MM')
        ORDER  BY c.CustomerID, t.TransactionDate;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Monthly Statements ('
                         || TO_CHAR(SYSDATE, 'Mon YYYY') || ') ---');
    FOR rec IN c_statements LOOP
        DBMS_OUTPUT.PUT_LINE(rec.Name || ' | Txn ' || rec.TransactionID ||
                             ' | ' || rec.TransactionType || ' | ' || rec.Amount ||
                             ' | ' || TO_CHAR(rec.TransactionDate, 'YYYY-MM-DD'));
    END LOOP;
END;
/

-- ---------------------------------------------------------------------
-- Scenario 2: ApplyAnnualFee - deduct a fixed annual fee from every
--             account using an explicit cursor.
-- ---------------------------------------------------------------------
DECLARE
    CURSOR c_accounts IS
        SELECT AccountID, Balance FROM Accounts FOR UPDATE;
    v_fee CONSTANT NUMBER := 50;
BEGIN
    FOR acct IN c_accounts LOOP
        UPDATE Accounts
        SET    Balance = Balance - v_fee,
               LastModified = SYSDATE
        WHERE  CURRENT OF c_accounts;

        DBMS_OUTPUT.PUT_LINE('Annual fee of ' || v_fee ||
                             ' applied to account ' || acct.AccountID);
    END LOOP;
    COMMIT;
END;
/

-- ---------------------------------------------------------------------
-- Scenario 3: UpdateLoanInterestRates - apply a new policy to all loans
--             via an explicit cursor.
--             Policy: +0.5% for loans >= 5000, -0.25% otherwise.
-- ---------------------------------------------------------------------
DECLARE
    CURSOR c_loans IS
        SELECT LoanID, LoanAmount, InterestRate FROM Loans FOR UPDATE;
    v_new_rate NUMBER;
BEGIN
    FOR ln IN c_loans LOOP
        IF ln.LoanAmount >= 5000 THEN
            v_new_rate := ln.InterestRate + 0.5;
        ELSE
            v_new_rate := ln.InterestRate - 0.25;
        END IF;

        UPDATE Loans
        SET    InterestRate = v_new_rate
        WHERE  CURRENT OF c_loans;

        DBMS_OUTPUT.PUT_LINE('Loan ' || ln.LoanID || ': rate ' ||
                             ln.InterestRate || '% -> ' || v_new_rate || '%');
    END LOOP;
    COMMIT;
END;
/
