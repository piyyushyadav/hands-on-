package com.example.di;

public class DependencyInjectionTest {
    public static void main(String[] args) {
        System.out.println("--- Testing Dependency Injection ---");

        // 1. Create dependencies
        CustomerRepository repository = new CustomerRepositoryImpl();

        // 2. Inject repository dependency into CustomerService
        CustomerService service = new CustomerService(repository);

        // 3. Test retrieving existing customers
        System.out.println("\n[Testing query for customer ID: 1]");
        service.showCustomerDetails("1");

        System.out.println("\n[Testing query for customer ID: 3]");
        service.showCustomerDetails("3");

        // 4. Test retrieving non-existent customer
        System.out.println("\n[Testing query for customer ID: 99]");
        service.showCustomerDetails("99");
    }
}
