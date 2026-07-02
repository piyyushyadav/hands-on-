package com.example.strategy;

public class CreditCardPayment implements PaymentStrategy {
    private final String cardNumber;
    private final String name;

    public CreditCardPayment(String cardNumber, String name) {
        this.cardNumber = cardNumber;
        this.name = name;
    }

    @Override
    public void pay(double amount) {
        System.out.println("Processing payment of $" + amount + " via Credit Card.");
        System.out.println("Card Holder: " + name + " | Card Number: " + maskCardNumber(cardNumber));
    }

    private String maskCardNumber(String number) {
        if (number == null || number.length() < 4) {
            return "****";
        }
        return "****-****-****-" + number.substring(number.length() - 4);
    }
}
