package com.example.ErrandRunner.entity.customer;
import java.util.List;
import java.util.regex.Pattern;

import org.springframework.stereotype.Service;

import com.example.ErrandRunner.exception.InvalidRequestException;

@Service
public class CustomerService {

    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");

    private final CustomerRepository repository;

    public CustomerService(CustomerRepository repository) {
        this.repository = repository;
    }

    public List<Customer> findAll() {
        return repository.findAll();
    }

    public Customer findById(Long id) {
        return repository.findById(id)
                .orElseThrow(() ->
                        new CustomerNotFoundException(id));
    }

    public Customer create(Customer customer) {
        return repository.save(customer);
    }

    // ---- US-1: Create a profile --------------------------------------------

    /** Validates the sign-up form, then saves a new customer with a hashed password. */
    public Customer register(String name, String email, String password, String address) {
        name = clean(name);
        email = clean(email);
        address = clean(address);

        if (name == null)  throw new InvalidRequestException("Please enter your name.");
        if (email == null) throw new InvalidRequestException("Please enter your email address.");
        if (name.length() > 255 || email.length() > 255 || (address != null && address.length() > 255)) {
            throw new InvalidRequestException("Name, email and address must each be 255 characters or fewer.");
        }
        if (!EMAIL.matcher(email).matches()) {
            throw new InvalidRequestException("Please enter a valid email address, like name@example.com.");
        }
        if (password == null || password.length() < 8) {
            throw new InvalidRequestException("Your password must be at least 8 characters.");
        }
        if (password.length() > 100) {
            throw new InvalidRequestException("Your password must be 100 characters or fewer.");
        }
        if (repository.existsByEmailIgnoreCase(email)) {
            throw new InvalidRequestException("An account with that email already exists. Please use a different email.");
        }

        Customer customer = new Customer();
        customer.setName(name);
        customer.setEmail(email);
        customer.setAddress(address);
        customer.setPassword(PasswordHasher.hash(password));
        return repository.save(customer);
    }

    private static String clean(String s) {
        if (s == null) return null;
        s = s.trim();
        return s.isEmpty() ? null : s;
    }

    public Customer update(Long id, Customer updated) {

        Customer existing = findById(id);

        existing.setName(updated.getName());
        existing.setEmail(updated.getEmail());
        existing.setPassword(updated.getPassword());
        existing.setAddress(updated.getAddress());

        return repository.save(existing);
    }

    public void delete(Long id) {

        findById(id);

        repository.deleteById(id);
    }
}
