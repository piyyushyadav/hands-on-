package com.example.decorator;

public class DecoratorTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Decorator Pattern ---");

        String alarmMessage = "CRITICAL: Server database is offline!";

        // 1. Basic Notifier (Email only)
        System.out.println("\n[Scenario 1: Base Email Notification]");
        Notifier notifier = new EmailNotifier();
        notifier.send(alarmMessage);

        // 2. Wrap Email with SMS
        System.out.println("\n[Scenario 2: Email + SMS Notifications]");
        Notifier smsNotifier = new SMSNotifierDecorator(notifier);
        smsNotifier.send(alarmMessage);

        // 3. Wrap Email + SMS with Slack
        System.out.println("\n[Scenario 3: Email + SMS + Slack Notifications]");
        Notifier allChannelsNotifier = new SlackNotifierDecorator(smsNotifier);
        allChannelsNotifier.send(alarmMessage);
    }
}
