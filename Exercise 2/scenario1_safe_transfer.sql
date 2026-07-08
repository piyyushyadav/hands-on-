-- Exercise 2: Error Handling
-- Scenario 1: Handle exceptions during fund transfers between accounts.

CREATE OR REPLACE PROCEDURE SafeTransferFunds (
    p_source_account IN NUMBER,
    p_dest_account   IN NUMBER,
    p_amount         IN NUMBER
) IS
    v_source_balance NUMBER;
    v_dest_exists    NUMBER;
    
    insufficient_funds EXCEPTION;
    invalid_amount     EXCEPTION;
    account_not_found  EXCEPTION;
BEGIN
    -- 1. Validate transfer amount
    IF p_amount <= 0 THEN
        RAISE invalid_amount;
    END IF;

    -- 2. Check if source account exists and fetch balance
    BEGIN
        SELECT Balance INTO v_source_balance
        FROM Accounts
        WHERE AccountID = p_source_account
        FOR UPDATE; -- Lock row for transfer
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE account_not_found;
    END;

    -- 3. Check if destination account exists
    SELECT COUNT(*) INTO v_dest_exists
    FROM Accounts
    WHERE AccountID = p_dest_account;
    
    IF v_dest_exists = 0 THEN
        RAISE account_not_found;
    END IF;

    -- 4. Check for sufficient funds
    IF v_source_balance < p_amount THEN
        RAISE insufficient_funds;
    END IF;

    -- 5. Perform the transfer
    UPDATE Accounts
    SET Balance = Balance - p_amount, LastModified = SYSDATE
    WHERE AccountID = p_source_account;

    UPDATE Accounts
    SET Balance = Balance + p_amount, LastModified = SYSDATE
    WHERE AccountID = p_dest_account;

    -- Record the transactions
    -- Since transaction tracking is important, insert a deposit and withdrawal record.
    -- (We use arbitrary transaction IDs or let database generate them, but since we didn't specify auto-increment for TransactionID in schema, we can generate a new ID via MAX or SEQUENCE. Let's find MAX + 1 or 2).
    DECLARE
        v_next_tx1 NUMBER;
        v_next_tx2 NUMBER;
    BEGIN
        SELECT NVL(MAX(TransactionID), 0) + 1 INTO v_next_tx1 FROM Transactions;
        v_next_tx2 := v_next_tx1 + 1;
        
        INSERT INTO Transactions (TransactionID, AccountID, TransactionDate, Amount, TransactionType)
        VALUES (v_next_tx1, p_source_account, SYSDATE, p_amount, 'Withdrawal');

        INSERT INTO Transactions (TransactionID, AccountID, TransactionDate, Amount, TransactionType)
        VALUES (v_next_tx2, p_dest_account, SYSDATE, p_amount, 'Deposit');
    END;

    -- 6. Commit transaction
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Success: Transferred $' || p_amount || ' from Account ' || p_source_account || ' to Account ' || p_dest_account);

EXCEPTION
    WHEN invalid_amount THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Transfer amount must be positive. Provided: ' || p_amount);
    WHEN account_not_found THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: One or both accounts do not exist. Source: ' || p_source_account || ', Destination: ' || p_dest_account);
    WHEN insufficient_funds THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Insufficient funds in source account ' || p_source_account || 
                             '. Available: $' || v_source_balance || ', Requested: $' || p_amount);
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Fatal Error in SafeTransferFunds: ' || SQLERRM);
END SafeTransferFunds;
/
