package com.ecommerce.shop;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class ECommerceApplication {
    public static void main(String[] args) {
        SpringApplication.run(ECommerceApplication.class, args);
        System.out.println("==============================================");
        System.out.println("  E-COMMERCE - Server Started on :8080");
        System.out.println("  API Base: http://localhost:8080/api");
        System.out.println("==============================================");
    }
}
