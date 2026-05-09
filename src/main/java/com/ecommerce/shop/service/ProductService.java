package com.ecommerce.shop.service;

import com.ecommerce.shop.exception.ResourceNotFoundException;
import com.ecommerce.shop.model.Product;
import com.ecommerce.shop.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional
public class ProductService {

    private final ProductRepository productRepository;

    // Get all active products
    public List<Product> getAllProducts() {
        return productRepository.findByActiveTrue();
    }

    // Get product by ID
    public Product getProductById(Long id) {
        return productRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Product not found with id: " + id));
    }

    // Get products by category
    public List<Product> getProductsByCategory(String category) {
        return productRepository.findByCategoryIgnoreCaseAndActiveTrue(category);
    }

    // Search products
    public List<Product> searchProducts(String keyword) {
        return productRepository.searchProducts(keyword);
    }

    // Get products by price range
    public List<Product> getProductsByPriceRange(Double min, Double max) {
        return productRepository.findByPriceRange(min, max);
    }

    // Get all categories
    public List<String> getAllCategories() {
        return productRepository.findAllCategories();
    }

    // Get bestsellers (by review count)
    public List<Product> getBestsellers() {
        return productRepository.findTop8ByActiveTrueOrderByReviewCountDesc();
    }

    // Get top rated
    public List<Product> getTopRated() {
        return productRepository.findTop4ByActiveTrueOrderByRatingDesc();
    }

    // Add new product (Admin)
    public Product addProduct(Product product) {
        return productRepository.save(product);
    }

    // Update product (Admin)
    public Product updateProduct(Long id, Product updatedProduct) {
        Product existing = getProductById(id);
        existing.setName(updatedProduct.getName());
        existing.setDescription(updatedProduct.getDescription());
        existing.setPrice(updatedProduct.getPrice());
        existing.setStockQuantity(updatedProduct.getStockQuantity());
        existing.setCategory(updatedProduct.getCategory());
        existing.setBrand(updatedProduct.getBrand());
        existing.setImageUrl(updatedProduct.getImageUrl());
        return productRepository.save(existing);
    }

    // Soft-delete product (Admin)
    public void deleteProduct(Long id) {
        Product product = getProductById(id);
        product.setActive(false);
        productRepository.save(product);
    }

    // Update stock after order
    public void reduceStock(Long productId, int quantity) {
        Product product = getProductById(productId);
        if (product.getStockQuantity() < quantity) {
            throw new RuntimeException("Insufficient stock for: " + product.getName());
        }
        product.setStockQuantity(product.getStockQuantity() - quantity);
        productRepository.save(product);
    }
}
