-- Exercise 4: Functions
-- Scenario 2: Calculate the monthly installment (EMI) for a loan.

CREATE OR REPLACE FUNCTION CalculateMonthlyInstallment (
    p_loan_amount      IN NUMBER,
    p_interest_rate    IN NUMBER, -- Annual interest rate, e.g., 5.0 for 5%
    p_duration_years   IN NUMBER  -- Duration in years
) RETURN NUMBER IS
    v_monthly_installment NUMBER;
    v_monthly_rate        NUMBER;
    v_total_months        NUMBER;
BEGIN
    -- Check for invalid inputs
    IF p_loan_amount <= 0 OR p_duration_years <= 0 OR p_loan_amount IS NULL OR p_duration_years IS NULL THEN
        RETURN 0;
    END IF;

    v_total_months := p_duration_years * 12;

    -- If interest rate is 0 or null, simple division
    IF p_interest_rate IS NULL OR p_interest_rate = 0 THEN
        RETURN ROUND(p_loan_amount / v_total_months, 2);
    END IF;

    -- Monthly interest rate (annual rate / 12 / 100)
    v_monthly_rate := p_interest_rate / 1200;

    -- Formula: EMI = P * r * (1 + r)^n / ((1 + r)^n - 1)
    v_monthly_installment := p_loan_amount * v_monthly_rate * 
                             POWER(1 + v_monthly_rate, v_total_months) / 
                             (POWER(1 + v_monthly_rate, v_total_months) - 1);

    RETURN ROUND(v_monthly_installment, 2);
EXCEPTION
    WHEN OTHERS THEN
        RETURN 0;
END CalculateMonthlyInstallment;
/
