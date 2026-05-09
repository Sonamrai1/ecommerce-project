// ===== OrderRequestDTO.java =====
package com.ecommerce.shop.dto;

import lombok.Data;

@Data
public class OrderRequestDTO {
    private String paymentMethod;
    private String shippingName;
    private String shippingPhone;
    private String shippingAddress;
    private String shippingCity;
    private String shippingPincode;
}
