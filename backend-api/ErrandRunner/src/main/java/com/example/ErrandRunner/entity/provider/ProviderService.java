package com.example.ErrandRunner.entity.provider;

import java.util.List;

import org.springframework.stereotype.Service;

import com.example.ErrandRunner.entity.customer.PasswordHasher;

@Service
public class ProviderService {

    private final ProviderRepository repository;

    public ProviderService(ProviderRepository repository) 
    {
        this.repository = repository;
    }

    public List<Provider> findAll() 
    {
        return repository.findAll();
    }

    public Provider findById(Long id) 
    {
        return repository.findById(id)
                         .orElseThrow(() -> new ProviderNotFoundException(id));
    }

    public Provider create(Provider provider) 
    {
        if (provider.getPassword() != null && !provider.getPassword().startsWith("pbkdf2$")) {
            provider.setPassword(PasswordHasher.hash(provider.getPassword()));
        }
        return repository.save(provider);
    }

    public Provider update(Long id, Provider updated) 
    {

        Provider existing = findById(id);

        existing.setName(updated.getName());
        existing.setEmail(updated.getEmail());
        if (updated.getPassword() != null && !updated.getPassword().isBlank()) {
            String rawOrHashed = updated.getPassword().startsWith("pbkdf2$")
                    ? updated.getPassword()
                    : PasswordHasher.hash(updated.getPassword());
            existing.setPassword(rawOrHashed);
        }
        existing.setAge(updated.getAge());
        existing.setRating(updated.getRating());

        return repository.save(existing);
    }

    public void delete(Long id) 
    {

        findById(id);

        repository.deleteById(id);
    }

    public Provider findByEmail(String email)
    {
        return repository.findByEmail(email)
                .orElseThrow(() ->
                        new RuntimeException("Provider not found"));
    }
}