package com.library.repository;

import org.springframework.stereotype.Repository;
import java.util.Arrays;
import java.util.List;

@Repository
public class BookRepository {
    public List<String> getBooks() {
        System.out.println("BookRepository: Fetching books from the database...");
        return Arrays.asList("The Great Gatsby", "1984", "To Kill a Mockingbird");
    }
}
