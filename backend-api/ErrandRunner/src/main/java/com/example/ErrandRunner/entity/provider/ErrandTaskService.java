package com.example.ErrandRunner.entity.provider;

import java.util.List;

import org.springframework.stereotype.Service;

import com.example.ErrandRunner.entity.customer.Customer;
import com.example.ErrandRunner.entity.customer.CustomerNotFoundException;
import com.example.ErrandRunner.entity.customer.CustomerRepository;
import com.example.ErrandRunner.exception.InvalidRequestException;

@Service
public class ErrandTaskService {

    public static final String OPEN = "Open";
    public static final String CANCELLED = "Cancelled";

    private final ErrandTaskRepository taskRepository;
    private final ProviderRepository providerRepository;
    private final CustomerRepository customerRepository;

    public ErrandTaskService(ErrandTaskRepository taskRepository,
                             ProviderRepository providerRepository,
                             CustomerRepository customerRepository)
    {
        this.taskRepository = taskRepository;
        this.providerRepository = providerRepository;
        this.customerRepository = customerRepository;
    }

    public List<ErrandTask> search(String category, String status)
    {
        if (category != null)
        {
            return taskRepository.findByCategoryIgnoreCase(category);
        }

        if (status != null)
        {
            return taskRepository.findByStatusIgnoreCase(status);
        }

        return taskRepository.findAll();
    }

    public ErrandTask findById(Long id)
    {
        return taskRepository.findById(id)
                             .orElseThrow(() -> new TaskNotFoundException(id));
    }

    public ErrandTask create(ErrandTask task)
    {
        return taskRepository.save(task);
    }

    public ErrandTask update(Long id, ErrandTask updated)
    {
        ErrandTask existing = findById(id);

        existing.setTitle(updated.getTitle());
        existing.setDescription(updated.getDescription());
        existing.setCategory(updated.getCategory());
        existing.setLocation(updated.getLocation());
        existing.setFee(updated.getFee());
        existing.setStatus(updated.getStatus());
        existing.setProofNotes(updated.getProofNotes());

        return taskRepository.save(existing);
    }

    public void delete(Long id)
    {
        findById(id);

        taskRepository.deleteById(id);
    }

    public ErrandTask claimTask(Long taskId, Long providerId)
    {
        ErrandTask task = findById(taskId);

        if (!"OPEN".equalsIgnoreCase(task.getStatus())) 
            {
                throw new IllegalStateException(
                        "Only OPEN tasks can be claimed.");
            }

        Provider provider = providerRepository.findById(providerId)
                .orElseThrow(() ->
                        new ProviderNotFoundException(providerId));

        task.setProvider(provider);

        task.setStatus("CLAIMED");

        return taskRepository.save(task);
    }

    public List<ErrandTask> findTasksByProvider(Long providerId)
    {
        return taskRepository.findByProviderProviderId(providerId);
    }

    public void placeOrder(
        Long customerId,
        String title,
        String description,
        String category,
        String location,
        String fee)
{
    Customer customer = customerRepository.findById(customerId)
            .orElseThrow(() ->
                    new CustomerNotFoundException(customerId));

    ErrandTask task = new ErrandTask();

    task.setCustomer(customer);
    task.setTitle(title);
    task.setDescription(description);
    task.setCategory(category);
    task.setLocation(location);

    if (fee != null && !fee.isBlank()) {
        task.setFee(Double.valueOf(fee));
    }

    task.setStatus("OPEN");

    taskRepository.save(task);
}

public List<ErrandTask> findByCustomer(Long customerId)
{
    return taskRepository
            .findByCustomer_CustomerIdOrderByTaskIdDesc(
                    customerId);
}

public String problemWithChanging(ErrandTask task)
{
    if ("CLAIMED".equalsIgnoreCase(task.getStatus()))
    {
        return "Task already claimed";
    }

    if ("COMPLETED".equalsIgnoreCase(task.getStatus()))
    {
        return "Task already completed";
    }

    return null;
}

public void updateOrder(
        Long taskId,
        String title,
        String description,
        String category,
        String location,
        String fee)
{
    ErrandTask task = findById(taskId);

    task.setTitle(title);
    task.setDescription(description);
    task.setCategory(category);
    task.setLocation(location);

    if (fee != null && !fee.isBlank())
    {
        task.setFee(Double.valueOf(fee));
    }

    taskRepository.save(task);
}

public void cancelOrder(Long taskId)
{
    ErrandTask task = findById(taskId);

    task.setStatus("CANCELLED");

    taskRepository.save(task);
}
    
}
