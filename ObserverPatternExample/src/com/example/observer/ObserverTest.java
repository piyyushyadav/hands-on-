package com.example.observer;

public class ObserverTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Observer Pattern ---");

        StockMarket stockMarket = new StockMarket();

        // Instantiate concrete observers
        Observer mobileApp = new MobileApp("TradingPro-v1");
        Observer webApp = new WebApp("AdminDashboard");

        // Register observers
        System.out.println("\n[Registering Observers]");
        stockMarket.registerObserver(mobileApp);
        stockMarket.registerObserver(webApp);

        // Update stock prices - both observers should receive updates
        System.out.println("\n[Updating Stock: Apple]");
        stockMarket.setStockData("AAPL", 182.50);

        System.out.println("\n[Updating Stock: Google]");
        stockMarket.setStockData("GOOGL", 170.25);

        // Deregister Web App
        System.out.println("\n[Deregistering WebApp Observer]");
        stockMarket.deregisterObserver(webApp);

        // Update stock price again - only Mobile App should receive updates
        System.out.println("\n[Updating Stock: Microsoft]");
        stockMarket.setStockData("MSFT", 415.80);
    }
}
