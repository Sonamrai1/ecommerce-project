# 💄 E-Commerce — Full-Stack E-Commerce Platform

A complete e-commerce web application for all products built with **Java Spring Boot**, **MySQL**, **Bootstrap 5**, and **Vanilla JavaScript**.

---

## 🛠️ Tech Stack

| Layer      | Technology                        |
|------------|-----------------------------------|
| Backend    | Java 17 + Spring Boot 3.2         |
| Database   | MySQL 8.0                         |
| Security   | Spring Security + BCrypt           |
| Frontend   | HTML5, Bootstrap 5, JavaScript (ES6+) |
| Fonts      | Google Fonts (Cormorant Garamond + Jost) |
| Build Tool | Maven                             |

---

## 📁 Project Structure

```
ecommerce/
├── pom.xml
├── frontend/
│   └── index.html              ← Complete frontend (open in browser)
└── src/main/
    ├── java/com/ecommerce/shop/
    │   ├── ECommerceApplication.java
    │   ├── config/
    │   │   └── SecurityConfig.java
    │   ├── controller/
    │   │   ├── ProductController.java
    │   │   ├── CartController.java
    │   │   ├── OrderController.java
    │   │   └── UserController.java
    │   ├── model/
    │   │   ├── User.java
    │   │   ├── Product.java
    │   │   ├── Cart.java
    │   │   ├── CartItem.java
    │   │   ├── Order.java
    │   │   └── OrderItem.java
    │   ├── repository/
    │   │   ├── UserRepository.java
    │   │   ├── ProductRepository.java
    │   │   ├── CartRepository.java
    │   │   └── OrderRepository.java
    │   ├── service/
    │   │   ├── ProductService.java
    │   │   ├── CartService.java
    │   │   └── OrderService.java
    │   ├── dto/
    │   │   ├── AuthRequest.java
    │   │   └── OrderRequestDTO.java
    │   └── exception/
    │       └── ResourceNotFoundException.java
    └── resources/
        ├── application.properties
        └── data.sql
```

---

## ⚙️ Setup & Run

### Step 1 — MySQL Database Setup
```sql
CREATE DATABASE ecommerce_db;
```

### Step 2 — Configure Database
Edit `src/main/resources/application.properties`:
```properties
spring.datasource.username=root
spring.datasource.password=YOUR_MYSQL_PASSWORD
```

### Step 3 — Run Spring Boot Backend
```bash
cd ecommerce
mvn spring-boot:run
```
Server starts at: **http://localhost:8080**

### Step 4 — Open Frontend
Simply open `frontend/index.html` in your browser.
> **Note:** Frontend works in demo mode even without backend — uses localStorage fallback.

---

## 🌐 REST API Endpoints

### Auth
| Method | URL                    | Description         |
|--------|------------------------|---------------------|
| POST   | `/api/auth/register`   | Register new user   |
| POST   | `/api/auth/login`      | Login user          |
| GET    | `/api/auth/profile/{id}` | Get user profile  |

### Products
| Method | URL                          | Description              |
|--------|------------------------------|--------------------------|
| GET    | `/api/products`              | All products             |
| GET    | `/api/products?category=Lips`| Filter by category       |
| GET    | `/api/products?search=kajal` | Search products          |
| GET    | `/api/products/{id}`         | Product detail           |
| GET    | `/api/products/bestsellers`  | Top 8 bestsellers        |
| GET    | `/api/products/categories`   | All categories           |
| POST   | `/api/products`              | Add product (Admin)      |
| PUT    | `/api/products/{id}`         | Update product (Admin)   |
| DELETE | `/api/products/{id}`         | Delete product (Admin)   |

### Cart
| Method | URL                              | Description          |
|--------|----------------------------------|----------------------|
| GET    | `/api/cart/{userId}`             | Get user cart        |
| POST   | `/api/cart/{userId}/add`         | Add item to cart     |
| PUT    | `/api/cart/{userId}/update`      | Update item quantity |
| DELETE | `/api/cart/{userId}/remove/{pid}`| Remove item          |
| DELETE | `/api/cart/{userId}/clear`       | Clear cart           |

### Orders
| Method | URL                              | Description          |
|--------|----------------------------------|----------------------|
| POST   | `/api/orders/{userId}/place`     | Place new order      |
| GET    | `/api/orders/user/{userId}`      | User's order history |
| GET    | `/api/orders/{orderId}`          | Order details        |
| PUT    | `/api/orders/{orderId}/cancel`   | Cancel order         |
| GET    | `/api/orders/admin/all`          | All orders (Admin)   |
| PUT    | `/api/orders/admin/{id}/status`  | Update status (Admin)|
| GET    | `/api/orders/admin/stats`        | Dashboard stats      |

---

## ✨ Features

### Customer Features
- 🛍️ Browse & search products
- 🔍 Filter by category, brand & price range
- 🛒 Shopping cart (add, remove, update qty)
- 📦 Checkout with delivery address
- 💳 Multiple payment options (COD, UPI, Card)
- 📋 Order history & tracking
- ❤️ Wishlist toggle

### Admin Features
- ➕ Add / Edit / Delete products
- 📊 Order management & status updates
- 📈 Revenue & order count stats

---

## 🎨 Frontend Pages
1. **Home** — Hero section, category strip, bestsellers, promo banner
2. **Shop** — Full product grid with filters & search
3. **My Orders** — Order history with status badges
4. **Cart Sidebar** — Slide-in cart with checkout flow
5. **Auth Modal** — Login & Register tabs

---

## 🔧 Troubleshooting

| Issue | Fix |
|-------|-----|
| DB connection failed | Check MySQL is running & password is correct |
| Port 8080 busy | Change `server.port` in application.properties |
| CORS error | Already handled in SecurityConfig.java |
| Frontend not connecting | Backend runs fine; frontend uses demo data as fallback |

---

Made with 💋 by **E-Commerce Dev Team**
