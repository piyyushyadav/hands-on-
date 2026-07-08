-- Exercise 3: Stored Procedures
-- Scenario 2: Update employee salary in a given department by a bonus percentage.

CREATE OR REPLACE PROCEDURE UpdateEmployeeBonus (
    p_department       IN VARCHAR2,
    p_bonus_percentage IN NUMBER
) IS
    v_rows_updated NUMBER := 0;
    invalid_bonus  EXCEPTION;
BEGIN
    -- Validate bonus percentage (must be positive and reasonable)
    IF p_bonus_percentage < 0 OR p_bonus_percentage IS NULL THEN
        RAISE invalid_bonus;
    END IF;

    -- Update salaries for employees in the given department
    UPDATE Employees
    SET Salary = Salary * (1 + p_bonus_percentage / 100)
    WHERE Department = p_department;
    
    v_rows_updated := SQL%ROWCOUNT;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Success: Applied ' || p_bonus_percentage || '% bonus to ' || 
                         v_rows_updated || ' employee(s) in the ' || p_department || ' department.');

EXCEPTION
    WHEN invalid_bonus THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Bonus percentage must be positive. Provided: ' || p_bonus_percentage);
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error updating employee bonus: ' || SQLERRM);
END UpdateEmployeeBonus;
/
