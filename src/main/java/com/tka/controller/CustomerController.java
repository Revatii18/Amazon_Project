package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.tka.model.Customer;
import com.tka.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    @PostMapping("/registerCustomer")
    public String registerCustomer(@ModelAttribute Customer customer, Model model) {
        Customer saved = customerService.registerCustomer(customer);
        if (saved != null) {
            model.addAttribute("successMessage", "Registration Successful! Please Login.");
            return "login";
        }
        model.addAttribute("errorMessage", "Registration Failed!");
        return "register";
    }

    @PostMapping("/loginCustomer")
    public String loginCustomer(@RequestParam String email,
                                @RequestParam String password,
                                HttpSession session,
                                Model model) {
        Customer loggedIn = customerService.loginCustomer(email, password);
        if (loggedIn != null) {
            session.setAttribute("loggedCustomer", loggedIn);
            return "redirect:/home";
        }
        model.addAttribute("errorMessage", "Invalid Email or Password!");
        return "login";
    }

    @GetMapping("/api/customers")
    @ResponseBody
    public List<Customer> getAllCustomers() {
        return customerService.getAllCustomers();
    }

    @GetMapping("/api/customers/{id}")
    @ResponseBody
    public Customer getCustomerById(@PathVariable Long id) {
        return customerService.getCustomerById(id);
    }

    @PostMapping("/api/customers")
    @ResponseBody
    public Customer createCustomerApi(@RequestBody Customer customer) {
        return customerService.registerCustomer(customer);
    }
}