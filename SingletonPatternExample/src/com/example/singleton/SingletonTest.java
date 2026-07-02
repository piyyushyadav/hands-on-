package com.example.singleton;

public class SingletonTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Singleton Pattern ---");

        // Retrieve two references to the Logger instance
        Logger logger1 = Logger.getInstance();
        Logger logger2 = Logger.getInstance();

        // Log messages using both references
        logger1.log("This is logging via reference 1.");
        logger2.log("This is logging via reference 2.");

        // Verify that both references point to the exact same object
        System.out.println("Are logger1 and logger2 the same instance? " + (logger1 == logger2));

        if (logger1 == logger2) {
            System.out.println("SUCCESS: Singleton pattern holds. Only one instance of Logger exists.");
        } else {
            System.out.println("FAILURE: Singleton pattern violated. Multiple instances of Logger exist.");
        }
    }
}
