package com.ecommerce.shop.service;

import com.ecommerce.shop.dto.OrderRequestDTO;
import com.ecommerce.shop.exception.ResourceNotFoundException;
import com.ecommerce.shop.model.*;
import com.ecommerce.shop.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class OrderService {

    private final OrderRepository orderRepository;
    private final CartService cartService;
    private final ProductService productService;
    private final UserRepository userRepository;

    // Place order from cart
    public Order placeOrder(Long userId, OrderRequestDTO request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        Cart cart = cartService.getCart(userId);
        if (cart.getItems().isEmpty()) {
            throw new RuntimeException("Cart is empty. Cannot place order.");
        }

        // Build Order
        Order order = Order.builder()
                .user(user)
                .paymentMethod(Order.PaymentMethod.valueOf(request.getPaymentMethod()))
                .shippingName(request.getShippingName())
                .shippingPhone(request.getShippingPhone())
                .shippingAddress(request.getShippingAddress())
                .shippingCity(request.getShippingCity())
                .shippingPincode(request.getShippingPincode())
                .build();

        // Add OrderItems from Cart
        List<OrderItem> orderItems = cart.getItems().stream().map(cartItem -> {
            // Reduce product stock
            productService.reduceStock(cartItem.getProduct().getId(), cartItem.getQuantity());

            return OrderItem.builder()
                    .order(order)
                    .product(cartItem.getProduct())
                    .quantity(cartItem.getQuantity())
                    .unitPrice(cartItem.getProduct().getPrice())
                    .build();
        }).collect(Collectors.toList());

        order.setItems(orderItems);
        order.setTotalAmount(cart.getTotalPrice());
        order.setStatus(Order.OrderStatus.CONFIRMED);

        Order savedOrder = orderRepository.save(order);

        // Clear cart after successful order
        cartService.clearCart(userId);

        return savedOrder;
    }

    // Get all orders for a user
    public List<Order> getUserOrders(Long userId) {
        return orderRepository.findByUserIdOrderByOrderDateDesc(userId);
    }

    // Get order by ID
    public Order getOrderById(Long orderId) {
        return orderRepository.findById(orderId)
                .orElseThrow(() -> new ResourceNotFoundException("Order not found: " + orderId));
    }

    // Cancel order
    public Order cancelOrder(Long orderId, Long userId) {
        Order order = getOrderById(orderId);

        if (!order.getUser().getId().equals(userId)) {
            throw new RuntimeException("Unauthorized to cancel this order");
        }
        if (order.getStatus() == Order.OrderStatus.DELIVERED ||
            order.getStatus() == Order.OrderStatus.SHIPPED) {
            throw new RuntimeException("Cannot cancel order that is already " + order.getStatus());
        }

        // Restore stock
        order.getItems().forEach(item ->
            item.getProduct().setStockQuantity(
                item.getProduct().getStockQuantity() + item.getQuantity()
            )
        );

        order.setStatus(Order.OrderStatus.CANCELLED);
        return orderRepository.save(order);
    }

    // Admin: Update order status
    public Order updateOrderStatus(Long orderId, String status) {
        Order order = getOrderById(orderId);
        order.setStatus(Order.OrderStatus.valueOf(status.toUpperCase()));

        if (order.getStatus() == Order.OrderStatus.DELIVERED) {
            order.setDeliveredDate(LocalDateTime.now());
        }
        return orderRepository.save(order);
    }

    // Admin: Get all orders
    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    // Admin: Dashboard stats
    public Long getPendingOrderCount() {
        return orderRepository.countPendingOrders();
    }

    public Double getTotalRevenue() {
        Double revenue = orderRepository.getTotalRevenue();
        return revenue != null ? revenue : 0.0;
    }
}
