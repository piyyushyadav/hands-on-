-- Exercise 1: Control Structures
-- Scenario 2: Promote a customer to VIP status based on their balance (> $10,000).

DECLARE
    CURSOR c_customers IS
        SELECT CustomerID, Name, Balance 
        FROM Customers;
        
    v_vip_count NUMBER := 0;
BEGIN
    FOR r_cust IN c_customers LOOP
        IF r_cust.Balance > 10000 THEN
            UPDATE Customers
            SET IsVIP = 'TRUE'
            WHERE CustomerID = r_cust.CustomerID;
            
            v_vip_count := v_vip_count + 1;
            DBMS_OUTPUT.PUT_LINE('Customer ' || r_cust.Name || ' (Balance: $' || r_cust.Balance || ') promoted to VIP.');
        ELSE
            -- Optional: Set to FALSE if balance is below or equal to $10,000
            UPDATE Customers
            SET IsVIP = 'FALSE'
            WHERE CustomerID = r_cust.CustomerID
              AND IsVIP != 'FALSE'; -- Only update if not already FALSE
        END IF;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total customers promoted to VIP: ' || v_vip_count);
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
