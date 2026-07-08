-- Exercise 5: Triggers
-- Scenario 2: Maintain an audit log for all transactions.

CREATE OR REPLACE TRIGGER LogTransaction
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    INSERT INTO AuditLog (
        TransactionID, 
        AccountID, 
        TransactionDate, 
        Amount, 
        TransactionType, 
        LogDate
    ) VALUES (
        :new.TransactionID,
        :new.AccountID,
        :new.TransactionDate,
        :new.Amount,
        :new.TransactionType,
        SYSDATE
    );
END;
/
