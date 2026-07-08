-- Exercise 1: Control Structures
-- Scenario 3: Send reminders to customers whose loans are due within the next 30 days.

DECLARE
    CURSOR c_due_loans IS
        SELECT l.LoanID, c.Name, c.CustomerID, l.LoanAmount, l.EndDate
        FROM Loans l
        JOIN Customers c ON l.CustomerID = c.CustomerID
        WHERE l.EndDate >= TRUNC(SYSDATE) 
          AND l.EndDate <= TRUNC(SYSDATE) + 30;
          
    v_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- LOAN DUE REMINDERS ---');
    FOR r_loan IN c_due_loans LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE('Reminder: Customer ' || r_loan.Name || ' (ID: ' || r_loan.CustomerID || 
                             ') has loan ID ' || r_loan.LoanID || ' of amount $' || r_loan.LoanAmount || 
                             ' due on ' || TO_CHAR(r_loan.EndDate, 'YYYY-MM-DD') || '. Please make payments soon.');
    END LOOP;
    
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No loans are due within the next 30 days.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Total reminders sent: ' || v_count);
    END IF;
END;
/
