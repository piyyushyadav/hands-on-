package com.example.adapter;

public class StripeGateway {
    public void charge(double amountInCents) {
        System.out.println("Charging amount of " + amountInCents + " cents through Stripe API.");
    }
}
