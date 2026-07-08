-- Exercise 3: Stored Procedures
-- Scenario 1: Process monthly interest (1%) for all savings accounts.

CREATE OR REPLACE PROCEDURE ProcessMonthlyInterest IS
    v_rows_updated NUMBER := 0;
BEGIN
    -- Update balance for all savings accounts by adding 1% interest
    UPDATE Accounts
    SET Balance = Balance * 1.01,
        LastModified = SYSDATE
    WHERE AccountType = 'Savings';
    
    v_rows_updated := SQL%ROWCOUNT;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Success: Monthly interest applied to ' || v_rows_updated || ' savings account(s).');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error processing monthly interest: ' || SQLERRM);
END ProcessMonthlyInterest;
/
