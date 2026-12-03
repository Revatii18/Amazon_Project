package com.tka.repo;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.tka.model.Customer;

@Repository
public interface CustomerRepo extends JpaRepository<Customer, Long> {

    Customer findByEmailAndPassword(String email, String password);

    Customer findByEmail(String email);

	Optional<Customer> findById(int id);
}