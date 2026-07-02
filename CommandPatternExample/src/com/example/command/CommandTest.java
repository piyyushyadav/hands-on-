package com.example.command;

public class CommandTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Command Pattern ---");

        // Set up the receiver
        Light livingRoomLight = new Light();

        // Create concrete command objects and bind them to the receiver
        Command lightOn = new LightOnCommand(livingRoomLight);
        Command lightOff = new LightOffCommand(livingRoomLight);

        // Set up the invoker
        RemoteControl remote = new RemoteControl();

        // Turn Light On
        System.out.println("\n[Action: Turn On living room light]");
        remote.setCommand(lightOn);
        remote.pressButton();

        // Turn Light Off
        System.out.println("\n[Action: Turn Off living room light]");
        remote.setCommand(lightOff);
        remote.pressButton();

        // Testing unassigned remote button
        System.out.println("\n[Action: Press button without setting command]");
        remote.setCommand(null);
        remote.pressButton();
    }
}
