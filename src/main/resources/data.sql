-- ============================================================
--  E-COMMERCE DATABASE - data.sql (Sample Data)
-- ============================================================

-- Insert Categories (via product data)
INSERT IGNORE INTO users (id, name, email, password, role, created_at)
VALUES
(1, 'Admin User',  'admin@ecommerce.com',  '$2a$10$abcdefghijklmnopqrstuvABCDEFGHIJKLMNOPQRSTUVWXYZ1234', 'ADMIN',    NOW()),
(2, 'Priya Sharma','priya@example.com',  '$2a$10$abcdefghijklmnopqrstuvABCDEFGHIJKLMNOPQRSTUVWXYZ1234', 'CUSTOMER', NOW()),
(3, 'Anjali Singh', 'anjali@example.com','$2a$10$abcdefghijklmnopqrstuvABCDEFGHIJKLMNOPQRSTUVWXYZ1234', 'CUSTOMER', NOW());

-- Insert Products
INSERT IGNORE INTO products (id, name, description, price, stock_quantity, category, brand, image_url, rating, review_count, created_at)
VALUES
(1,  'Velvet Rose Lipstick',        'Long-lasting matte lipstick in deep rose. 8-hour wear formula.', 499.00,  50, 'Lips',       'TopBrand',  'https://via.placeholder.com/300x300/f7c5d0/c0306a?text=Lipstick',    4.8, 245, NOW()),
(2,  'HD Foundation SPF 30',        'Full coverage foundation with SPF protection. Suitable for all skin tones.', 1299.00, 30, 'Face', 'TopBrand',  'https://via.placeholder.com/300x300/ffe4b5/8b6914?text=Foundation',  4.6, 189, NOW()),
(3,  'Smokey Eye Palette',          '12-shade eyeshadow palette from nude to dramatic. Highly pigmented.', 899.00,  40, 'Eyes',       'GlowPro',     'https://via.placeholder.com/300x300/d4b4e0/6a2c8a?text=Palette',     4.9, 312, NOW()),
(4,  'Waterproof Kajal',            'Intense black kajal that stays all day. Smudge-proof formula.', 249.00,  100,'Eyes',       'KajalQueen',  'https://via.placeholder.com/300x300/2c2c2c/ffffff?text=Kajal',        4.7, 567, NOW()),
(5,  'Rose Gold Highlighter',       'Buildable glow highlighter in rose gold shade. Perfect for cheekbones.', 699.00,  60, 'Face',       'GlowPro',     'https://via.placeholder.com/300x300/f9c5a7/b5522a?text=Highlighter', 4.5, 178, NOW()),
(6,  'Nude Lip Gloss Set',          'Set of 4 nude lip glosses with vitamin E. Non-sticky formula.', 599.00,  45, 'Lips',       'TopBrand',  'https://via.placeholder.com/300x300/f0c8b0/9b4f28?text=Lip+Gloss',   4.4, 134, NOW()),
(7,  'Hydrating Blush Stick',       'Cream-to-powder blush stick in peachy pink. Easy to blend.', 449.00,  55, 'Face',       'BlushBeauty', 'https://via.placeholder.com/300x300/ffb6c1/c0306a?text=Blush',        4.6, 223, NOW()),
(8,  'Volume Mascara',              'Extreme volume mascara with curved brush. Lengthening & thickening.', 399.00,  70, 'Eyes',       'LashLux',     'https://via.placeholder.com/300x300/1a1a1a/ffffff?text=Mascara',      4.8, 445, NOW()),
(9,  'Setting Powder Translucent',  'Ultra-fine translucent setting powder for flawless finish all day.', 749.00,  35, 'Face',       'TopBrand',  'https://via.placeholder.com/300x300/f5f0e8/8b7355?text=Powder',       4.5, 156, NOW()),
(10, 'Liquid Eyeliner Pen',         'Precision tip liquid eyeliner. Waterproof and long-lasting formula.', 299.00,  85, 'Eyes',       'KajalQueen',  'https://via.placeholder.com/300x300/000000/ffffff?text=Eyeliner',     4.7, 389, NOW()),
(11, 'Contour Kit',                 '3-shade contour and highlight kit for sculpted look.', 999.00,  25, 'Face',       'GlowPro',     'https://via.placeholder.com/300x300/d4a57a/6b3a1f?text=Contour',     4.6, 201, NOW()),
(12, 'Lip Liner Set of 6',          'Rich pigment lip liners in 6 shades from nude to bold red.', 449.00,  60, 'Lips',       'BlushBeauty', 'https://via.placeholder.com/300x300/c05050/ffffff?text=Lip+Liner',   4.3, 98,  NOW());
