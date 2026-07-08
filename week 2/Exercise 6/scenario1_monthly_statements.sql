-- Exercise 6: Cursors
-- Scenario 1: Generate monthly statements for all customers by retrieving transactions for the current month.

DECLARE
    -- Explicit cursor to fetch transactions for the current month, grouped by customer and account
    CURSOR c_statements IS
        SELECT c.CustomerID, c.Name AS CustomerName, a.AccountID, a.AccountType, 
               t.TransactionID, t.TransactionDate, t.Amount, t.TransactionType
        FROM Customers c
        JOIN Accounts a ON c.CustomerID = a.CustomerID
        JOIN Transactions t ON a.AccountID = t.AccountID
        WHERE t.TransactionDate >= TRUNC(SYSDATE, 'MM')
          AND t.TransactionDate < ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1)
        ORDER BY c.CustomerID, a.AccountID, t.TransactionDate;
        
    v_prev_customer_id Customers.CustomerID%TYPE := -1;
    v_prev_account_id  Accounts.AccountID%TYPE := -1;
    v_has_records      BOOLEAN := FALSE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('================================================================');
    DBMS_OUTPUT.PUT_LINE('                MONTHLY TRANSACTION STATEMENTS                  ');
    DBMS_OUTPUT.PUT_LINE('                Month: ' || TO_CHAR(SYSDATE, 'Month YYYY'));
    DBMS_OUTPUT.PUT_LINE('================================================================');

    FOR r_tx IN c_statements LOOP
        v_has_records := TRUE;
        
        -- Print customer header when customer changes
        IF r_tx.CustomerID != v_prev_customer_id THEN
            IF v_prev_customer_id != -1 THEN
                DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------');
            END IF;
            DBMS_OUTPUT.PUT_LINE('Customer: ' || r_tx.CustomerName || ' (ID: ' || r_tx.CustomerID || ')');
            v_prev_customer_id := r_tx.CustomerID;
            v_prev_account_id := -1; -- Reset account ID for new customer
        END IF;
        
        -- Print account header when account changes
        IF r_tx.AccountID != v_prev_account_id THEN
            DBMS_OUTPUT.PUT_LINE('  Account ID: ' || r_tx.AccountID || ' (' || r_tx.AccountType || ')');
            v_prev_account_id := r_tx.AccountID;
            DBMS_OUTPUT.PUT_LINE('    Date         TxID     Type         Amount');
            DBMS_OUTPUT.PUT_LINE('    ----------   -----    ----------   ----------');
        END IF;
        
        -- Print transaction detail
        DBMS_OUTPUT.PUT_LINE('    ' || TO_CHAR(r_tx.TransactionDate, 'YYYY-MM-DD') || 
                             '   ' || LPAD(r_tx.TransactionID, 5) || 
                             '    ' || RPAD(r_tx.TransactionType, 10) || 
                             '   $' || LPAD(TO_CHAR(r_tx.Amount, '99990.99'), 9));
    END LOOP;

    IF NOT v_has_records THEN
        DBMS_OUTPUT.PUT_LINE('No transactions found for the current month.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('================================================================');
    END IF;
END;
/
