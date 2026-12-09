package com.example.ErrandRunner.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.ErrandRunner.entity.customer.Customer;
import com.example.ErrandRunner.entity.customer.CustomerService;
import com.example.ErrandRunner.exception.InvalidRequestException;

/** US-1: a new customer creates a profile so they can place orders. */
@Controller
@RequestMapping("/customers")
public class CustomerPageController {

    private final CustomerService customerService;

    public CustomerPageController(CustomerService customerService) {
        this.customerService = customerService;
    }

    @GetMapping("/new")
    public String showForm(@RequestParam(required = false) String name,
                           @RequestParam(required = false) String email,
                           Model model) {
        // name/email may arrive from the home page's "Get Started" box
        model.addAttribute("form", form(name, email, null));
        return "customer/signup";
    }

    @PostMapping
    public String register(@RequestParam(required = false) String name,
                           @RequestParam(required = false) String email,
                           @RequestParam(required = false) String password,
                           @RequestParam(required = false) String address,
                           Model model,
                           RedirectAttributes redirect) {
        try {
            Customer saved = customerService.register(name, email, password, address);
            redirect.addFlashAttribute("success",
                    "Welcome, " + saved.getName() + "! Your profile was created. You can place your first order now.");
            return "redirect:/orders/new?customerId=" + saved.getCustomerId();
        } catch (InvalidRequestException e) {
            model.addAttribute("form", form(name, email, address)); // never echo the password back
            model.addAttribute("error", e.getMessage());
            return "customer/signup";
        }
    }

    private static Map<String, Object> form(String name, String email, String address) {
        Map<String, Object> form = new HashMap<>();
        form.put("name", name == null ? "" : name);
        form.put("email", email == null ? "" : email);
        form.put("address", address == null ? "" : address);
        return form;
    }
}
