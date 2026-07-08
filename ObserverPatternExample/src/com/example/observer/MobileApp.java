package com.example.observer;

public class MobileApp implements Observer {
    private final String appName;

    public MobileApp(String appName) {
        this.appName = appName;
    }

    @Override
    public void update(String stockName, double stockPrice) {
        System.out.println("[Mobile App: " + appName + "] Stock Price Update - " + stockName + ": $" + stockPrice);
    }

    @Override
    public String toString() {
        return "MobileApp (" + appName + ")";
    }
}
