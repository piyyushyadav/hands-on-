-- Exercise 2: Error Handling
-- Scenario 2: Manage errors when updating employee salaries.

CREATE OR REPLACE PROCEDURE UpdateSalary (
    p_employee_id IN NUMBER,
    p_percentage  IN NUMBER
) IS
    v_old_salary NUMBER;
    v_new_salary NUMBER;
    
    employee_not_found EXCEPTION;
    invalid_percentage EXCEPTION;
BEGIN
    -- 1. Validate percentage
    IF p_percentage < -100 OR p_percentage IS NULL THEN
        RAISE invalid_percentage;
    END IF;

    -- 2. Check if employee exists and fetch current salary
    BEGIN
        SELECT Salary INTO v_old_salary
        FROM Employees
        WHERE EmployeeID = p_employee_id
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE employee_not_found;
    END;

    -- 3. Perform update
    UPDATE Employees
    SET Salary = Salary * (1 + p_percentage / 100)
    WHERE EmployeeID = p_employee_id;
    
    -- Fetch new salary to display
    SELECT Salary INTO v_new_salary
    FROM Employees
    WHERE EmployeeID = p_employee_id;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Success: Salary for Employee ID ' || p_employee_id || 
                         ' updated from $' || v_old_salary || ' to $' || v_new_salary);

EXCEPTION
    WHEN employee_not_found THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Employee with ID ' || p_employee_id || ' does not exist.');
    WHEN invalid_percentage THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: Invalid percentage value provided: ' || p_percentage);
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Fatal Error in UpdateSalary: ' || SQLERRM);
END UpdateSalary;
/
