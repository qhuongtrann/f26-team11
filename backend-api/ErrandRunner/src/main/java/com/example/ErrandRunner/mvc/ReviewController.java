package com.example.ErrandRunner.mvc;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.ErrandRunner.entity.provider.ErrandTask;
import com.example.ErrandRunner.entity.provider.ErrandTaskService;
import com.example.ErrandRunner.entity.provider.Provider;
import com.example.ErrandRunner.entity.provider.ProviderService;
import com.example.ErrandRunner.entity.review.Review;
import com.example.ErrandRunner.entity.review.ReviewService;
import com.example.ErrandRunner.exception.InvalidRequestException;
import com.example.ErrandRunner.repository.ReviewRepository;

@Controller
@RequestMapping("/reviews")
public class ReviewController {

    private final ReviewService reviewService;
    private final ReviewRepository reviewRepository;
    private final ErrandTaskService taskService;
    private final ProviderService providerService;

    public ReviewController(
            ReviewService reviewService,
            ReviewRepository reviewRepository,
            ErrandTaskService taskService,
            ProviderService providerService) {
        this.reviewService = reviewService;
        this.reviewRepository = reviewRepository;
        this.taskService = taskService;
        this.providerService = providerService;
    }

    @GetMapping("/new")
    public String showReviewForm(
            @RequestParam(required = false) Long taskId,
            Model model) {

        if (taskId != null) {
            ErrandTask task = taskService.findById(taskId);
            model.addAttribute("task", task);
            model.addAttribute("taskId", taskId);

            String blocked = reviewService.problemWith(task);
            if (blocked != null) {
                model.addAttribute("blocked", blocked);
            }
        }

        return "review";
    }

    @PostMapping("/create")
    public String createReview(
            @RequestParam(required = false) Long taskId,
            @RequestParam(required = false) Integer stars,
            @RequestParam(required = false) String comment,
            Model model,
            RedirectAttributes redirectAttributes) {

        try {
            Review saved = reviewService.create(taskId, stars, comment);
            redirectAttributes.addFlashAttribute("success", "Thank you! Your review was submitted.");

            if (saved.getCustomer() != null && saved.getCustomer().getCustomerId() != null) {
                return "redirect:/orders?customerId=" + saved.getCustomer().getCustomerId();
            }
            return "redirect:/orders";

        } catch (InvalidRequestException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("taskId", taskId);
            model.addAttribute("stars", stars);
            model.addAttribute("comment", comment);
            if (taskId != null) {
                model.addAttribute("task", taskService.findById(taskId));
            }
            return "review";
        }
    }

    @GetMapping("/provider/{providerId}")
    public String runnerReviews(
            @PathVariable Long providerId,
            Model model) {

        Provider provider = providerService.findById(providerId);
        List<Review> reviews = reviewRepository.findByProvider_ProviderIdOrderByReviewIdDesc(providerId);
        Double average = reviewRepository.averageStarsForProvider(providerId);

        model.addAttribute("provider", provider);
        model.addAttribute("reviews", reviews);
        if (average != null) {
            model.addAttribute("average", Math.round(average * 10.0) / 10.0);
        }

        return "provider/runner-reviews";
    }
}