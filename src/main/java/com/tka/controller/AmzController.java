package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AmzController {

    @Autowired
    private ProductService productService;

    @GetMapping("/")
    public String openIndexPage() {
        return "index";
    }

    @GetMapping("/login")
    public String openLoginPage() {
        return "login";
    }

    @GetMapping("/register")
    public String openRegisterPage() {
        return "register";
    }

    @GetMapping("/home")
    public String openHomePage(@RequestParam(required = false) String keyword, Model model) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            model.addAttribute("products", productService.searchProducts(keyword.trim()));
        } else {
            model.addAttribute("products", productService.getAllProducts());
        }
        return "home";
    }

    @GetMapping("/cart")
    public String openCartPage() {
        return "cart";
    }

    @GetMapping("/demo")
    public String openDemoPage(Model model) {
        model.addAttribute("message", "Total products in DB: " + productService.getAllProducts().size());
        return "demo";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "logout";
    }
}