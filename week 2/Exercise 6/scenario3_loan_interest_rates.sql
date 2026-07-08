-- Exercise 6: Cursors
-- Scenario 3: Update the interest rate for all loans based on a new policy.
-- Policy: 
-- 1. If loan amount > $8,000, reduce interest rate by 0.5% (reward for larger loan).
-- 2. If loan amount <= $8,000, increase interest rate by 0.25% (to cover servicing overhead).

DECLARE
    CURSOR c_loans IS
        SELECT LoanID, CustomerID, LoanAmount, InterestRate
        FROM Loans
        FOR UPDATE;
        
    v_new_rate NUMBER;
    v_updated_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- UPDATING LOAN INTEREST RATES BASED ON NEW POLICY ---');
    
    FOR r_loan IN c_loans LOOP
        -- Calculate new rate according to the policy rules
        IF r_loan.LoanAmount > 8000 THEN
            v_new_rate := r_loan.InterestRate - 0.5;
        ELSE
            v_new_rate := r_loan.InterestRate + 0.25;
        END IF;
        
        -- Apply the update
        UPDATE Loans
        SET InterestRate = v_new_rate
        WHERE CURRENT OF c_loans;
        
        v_updated_count := v_updated_count + 1;
        DBMS_OUTPUT.PUT_LINE('Loan ID: ' || r_loan.LoanID || ' | Loan Amount: $' || r_loan.LoanAmount || 
                             ' | Old Rate: ' || r_loan.InterestRate || '%' || 
                             ' | New Rate: ' || v_new_rate || '%');
    END LOOP;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('---------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Successfully updated interest rates for ' || v_updated_count || ' loan(s).');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error updating loan interest rates: ' || SQLERRM);
END;
/
