package com.example.di;

public class CustomerService {
    private final CustomerRepository customerRepository;

    // Dependency injection via constructor (Constructor Injection)
    public CustomerService(CustomerRepository customerRepository) {
        this.customerRepository = customerRepository;
    }

    public void showCustomerDetails(String id) {
        System.out.println("[CustomerService]: Fetching details for Customer ID: " + id);
        String customerName = customerRepository.findCustomerById(id);
        if (customerName != null) {
            System.out.println("Customer Name: " + customerName);
        } else {
            System.out.println("Customer with ID " + id + " not found.");
        }
    }
}
