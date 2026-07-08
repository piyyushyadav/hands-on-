package com.example.observer;

public class WebApp implements Observer {
    private final String clientName;

    public WebApp(String clientName) {
        this.clientName = clientName;
    }

    @Override
    public void update(String stockName, double stockPrice) {
        System.out.println("[Web App: " + clientName + "] Real-time Stock Display - " + stockName + ": $" + stockPrice);
    }

    @Override
    public String toString() {
        return "WebApp (" + clientName + ")";
    }
}
