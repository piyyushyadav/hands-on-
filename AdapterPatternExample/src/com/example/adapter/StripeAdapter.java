package com.example.adapter;

public class StripeAdapter implements PaymentProcessor {
    private final StripeGateway stripeGateway;

    public StripeAdapter(StripeGateway stripeGateway) {
        this.stripeGateway = stripeGateway;
    }

    @Override
    public void processPayment(double amount) {
        // Adapt target call processPayment (in dollars) to StripeGateway charge (in cents)
        double amountInCents = amount * 100.0;
        stripeGateway.charge(amountInCents);
    }
}
