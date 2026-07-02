package com.example.factory;

public abstract class DocumentFactory {
    // Factory method that concrete subclasses must implement
    public abstract Document createDocument();

    // Helper method to work with the document
    public void openAndCloseDocument() {
        Document doc = createDocument();
        doc.open();
        doc.close();
    }
}
