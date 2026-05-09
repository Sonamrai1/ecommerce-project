-- ============================================================
--  E-COMMERCE — MySQL Database Setup
--  Run this ONCE to create and populate the database
-- ============================================================

-- Step 1: Create database
CREATE DATABASE IF NOT EXISTS ecommerce_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE ecommerce_db;

-- ────────────────────────────────────────────
-- Tables are auto-created by Spring Boot JPA
-- (spring.jpa.hibernate.ddl-auto=update)
-- Just run this file to insert sample data
-- ────────────────────────────────────────────

-- Default Admin User (password: admin123)
-- BCrypt hash of "admin123"
INSERT IGNORE INTO users (id, name, email, password, role, created_at) VALUES
(1, 'Admin',       'admin@ecommerce.com',  '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh2y', 'ADMIN',    NOW()),
(2, 'Priya Sharma','priya@example.com',  '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh2y', 'CUSTOMER', NOW()),
(3, 'Anjali Singh', 'anjali@example.com','$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh2y', 'CUSTOMER', NOW());

-- Products
INSERT IGNORE INTO products (id, name, description, price, stock_quantity, category, brand, image_url, rating, review_count, active, created_at) VALUES
(1,  'Velvet Rose Lipstick',       'Long-lasting matte lipstick in deep rose. 8-hour wear formula with vitamin E. Cruelty-free.',   499.00,  50,  'Lips', 'TopBrand',  'https://images.unsplash.com/photo-1586495777744-4e6232bf5d17?w=400&h=400&fit=crop', 4.8, 245, 1, NOW()),
(2,  'HD Foundation SPF 30',        'Full coverage foundation with SPF 30 protection. 24-hour formula. All skin tones.',            1299.00, 30,  'Face', 'TopBrand',  'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=400&h=400&fit=crop', 4.6, 189, 1, NOW()),
(3,  'Smokey Eye Palette',          '12 highly pigmented shades from nude to dramatic. Perfect day-to-night look.',                  899.00,  40,  'Eyes', 'GlowPro',     'https://images.unsplash.com/photo-1512207736890-6ffed8a84e8d?w=400&h=400&fit=crop', 4.9, 312, 1, NOW()),
(4,  'Waterproof Kajal',            'Intense black kajal. Smudge-proof and waterproof. Dermatologist tested.',                       249.00,  100, 'Eyes', 'KajalQueen',  'https://images.unsplash.com/photo-1594737625785-a6cbdabd333c?w=400&h=400&fit=crop', 4.7, 567, 1, NOW()),
(5,  'Rose Gold Highlighter',       'Buildable rose gold glow for cheekbones. Ultra-fine milled formula.',                           699.00,  60,  'Face', 'GlowPro',     'https://images.unsplash.com/photo-1607748862156-7c548e7e98f4?w=400&h=400&fit=crop', 4.5, 178, 1, NOW()),
(6,  'Nude Lip Gloss Set (4pc)',    'Set of 4 nude lip glosses with Vitamin E. Non-sticky plumping formula.',                        599.00,  45,  'Lips', 'TopBrand',  'https://images.unsplash.com/photo-1570194065650-d99fb4bedf0a?w=400&h=400&fit=crop', 4.4, 134, 1, NOW()),
(7,  'Hydrating Blush Stick',       'Cream-to-powder blush in peachy pink. Easy to blend, long-lasting wear.',                       449.00,  55,  'Face', 'BlushBeauty', 'https://images.unsplash.com/photo-1625093743566-859a9a3a4db3?w=400&h=400&fit=crop', 4.6, 223, 1, NOW()),
(8,  'Volume Mascara',              'Extreme volume mascara. Lengthening and thickening in one step.',                                399.00,  70,  'Eyes', 'LashLux',     'https://images.unsplash.com/photo-1560807707-8cc77767d783?w=400&h=400&fit=crop', 4.8, 445, 1, NOW()),
(9,  'Setting Powder Translucent',  'Ultra-fine translucent setting powder. Blurs pores, flawless finish.',                          749.00,  35,  'Face', 'TopBrand',  'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&h=400&fit=crop', 4.5, 156, 1, NOW()),
(10, 'Precision Liquid Eyeliner',   'Ultra-precision liquid eyeliner. Waterproof, fade-proof 48hr wear.',                             299.00,  85,  'Eyes', 'KajalQueen',  'https://images.unsplash.com/photo-1583241800698-e8ab01830a07?w=400&h=400&fit=crop', 4.7, 389, 1, NOW()),
(11, 'Contour & Highlight Kit',     '3-shade contour and highlight kit. Sculpt, define and glow.',                                   999.00,  25,  'Face', 'GlowPro',     'https://images.unsplash.com/photo-1614159602771-9ea5c80c1d49?w=400&h=400&fit=crop', 4.6, 201, 1, NOW()),
(12, 'Lip Liner Set (6 Shades)',    'Rich pigment lip liners in 6 shades — nude to bold red.',                                       449.00,  60,  'Lips', 'BlushBeauty', 'https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=400&h=400&fit=crop', 4.3, 98,  1, NOW()),
(13, 'Glitter Eye Palette',         '18 dazzling glitter & shimmer shades. Perfect for parties.',                                   1199.00, 30,  'Eyes', 'LashLux',     'https://images.unsplash.com/photo-1512207736890-6ffed8a84e8d?w=400&h=400&fit=crop', 4.7, 289, 1, NOW()),
(14, 'Tinted Moisturizer SPF 20',   'Lightweight tinted moisturizer with SPF 20. Natural coverage + hydration.',                     849.00,  40,  'Face', 'TopBrand',  'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=400&h=400&fit=crop', 4.5, 167, 1, NOW()),
(15, 'Matte Liquid Lipstick',       'Ultra-matte liquid lipstick. Full coverage in one swipe. Transfer-proof.',                      349.00,  75,  'Lips', 'TopBrand',  'https://images.unsplash.com/photo-1586495777744-4e6232bf5d17?w=400&h=400&fit=crop', 4.6, 423, 1, NOW()),
(16, 'Eyebrow Pencil Duo',          'Dual-ended eyebrow pencil with spoolie. Fill, define and shape brows.',                         199.00,  80,  'Eyes', 'KajalQueen',  'https://images.unsplash.com/photo-1583241800698-e8ab01830a07?w=400&h=400&fit=crop', 4.4, 312, 1, NOW());

-- ════════════════════════════════════
-- DEFAULT CREDENTIALS (for testing):
--   Admin:    admin@ecommerce.com / admin123
--   Customer: priya@example.com / admin123
-- ════════════════════════════════════
