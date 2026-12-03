package com.tka.repo;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.tka.model.Product;

@Repository
public interface ProductRepo extends JpaRepository<Product, Integer > {

    List<Product> findByNameContainingIgnoreCase(String keyword);

	Optional<Product> findById(Long id);

	void deleteById(Long id);

	boolean existsById(Long id);
}