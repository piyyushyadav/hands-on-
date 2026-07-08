package com.example.adapter;

public class AdapterTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Adapter Pattern ---");

        double paymentAmount = 150.75; // $150.75

        // Process payment using PayPal
        PayPalGateway payPalGateway = new PayPalGateway();
        PaymentProcessor payPalProcessor = new PayPalAdapter(payPalGateway);
        System.out.println("\n[Testing PayPal Integration]");
        payPalProcessor.processPayment(paymentAmount);

        // Process payment using Stripe
        StripeGateway stripeGateway = new StripeGateway();
        PaymentProcessor stripeProcessor = new StripeAdapter(stripeGateway);
        System.out.println("\n[Testing Stripe Integration]");
        stripeProcessor.processPayment(paymentAmount);
    }
}
