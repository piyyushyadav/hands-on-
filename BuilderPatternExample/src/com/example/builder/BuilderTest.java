package com.example.builder;

public class BuilderTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Builder Pattern ---");

        // 1. Basic computer configuration (only required parameters)
        Computer basicComputer = new Computer.Builder("500 GB HDD", "8 GB RAM")
                .build();
        System.out.println("\n[Basic PC Configuration]");
        System.out.println(basicComputer);

        // 2. High-end gaming computer configuration (fully configured optional parameters)
        Computer gamingComputer = new Computer.Builder("1 TB NVMe SSD", "32 GB DDR5 RAM")
                .setCPU("Intel Core i9-13900K")
                .setGraphicsCardEnabled(true)
                .setBluetoothEnabled(true)
                .setOS("Windows 11 Pro")
                .build();
        System.out.println("\n[Gaming PC Configuration]");
        System.out.println(gamingComputer);

        // 3. Workstation configuration (some optional parameters configured)
        Computer officeComputer = new Computer.Builder("256 GB SSD", "16 GB DDR4 RAM")
                .setCPU("AMD Ryzen 5")
                .setOS("Ubuntu Linux 22.04 LTS")
                .build();
        System.out.println("\n[Office Workstation Configuration]");
        System.out.println(officeComputer);
    }
}
