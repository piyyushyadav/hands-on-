package com.example.strategy;

public class PayPalPayment implements PaymentStrategy {
    private final String email;

    public PayPalPayment(String email) {
        this.email = email;
    }

    @Override
    public void pay(double amount) {
        System.out.println("Processing payment of $" + amount + " via PayPal.");
        System.out.println("PayPal Account Email: " + email);
    }
}
