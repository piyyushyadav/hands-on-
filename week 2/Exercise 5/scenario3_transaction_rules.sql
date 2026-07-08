-- Exercise 5: Triggers
-- Scenario 3: Enforce business rules on deposits and withdrawals.

CREATE OR REPLACE TRIGGER CheckTransactionRules
BEFORE INSERT ON Transactions
FOR EACH ROW
DECLARE
    v_balance NUMBER;
BEGIN
    -- Rule 1: Ensure deposits are positive
    IF :new.TransactionType = 'Deposit' THEN
        IF :new.Amount <= 0 OR :new.Amount IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'Invalid Transaction: Deposit amount must be positive. Provided: ' || :new.Amount);
        END IF;
    END IF;

    -- Rule 2: Ensure withdrawals do not exceed account balance and are positive
    IF :new.TransactionType = 'Withdrawal' THEN
        IF :new.Amount <= 0 OR :new.Amount IS NULL THEN
            RAISE_APPLICATION_ERROR(-20002, 'Invalid Transaction: Withdrawal amount must be positive. Provided: ' || :new.Amount);
        END IF;

        -- Fetch the current balance of the account
        SELECT Balance INTO v_balance
        FROM Accounts
        WHERE AccountID = :new.AccountID;

        IF :new.Amount > v_balance THEN
            RAISE_APPLICATION_ERROR(-20003, 'Invalid Transaction: Insufficient balance in Account ID ' || :new.AccountID || 
                                             '. Balance: $' || v_balance || ', Withdrawal requested: $' || :new.Amount);
        END IF;
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20004, 'Invalid Transaction: Account ID ' || :new.AccountID || ' does not exist.');
    WHEN OTHERS THEN
        -- Re-raise custom application errors, else generic
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(-20999, 'System Error checking transaction rules: ' || SQLERRM);
        END IF;
END;
/
