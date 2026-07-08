-- Exercise 1: Control Structures
-- Scenario 1: Apply a 1% discount to loan interest rates for customers above 60 years old.

DECLARE
    CURSOR c_customers IS
        SELECT CustomerID, Name, DOB 
        FROM Customers;
    
    v_age NUMBER;
    v_loans_updated NUMBER := 0;
BEGIN
    FOR r_cust IN c_customers LOOP
        -- Calculate age in years
        IF r_cust.DOB IS NOT NULL THEN
            v_age := TRUNC(MONTHS_BETWEEN(SYSDATE, r_cust.DOB) / 12);
            
            -- Check if age is above 60
            IF v_age > 60 THEN
                -- Apply a 1% discount to their current loans
                UPDATE Loans
                SET InterestRate = InterestRate - 1
                WHERE CustomerID = r_cust.CustomerID;
                
                v_loans_updated := v_loans_updated + SQL%ROWCOUNT;
                
                DBMS_OUTPUT.PUT_LINE('Customer ' || r_cust.Name || ' (Age: ' || v_age || 
                                     ') eligible. Discount applied to ' || SQL%ROWCOUNT || ' loan(s).');
            END IF;
        END IF;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total loans updated with age discount: ' || v_loans_updated);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
