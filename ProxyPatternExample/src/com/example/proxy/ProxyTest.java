package com.example.proxy;

public class ProxyTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Proxy Pattern ---");

        // The image object is created as a Proxy, the actual heavy image is not loaded yet
        Image image = new ProxyImage("high_res_panoramic_landscape.jpg");
        System.out.println("ProxyImage object created. Actual image has not been loaded.");

        // First call: Expecting lazy load from remote server and display
        System.out.println("\n[1st Call to display()]");
        image.display();

        // Second call: Expecting retrieval from cache, no network loading message should appear
        System.out.println("\n[2nd Call to display()]");
        image.display();
    }
}
