-- ============================================
-- CAFE APPLICATION DATABASE SCHEMA
-- ============================================

CREATE DATABASE IF NOT EXISTS cafe_db;
USE cafe_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    address TEXT,
    role ENUM('USER','ADMIN') DEFAULT 'USER',
    profile_pic VARCHAR(255) DEFAULT 'default.png',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Menu Items Table
CREATE TABLE IF NOT EXISTS menu_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50),
    image_url VARCHAR(255),
    available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Special Offers Table
CREATE TABLE IF NOT EXISTS offers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    discount_percent INT,
    image_url VARCHAR(255),
    valid_from DATE,
    valid_to DATE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Orders Table
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('PENDING','OK','CANCELLED') DEFAULT 'PENDING',
    special_instructions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Order Items Table
CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    menu_item_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(id)
);

-- Feedback Table
CREATE TABLE IF NOT EXISTS feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    menu_item_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(id)
);

-- ============================================
-- SEED DATA
-- ============================================

-- Admin user (password: admin123)
INSERT INTO users (name, email, password, phone, role) VALUES
('Admin', 'admin@gmail.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lh7y', '9999999999', 'ADMIN');

-- Sample menu items
INSERT INTO menu_items (name, description, price, category, image_url) VALUES
('Espresso', 'Rich and bold single shot espresso', 120.00, 'Coffee', 'https://images.unsplash.com/photo-1510707577719-ae7c14805e3a?w=400'),
('Cappuccino', 'Creamy espresso with steamed milk foam', 180.00, 'Coffee', 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=400'),
('Latte', 'Smooth espresso with lots of steamed milk', 200.00, 'Coffee', 'https://images.unsplash.com/photo-1561882468-9110e03e0f78?w=400'),
('Cold Brew', 'Slow-steeped cold coffee, refreshing', 220.00, 'Coffee', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=400'),
('Croissant', 'Buttery flaky French pastry', 150.00, 'Bakery', 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=400'),
('Blueberry Muffin', 'Soft muffin loaded with blueberries', 130.00, 'Bakery', 'https://images.unsplash.com/photo-1607958996333-41aef7caefaa?w=400'),
('Club Sandwich', 'Triple-decker sandwich with chicken', 280.00, 'Food', 'https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=400'),
('Pasta Alfredo', 'Creamy white sauce pasta', 320.00, 'Food', 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=400'),
('Chocolate Cake', 'Rich moist chocolate layer cake', 250.00, 'Dessert', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400'),
('Cheesecake', 'Classic New York style cheesecake', 270.00, 'Dessert', 'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?w=400');

-- Sample offers
INSERT INTO offers (title, description, discount_percent, image_url, valid_from, valid_to) VALUES
('Happy Hours', 'Get 20% off on all beverages from 3PM to 6PM', 20, 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=400', '2026-04-01', '2026-04-30'),
('Weekend Brunch', 'Buy 2 get 1 free on all bakery items every weekend', 33, 'https://images.unsplash.com/photo-1504754524776-8f4f37790ca0?w=400', '2026-04-01', '2026-04-30'),
('Loyalty Bonus', 'Flat 15% off for orders above ₹500', 15, 'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=400', '2026-04-01', '2026-05-31');
