package com.library.service;

import com.library.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class BookService {
    private BookRepository bookRepository;

    // Default constructor for setter injection
    public BookService() {
        System.out.println("BookService: Default constructor called.");
    }

    // Constructor injection
    public BookService(BookRepository bookRepository) {
        System.out.println("BookService: Constructor injection constructor called.");
        this.bookRepository = bookRepository;
    }

    // Setter injection
    @Autowired
    public void setBookRepository(BookRepository bookRepository) {
        System.out.println("BookService: Setter injection method called (setBookRepository).");
        this.bookRepository = bookRepository;
    }

    public List<String> listBooks() {
        System.out.println("BookService: Listing books...");
        return bookRepository.getBooks();
    }
}
