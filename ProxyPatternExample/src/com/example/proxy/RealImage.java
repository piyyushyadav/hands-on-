package com.example.proxy;

public class RealImage implements Image {
    private final String fileName;

    public RealImage(String fileName) {
        this.fileName = fileName;
        loadFromRemoteServer();
    }

    private void loadFromRemoteServer() {
        System.out.println("Loading " + fileName + " from remote server (simulating network latency)...");
        try {
            Thread.sleep(1000); // Simulate network loading time
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        System.out.println("Image " + fileName + " successfully loaded and cached in local memory.");
    }

    @Override
    public void display() {
        System.out.println("Displaying Real Image: " + fileName);
    }
}
