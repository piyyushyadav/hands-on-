package com.example.builder;

public class Computer {
    // Required attributes
    private final String HDD;
    private final String RAM;
    
    // Optional attributes
    private final boolean isGraphicsCardEnabled;
    private final boolean isBluetoothEnabled;
    private final String CPU;
    private final String OS;

    // Private constructor that takes the Builder as a parameter
    private Computer(Builder builder) {
        this.HDD = builder.HDD;
        this.RAM = builder.RAM;
        this.isGraphicsCardEnabled = builder.isGraphicsCardEnabled;
        this.isBluetoothEnabled = builder.isBluetoothEnabled;
        this.CPU = builder.CPU;
        this.OS = builder.OS;
    }

    // Getters
    public String getHDD() {
        return HDD;
    }

    public String getRAM() {
        return RAM;
    }

    public boolean isGraphicsCardEnabled() {
        return isGraphicsCardEnabled;
    }

    public boolean isBluetoothEnabled() {
        return isBluetoothEnabled;
    }

    public String getCPU() {
        return CPU;
    }

    public String getOS() {
        return OS;
    }

    @Override
    public String toString() {
        return "Computer [" +
                "CPU='" + CPU + '\'' +
                ", RAM='" + RAM + '\'' +
                ", HDD='" + HDD + '\'' +
                ", GraphicsCardEnabled=" + isGraphicsCardEnabled +
                ", BluetoothEnabled=" + isBluetoothEnabled +
                ", OS='" + OS + '\'' +
                ']';
    }

    // Static nested Builder class
    public static class Builder {
        // Required attributes
        private final String HDD;
        private final String RAM;
        
        // Optional attributes with default values
        private boolean isGraphicsCardEnabled = false;
        private boolean isBluetoothEnabled = false;
        private String CPU = "Intel Core i3";
        private String OS = "Windows 11 Home";

        // Constructor for required attributes
        public Builder(String HDD, String RAM) {
            this.HDD = HDD;
            this.RAM = RAM;
        }

        // Methods to set optional attributes
        public Builder setGraphicsCardEnabled(boolean isGraphicsCardEnabled) {
            this.isGraphicsCardEnabled = isGraphicsCardEnabled;
            return this;
        }

        public Builder setBluetoothEnabled(boolean isBluetoothEnabled) {
            this.isBluetoothEnabled = isBluetoothEnabled;
            return this;
        }

        public Builder setCPU(String CPU) {
            this.CPU = CPU;
            return this;
        }

        public Builder setOS(String OS) {
            this.OS = OS;
            return this;
        }

        // Build method to construct and return the Computer instance
        public Computer build() {
            return new Computer(this);
        }
    }
}
