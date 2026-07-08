package com.library;

import com.library.service.BookService;
import org.springframework.context.support.ClassPathXmlApplicationContext;

public class LibraryManagementApplication {
    public static void main(String[] args) {
        System.out.println("==================================================");
        System.out.println("   TESTING XML-BASED CONFIGURATION (Exercises 1-5, 7, 8)");
        System.out.println("==================================================");
        
        // 1. Load context from applicationContext.xml
        ClassPathXmlApplicationContext xmlContext = new ClassPathXmlApplicationContext("applicationContext.xml");
        
        System.out.println("\n--- Testing Constructor Injection ---");
        BookService serviceConstructor = (BookService) xmlContext.getBean("bookServiceConstructor");
        System.out.println("Books: " + serviceConstructor.listBooks());
        
        System.out.println("\n--- Testing Setter Injection ---");
        BookService serviceSetter = (BookService) xmlContext.getBean("bookServiceSetter");
        System.out.println("Books: " + serviceSetter.listBooks());
        
        xmlContext.close();

        System.out.println("\n==================================================");
        System.out.println("   TESTING ANNOTATION-BASED CONFIGURATION (Exercise 6)");
        System.out.println("==================================================");
        
        // 2. Load context from applicationContext-annotations.xml
        ClassPathXmlApplicationContext annotationContext = new ClassPathXmlApplicationContext("applicationContext-annotations.xml");
        
        // The bean name of BookService when registered via @Service scanner will be "bookService"
        BookService serviceAnnotated = (BookService) annotationContext.getBean("bookService");
        System.out.println("\n--- Testing Annotation Injection ---");
        System.out.println("Books: " + serviceAnnotated.listBooks());
        
        annotationContext.close();
        System.out.println("==================================================");
    }
}
