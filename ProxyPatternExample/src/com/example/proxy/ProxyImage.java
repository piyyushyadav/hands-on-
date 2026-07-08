package com.example.proxy;

public class ProxyImage implements Image {
    private final String fileName;
    private RealImage realImage;

    public ProxyImage(String fileName) {
        this.fileName = fileName;
    }

    @Override
    public void display() {
        // Lazy loading: instantiate RealImage only when display() is first called.
        // Caching: use the already instantiated RealImage for subsequent display() calls.
        if (realImage == null) {
            System.out.println("[Proxy]: RealImage reference is null. Initiating load...");
            realImage = new RealImage(fileName);
        } else {
            System.out.println("[Proxy]: RealImage reference found. Retrieving from cache...");
        }
        realImage.display();
    }
}
