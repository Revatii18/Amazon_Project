package com.tka.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.model.Customer;
import com.tka.repo.CustomerRepo;

@Service
public class CustomerService {

    @Autowired
     CustomerRepo customerRepo;

    public Customer registerCustomer(Customer customer) {
        return customerRepo.save(customer);
    }

    public Customer loginCustomer(String email, String password) {
        return customerRepo.findByEmailAndPassword(email, password);
    }

    public List<Customer> getAllCustomers() {
        return customerRepo.findAll();
    }

    public Customer getCustomerById(int id) {
    	return customerRepo.findById((int) id).orElse(null);
    }
	public Customer getCustomerById(Long id) {
	
		return null;
	}
}
