-- Exercise 3: Stored Procedures
-- Scenario 3: Transfer funds between accounts with prior balance validation.

CREATE OR REPLACE PROCEDURE TransferFunds (
    p_source_account IN NUMBER,
    p_dest_account   IN NUMBER,
    p_amount         IN NUMBER
) IS
    v_source_balance NUMBER;
    v_source_exists  NUMBER;
    v_dest_exists    NUMBER;
    
    insufficient_balance EXCEPTION;
    invalid_transfer_amt EXCEPTION;
    account_not_found    EXCEPTION;
BEGIN
    -- 1. Validate transfer amount
    IF p_amount <= 0 OR p_amount IS NULL THEN
        RAISE invalid_transfer_amt;
    END IF;

    -- 2. Verify both accounts exist and get source balance
    SELECT COUNT(*) INTO v_source_exists FROM Accounts WHERE AccountID = p_source_account;
    SELECT COUNT(*) INTO v_dest_exists FROM Accounts WHERE AccountID = p_dest_account;
    
    IF v_source_exists = 0 OR v_dest_exists = 0 THEN
        RAISE account_not_found;
    END IF;

    SELECT Balance INTO v_source_balance
    FROM Accounts
    WHERE AccountID = p_source_account
    FOR UPDATE; -- Lock source account

    -- 3. Check for sufficient balance
    IF v_source_balance < p_amount THEN
        RAISE insufficient_balance;
    END IF;

    -- 4. Perform the debit and credit operations
    UPDATE Accounts
    SET Balance = Balance - p_amount, LastModified = SYSDATE
    WHERE AccountID = p_source_account;

    UPDATE Accounts
    SET Balance = Balance + p_amount, LastModified = SYSDATE
    WHERE AccountID = p_dest_account;

    -- Insert Transaction Log records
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

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Success: Transferred $' || p_amount || ' from Account ID ' || 
                         p_source_account || ' to Account ID ' || p_dest_account);

EXCEPTION
    WHEN invalid_transfer_amt THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Transfer amount must be positive.');
    WHEN account_not_found THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Source or Destination account not found.');
    WHEN insufficient_balance THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Insufficient balance. Source Account ID ' || p_source_account || 
                             ' has $' || v_source_balance || '. Transfer of $' || p_amount || ' rejected.');
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error executing TransferFunds: ' || SQLERRM);
END TransferFunds;
/
