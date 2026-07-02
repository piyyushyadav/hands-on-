package com.example.strategy;

public class StrategyTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Strategy Pattern ---");

        PaymentContext context = new PaymentContext();

        // 1. Customer decides to pay using Credit Card
        System.out.println("\n[Scenario 1: Customer pays using Credit Card]");
        context.setPaymentStrategy(new CreditCardPayment("1234-5678-9876-5432", "Alice Smith"));
        context.executePayment(75.50);

        // 2. Customer changes mind and decides to pay using PayPal
        System.out.println("\n[Scenario 2: Customer switches to PayPal]");
        context.setPaymentStrategy(new PayPalPayment("alice.smith@example.com"));
        context.executePayment(120.00);

        // 3. No Strategy selected error check
        System.out.println("\n[Scenario 3: No payment strategy set]");
        PaymentContext emptyContext = new PaymentContext();
        emptyContext.executePayment(10.00);
    }
}
