-- Exercise 7: Packages
-- Scenario 3: Group all account-related operations into a package.

CREATE OR REPLACE PACKAGE AccountOperations IS
    PROCEDURE OpenAccount (
        p_account_id      IN NUMBER,
        p_customer_id     IN NUMBER,
        p_account_type    IN VARCHAR2,
        p_initial_balance IN NUMBER
    );
    
    PROCEDURE CloseAccount (
        p_account_id IN NUMBER
    );
    
    FUNCTION GetTotalBalance (
        p_customer_id IN NUMBER
    ) RETURN NUMBER;
END AccountOperations;
/

CREATE OR REPLACE PACKAGE BODY AccountOperations IS

    PROCEDURE OpenAccount (
        p_account_id      IN NUMBER,
        p_customer_id     IN NUMBER,
        p_account_type    IN VARCHAR2,
        p_initial_balance IN NUMBER
    ) IS
        v_cust_exists NUMBER;
    BEGIN
        -- 1. Check if customer exists
        SELECT COUNT(*) INTO v_cust_exists FROM Customers WHERE CustomerID = p_customer_id;
        IF v_cust_exists = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Error: Customer ID ' || p_customer_id || ' does not exist. Cannot open account.');
            RETURN;
        END IF;

        -- 2. Insert the new account
        INSERT INTO Accounts (AccountID, CustomerID, AccountType, Balance, LastModified)
        VALUES (p_account_id, p_customer_id, p_account_type, p_initial_balance, SYSDATE);
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Success: Account ' || p_account_id || ' (' || p_account_type || ') opened for Customer ID ' || p_customer_id);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Error: Account ID ' || p_account_id || ' already exists.');
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Error in OpenAccount: ' || SQLERRM);
    END OpenAccount;

    PROCEDURE CloseAccount (
        p_account_id IN NUMBER
    ) IS
        v_exists NUMBER;
    BEGIN
        -- 1. Verify account exists
        SELECT COUNT(*) INTO v_exists FROM Accounts WHERE AccountID = p_account_id;
        IF v_exists = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Error: Account ID ' || p_account_id || ' does not exist.');
            RETURN;
        END IF;

        -- 2. First, delete associated transactions to satisfy foreign key constraints
        DELETE FROM Transactions WHERE AccountID = p_account_id;
        
        -- 3. Delete the account
        DELETE FROM Accounts WHERE AccountID = p_account_id;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Success: Account ID ' || p_account_id || ' and its transaction history have been closed.');
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Error in CloseAccount: ' || SQLERRM);
    END CloseAccount;

    FUNCTION GetTotalBalance (
        p_customer_id IN NUMBER
    ) RETURN NUMBER IS
        v_total_balance NUMBER;
        v_cust_exists   NUMBER;
    BEGIN
        -- 1. Check if customer exists
        SELECT COUNT(*) INTO v_cust_exists FROM Customers WHERE CustomerID = p_customer_id;
        IF v_cust_exists = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Warning: Customer ID ' || p_customer_id || ' not found.');
            RETURN NULL;
        END IF;

        -- 2. Fetch sum of balance across all accounts for the customer
        SELECT SUM(Balance) INTO v_total_balance
        FROM Accounts
        WHERE CustomerID = p_customer_id;
        
        -- If customer exists but has no accounts, SUM is NULL. Return 0.
        RETURN NVL(v_total_balance, 0);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error in GetTotalBalance: ' || SQLERRM);
            RETURN NULL;
    END GetTotalBalance;

END AccountOperations;
/
