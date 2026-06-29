-- =====================================================================
-- Exercise 4: Functions
-- =====================================================================
SET SERVEROUTPUT ON;

-- ---------------------------------------------------------------------
-- Scenario 1: CalculateAge - return age in years from a date of birth.
-- ---------------------------------------------------------------------
CREATE OR REPLACE FUNCTION CalculateAge (
    p_dob IN DATE
) RETURN NUMBER IS
    v_age NUMBER;
BEGIN
    v_age := FLOOR(MONTHS_BETWEEN(SYSDATE, p_dob) / 12);
    RETURN v_age;
END;
/

-- ---------------------------------------------------------------------
-- Scenario 2: CalculateMonthlyInstallment - EMI from loan amount,
--             annual interest rate (%), and duration in years.
--             EMI = P*r*(1+r)^n / ((1+r)^n - 1)
-- ---------------------------------------------------------------------
CREATE OR REPLACE FUNCTION CalculateMonthlyInstallment (
    p_loan_amount IN NUMBER,
    p_annual_rate IN NUMBER,
    p_years       IN NUMBER
) RETURN NUMBER IS
    v_monthly_rate NUMBER;
    v_months       NUMBER;
    v_emi          NUMBER;
BEGIN
    v_months := p_years * 12;

    IF p_annual_rate = 0 THEN
        RETURN ROUND(p_loan_amount / v_months, 2);
    END IF;

    v_monthly_rate := p_annual_rate / 12 / 100;
    v_emi := (p_loan_amount * v_monthly_rate * POWER(1 + v_monthly_rate, v_months))
             / (POWER(1 + v_monthly_rate, v_months) - 1);

    RETURN ROUND(v_emi, 2);
END;
/

-- ---------------------------------------------------------------------
-- Scenario 3: HasSufficientBalance - TRUE if account balance >= amount.
-- ---------------------------------------------------------------------
CREATE OR REPLACE FUNCTION HasSufficientBalance (
    p_account_id IN NUMBER,
    p_amount     IN NUMBER
) RETURN BOOLEAN IS
    v_balance NUMBER;
BEGIN
    SELECT Balance INTO v_balance
    FROM   Accounts
    WHERE  AccountID = p_account_id;

    RETURN (v_balance >= p_amount);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN FALSE;
END;
/

-- ---------------------------------------------------------------------
-- Quick tests
-- ---------------------------------------------------------------------
BEGIN
    DBMS_OUTPUT.PUT_LINE('Age of customer 1: ' ||
        CalculateAge(TO_DATE('1985-05-15','YYYY-MM-DD')));

    DBMS_OUTPUT.PUT_LINE('Monthly installment (5000, 5%, 5 yrs): ' ||
        CalculateMonthlyInstallment(5000, 5, 5));

    IF HasSufficientBalance(1, 500) THEN
        DBMS_OUTPUT.PUT_LINE('Account 1 has sufficient balance for 500.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Account 1 does NOT have sufficient balance for 500.');
    END IF;
END;
/
