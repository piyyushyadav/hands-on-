package com.example.adapter;

public class PayPalAdapter implements PaymentProcessor {
    private final PayPalGateway payPalGateway;

    public PayPalAdapter(PayPalGateway payPalGateway) {
        this.payPalGateway = payPalGateway;
    }

    @Override
    public void processPayment(double amount) {
        // Adapt target call processPayment to PayPalGateway makePayment
        payPalGateway.makePayment(amount);
    }
}
