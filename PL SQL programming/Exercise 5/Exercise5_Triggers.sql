-- =====================================================================
-- Exercise 5: Triggers
-- =====================================================================
SET SERVEROUTPUT ON;

-- ---------------------------------------------------------------------
-- Scenario 1: UpdateCustomerLastModified - set LastModified to SYSDATE
--             whenever a customer row is updated.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER UpdateCustomerLastModified
BEFORE UPDATE ON Customers
FOR EACH ROW
BEGIN
    :NEW.LastModified := SYSDATE;
END;
/

-- ---------------------------------------------------------------------
-- Scenario 2: LogTransaction - write to AuditLog on every new
--             transaction.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER LogTransaction
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    INSERT INTO AuditLog (TransactionID, AccountID, Amount, TransactionType, LoggedAt)
    VALUES (:NEW.TransactionID, :NEW.AccountID, :NEW.Amount, :NEW.TransactionType, SYSDATE);
END;
/

-- ---------------------------------------------------------------------
-- Scenario 3: CheckTransactionRules - enforce that withdrawals don't
--             exceed balance and deposits are positive.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER CheckTransactionRules
BEFORE INSERT ON Transactions
FOR EACH ROW
DECLARE
    v_balance NUMBER;
BEGIN
    IF :NEW.Amount <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Transaction amount must be positive.');
    END IF;

    IF UPPER(:NEW.TransactionType) = 'WITHDRAWAL' THEN
        SELECT Balance INTO v_balance
        FROM   Accounts
        WHERE  AccountID = :NEW.AccountID;

        IF :NEW.Amount > v_balance THEN
            RAISE_APPLICATION_ERROR(-20002,
                'Withdrawal amount exceeds available balance.');
        END IF;
    END IF;
END;
/

-- ---------------------------------------------------------------------
-- Quick tests
-- ---------------------------------------------------------------------
-- Valid update fires UpdateCustomerLastModified
UPDATE Customers SET Name = 'John Doe' WHERE CustomerID = 1;

-- Valid deposit fires LogTransaction + passes CheckTransactionRules
INSERT INTO Transactions (TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES (100, 1, SYSDATE, 250, 'Deposit');

-- The following would fail CheckTransactionRules (uncomment to test):
-- INSERT INTO Transactions (TransactionID, AccountID, TransactionDate, Amount, TransactionType)
-- VALUES (101, 1, SYSDATE, 9999999, 'Withdrawal');

COMMIT;
