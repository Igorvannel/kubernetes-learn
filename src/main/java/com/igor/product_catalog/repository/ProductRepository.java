package com.igor.product_catalog.repository;

import com.igor.product_catalog.model.Product;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProductRepository extends MongoRepository<Product, String> {

    // Recherche par nom
    Optional<Product> findByName(String name);

    // Recherche les produits en stock (stock > 0)
    List<Product> findByStockGreaterThan(int stock);

    // Recherche par nom contenant un texte (recherche partielle)
    List<Product> findByNameContainingIgnoreCase(String name);
}