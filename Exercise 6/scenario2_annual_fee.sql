-- Exercise 6: Cursors
-- Scenario 2: Apply an annual maintenance fee to all accounts.

DECLARE
    -- Explicit cursor to fetch all accounts for update
    CURSOR c_accounts IS
        SELECT AccountID, Balance, CustomerID
        FROM Accounts
        FOR UPDATE;
        
    c_annual_fee CONSTANT NUMBER := 15.00; -- Fee amount
    v_updated_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- APPLYING ANNUAL MAINTENANCE FEE ---');
    
    FOR r_acc IN c_accounts LOOP
        -- Deduct the fee
        UPDATE Accounts
        SET Balance = Balance - c_annual_fee,
            LastModified = SYSDATE
        WHERE CURRENT OF c_accounts;
        
        -- Insert a transaction record for auditing purposes
        -- Fetch next TransactionID
        DECLARE
            v_next_tx NUMBER;
        BEGIN
            SELECT NVL(MAX(TransactionID), 0) + 1 INTO v_next_tx FROM Transactions;
            
            INSERT INTO Transactions (TransactionID, AccountID, TransactionDate, Amount, TransactionType)
            VALUES (v_next_tx, r_acc.AccountID, SYSDATE, c_annual_fee, 'Withdrawal');
        END;
        
        v_updated_count := v_updated_count + 1;
        DBMS_OUTPUT.PUT_LINE('Account ID: ' || r_acc.AccountID || ' | Old Balance: $' || r_acc.Balance || 
                             ' | New Balance: $' || (r_acc.Balance - c_annual_fee));
    END LOOP;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('---------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Successfully applied annual fee of $' || c_annual_fee || ' to ' || v_updated_count || ' account(s).');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error applying annual fee: ' || SQLERRM);
END;
/
