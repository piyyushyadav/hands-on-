package com.example.singleton;

public class Logger {
    // Private static instance of Logger
    private static Logger instance;

    // Private constructor to prevent instantiation from outside the class
    private Logger() {
        System.out.println("Logger initialized.");
    }

    // Public static method to get the single instance of Logger (thread-safe using lazy loading)
    public static synchronized Logger getInstance() {
        if (instance == null) {
            instance = new Logger();
        }
        return instance;
    }

    // Example log method to simulate logging activity
    public void log(String message) {
        System.out.println("[LOG]: " + message);
    }
}
