package com.example.di;

import java.util.HashMap;
import java.util.Map;

public class CustomerRepositoryImpl implements CustomerRepository {
    private final Map<String, String> customers = new HashMap<>();

    public CustomerRepositoryImpl() {
        // Initialize mock data
        customers.put("1", "Alice Johnson");
        customers.put("2", "Bob Smith");
        customers.put("3", "Charlie Brown");
    }

    @Override
    public String findCustomerById(String id) {
        return customers.get(id);
    }
}
