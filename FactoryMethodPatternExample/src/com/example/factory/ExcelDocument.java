package com.example.factory;

public class ExcelDocument implements Document {
    @Override
    public void open() {
        System.out.println("Opening Excel document (.xlsx)...");
    }

    @Override
    public void close() {
        System.out.println("Saving and closing Excel spreadsheet.");
    }
}
