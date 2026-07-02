package com.example.factory;

public class FactoryMethodTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Factory Method Pattern ---");

        // Instantiating factories
        DocumentFactory wordFactory = new WordDocumentFactory();
        DocumentFactory pdfFactory = new PdfDocumentFactory();
        DocumentFactory excelFactory = new ExcelDocumentFactory();

        // Creating and processing documents
        System.out.println("\n[Testing Word Factory]");
        wordFactory.openAndCloseDocument();

        System.out.println("\n[Testing PDF Factory]");
        pdfFactory.openAndCloseDocument();

        System.out.println("\n[Testing Excel Factory]");
        excelFactory.openAndCloseDocument();
    }
}
