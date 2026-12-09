package com.example.ErrandRunner.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.ErrandRunner.entity.customer.Customer;
import com.example.ErrandRunner.entity.customer.CustomerNotFoundException;
import com.example.ErrandRunner.entity.customer.CustomerService;
import com.example.ErrandRunner.entity.provider.ErrandTask;
import com.example.ErrandRunner.entity.provider.ErrandTaskService;
import com.example.ErrandRunner.entity.review.Review;
import com.example.ErrandRunner.exception.InvalidRequestException;
import com.example.ErrandRunner.repository.ReviewRepository;

/**
 * Customer order pages:
 * US-3 place an order, US-4 change or cancel an order,
 * and the order list that also prompts for US-2 reviews.
 */
@Controller
@RequestMapping("/orders")
public class OrderPageController {

    private final ErrandTaskService taskService;
    private final CustomerService customerService;
    private final ReviewRepository reviewRepository;

    public OrderPageController(ErrandTaskService taskService,
                               CustomerService customerService,
                               ReviewRepository reviewRepository) {
        this.taskService = taskService;
        this.customerService = customerService;
        this.reviewRepository = reviewRepository;
    }

    // ----- US-3: the order form ------------------------------------------

    @GetMapping("/new")
    public String showForm(@RequestParam(required = false) Long customerId, Model model) {
        model.addAttribute("customers", customerService.findAll());
        Map<String, Object> form = new HashMap<>();
        form.put("customerId", customerId == null ? "" : customerId.toString());
        model.addAttribute("form", form);
        return "customer/place-order";
    }

    @PostMapping
    public String placeOrder(@RequestParam(required = false) Long customerId,
                             @RequestParam(required = false) String title,
                             @RequestParam(required = false) String description,
                             @RequestParam(required = false) String category,
                             @RequestParam(required = false) String location,
                             @RequestParam(required = false) String fee,
                             Model model,
                             RedirectAttributes redirect) {
        try {
            taskService.placeOrder(customerId, title, description, category, location, fee);
            redirect.addFlashAttribute("success", "Your order was placed. A runner can now claim it.");
            return "redirect:/orders?customerId=" + customerId;
        } catch (InvalidRequestException | CustomerNotFoundException e) {
            Map<String, Object> form = new HashMap<>();
            form.put("customerId", customerId == null ? "" : customerId.toString());
            form.put("title", nz(title));
            form.put("description", nz(description));
            form.put("category", nz(category));
            form.put("location", nz(location));
            form.put("fee", nz(fee));
            model.addAttribute("form", form);
            model.addAttribute("customers", customerService.findAll());
            model.addAttribute("error", e.getMessage());
            return "customer/place-order";
        }
    }

    // ----- My orders (and the review prompt) ------------------------------

    @GetMapping
    public String myOrders(@RequestParam(required = false) Long customerId, Model model) {
        model.addAttribute("customers", customerService.findAll());

        if (customerId != null) {
            Customer customer = customerService.findById(customerId); // unknown id -> 404 page

            Map<Long, Review> reviewsByTask = new HashMap<>();
            for (Review r : reviewRepository.findByCustomer_CustomerId(customerId)) {
                if (r.getTask() != null) {
                    reviewsByTask.put(r.getTask().getTaskId(), r);
                }
            }

            List<OrderRow> rows = new ArrayList<>();
            int waiting = 0;
            for (ErrandTask t : taskService.findByCustomer(customerId)) {
                Review review = reviewsByTask.get(t.getTaskId());
                boolean completed = "Completed".equalsIgnoreCase(t.getStatus());
                boolean canReview = completed && t.getProvider() != null && review == null;
                boolean canChange = taskService.problemWithChanging(t) == null;
                if (canReview) waiting++;
                rows.add(new OrderRow(t, canReview, canChange, review == null ? null : review.getStars()));
            }

            model.addAttribute("customer", customer);
            model.addAttribute("rows", rows);
            model.addAttribute("waitingForReview", waiting);
        }
        return "customer/my-orders";
    }

    // ----- US-4: change an order ------------------------------------------

    @GetMapping("/{taskId}/edit")
    public String showEditForm(@PathVariable Long taskId, Model model) {
        ErrandTask task = taskService.findById(taskId); // unknown id -> 404 page
        model.addAttribute("task", task);
        model.addAttribute("blocked", taskService.problemWithChanging(task));
        model.addAttribute("form", formFrom(task));
        return "customer/edit-order";
    }

    @PostMapping("/{taskId}/update")
    public String updateOrder(@PathVariable Long taskId,
                              @RequestParam(required = false) String title,
                              @RequestParam(required = false) String description,
                              @RequestParam(required = false) String category,
                              @RequestParam(required = false) String location,
                              @RequestParam(required = false) String fee,
                              Model model,
                              RedirectAttributes redirect) {
        ErrandTask task = taskService.findById(taskId);
        try {
            taskService.updateOrder(taskId, title, description, category, location, fee);
            redirect.addFlashAttribute("success", "Your order was updated.");
            return ordersFor(task);
        } catch (InvalidRequestException e) {
            Map<String, Object> form = new HashMap<>();
            form.put("title", nz(title));
            form.put("description", nz(description));
            form.put("category", nz(category));
            form.put("location", nz(location));
            form.put("fee", nz(fee));
            model.addAttribute("task", task);
            model.addAttribute("blocked", taskService.problemWithChanging(task));
            model.addAttribute("form", form);
            model.addAttribute("error", e.getMessage());
            return "customer/edit-order";
        }
    }

    // ----- US-4: cancel an order ------------------------------------------

    @PostMapping("/{taskId}/cancel")
    public String cancelOrder(@PathVariable Long taskId, RedirectAttributes redirect) {
        ErrandTask task = taskService.findById(taskId); // unknown id -> 404 page
        try {
            taskService.cancelOrder(taskId);
            redirect.addFlashAttribute("success", "Your order \"" + task.getTitle() + "\" was cancelled.");
        } catch (InvalidRequestException e) {
            redirect.addFlashAttribute("error", e.getMessage());
        }
        return ordersFor(task);
    }

    // ----- helpers --------------------------------------------------------

    private static String ordersFor(ErrandTask task) {
        return task.getCustomer() == null
                ? "redirect:/orders"
                : "redirect:/orders?customerId=" + task.getCustomer().getCustomerId();
    }

    private static Map<String, Object> formFrom(ErrandTask t) {
        Map<String, Object> form = new HashMap<>();
        form.put("title", nz(t.getTitle()));
        form.put("description", nz(t.getDescription()));
        form.put("category", nz(t.getCategory()));
        form.put("location", nz(t.getLocation()));
        form.put("fee", t.getFee() == null ? "" : String.format(Locale.US, "%.2f", t.getFee()));
        return form;
    }

    private static String nz(String s) {
        return s == null ? "" : s;
    }

    /** Getter-style class so FreeMarker can read it (it doesn't read record accessors reliably). */
    public static class OrderRow {
        private final ErrandTask task;
        private final boolean canReview;
        private final boolean canChange;
        private final Integer stars;

        public OrderRow(ErrandTask task, boolean canReview, boolean canChange, Integer stars) {
            this.task = task;
            this.canReview = canReview;
            this.canChange = canChange;
            this.stars = stars;
        }
        public ErrandTask getTask() { return task; }
        public boolean isCanReview() { return canReview; }
        public boolean isCanChange() { return canChange; }
        public Integer getStars() { return stars; }
    }
}
