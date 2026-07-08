package com.library;

import com.library.model.Book;
import com.library.repository.BookRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class LibraryManagementSpringBootApplication {

    public static void main(String[] args) {
        SpringApplication.run(LibraryManagementSpringBootApplication.class, args);
    }

    @Bean
    public CommandLineRunner demo(BookRepository repository) {
        return (args) -> {
            repository.save(new Book("The Great Gatsby", "F. Scott Fitzgerald"));
            repository.save(new Book("1984", "George Orwell"));
            repository.save(new Book("To Kill a Mockingbird", "Harper Lee"));
            System.out.println("H2 Database initialized with demo books.");
        };
    }
}
