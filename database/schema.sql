-- =====================================================
-- Coffee Shop Database Schema
-- MySQL 8.0+ Compatible
-- 
-- Instructions:
-- 1. Copy this entire file content
-- 2. Paste it into your MySQL query interface (phpMyAdmin, MySQL Workbench, command line, etc.)
-- 3. Execute the query
-- 4. The database 'coffee_shop' will be created with all tables and sample data
-- =====================================================

-- Drop database if exists (for fresh installation)
DROP DATABASE IF EXISTS coffee_shop;

-- Create database with proper character set for international support
CREATE DATABASE coffee_shop 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Select the database to use
USE coffee_shop;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('customer', 'admin') DEFAULT 'customer',
    active BOOLEAN DEFAULT 1,
    email_verified BOOLEAN DEFAULT 0,
    phone VARCHAR(20) NULL,
    address TEXT NULL,
    city VARCHAR(100) NULL,
    state VARCHAR(50) NULL,
    zip_code VARCHAR(20) NULL,
    country VARCHAR(100) DEFAULT 'United States',
    date_of_birth DATE NULL,
    preferences JSON NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_active (active),
    INDEX idx_created_at (created_at)
);

-- Categories table (optional - can be used instead of enum)
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    image_url VARCHAR(500) NULL,
    sort_order INT DEFAULT 0,
    active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_slug (slug),
    INDEX idx_active (active),
    INDEX idx_sort_order (sort_order)
);

-- Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category ENUM('espresso', 'americano', 'latte', 'cappuccino', 'macchiato', 'mocha', 'cold_brew', 'frappuccino', 'tea', 'pastries') NOT NULL,
    category_id INT NULL,
    image_url VARCHAR(500) NULL,
    gallery JSON NULL, -- Additional images as JSON array
    stock INT DEFAULT 0,
    sku VARCHAR(100) NULL UNIQUE,
    weight DECIMAL(8, 2) NULL, -- in grams
    calories INT NULL,
    caffeine_content INT NULL, -- in mg
    allergens JSON NULL, -- Array of allergens
    ingredients TEXT NULL,
    featured BOOLEAN DEFAULT 0,
    active BOOLEAN DEFAULT 1,
    temperature ENUM('hot', 'cold', 'both') DEFAULT 'hot',
    size_options JSON NULL, -- Different sizes and prices
    customization_options JSON NULL, -- Available customizations
    rating DECIMAL(3, 2) DEFAULT 0.00, -- Average rating
    review_count INT DEFAULT 0,
    sales_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
    INDEX idx_category (category),
    INDEX idx_price (price),
    INDEX idx_featured (featured),
    INDEX idx_active (active),
    INDEX idx_stock (stock),
    INDEX idx_sku (sku),
    INDEX idx_rating (rating),
    INDEX idx_created_at (created_at)
);

-- Orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_number VARCHAR(20) NOT NULL UNIQUE,
    status ENUM('pending', 'paid', 'preparing', 'ready', 'completed', 'cancelled') DEFAULT 'pending',
    subtotal DECIMAL(10, 2) NOT NULL,
    tax_amount DECIMAL(10, 2) DEFAULT 0.00,
    tip_amount DECIMAL(10, 2) DEFAULT 0.00,
    delivery_fee DECIMAL(10, 2) DEFAULT 0.00,
    discount_amount DECIMAL(10, 2) DEFAULT 0.00,
    total DECIMAL(10, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    order_type ENUM('pickup', 'delivery', 'dine_in') DEFAULT 'pickup',
    payment_method ENUM('cash', 'card', 'paypal', 'apple_pay', 'google_pay') NULL,
    payment_status ENUM('pending', 'processing', 'completed', 'failed', 'refunded') DEFAULT 'pending',
    payment_transaction_id VARCHAR(255) NULL,
    special_instructions TEXT NULL,
    estimated_ready_time TIMESTAMP NULL,
    completed_at TIMESTAMP NULL,
    cancelled_at TIMESTAMP NULL,
    cancellation_reason TEXT NULL,
    customer_rating INT NULL CHECK (customer_rating >= 1 AND customer_rating <= 5),
    customer_feedback TEXT NULL,
    
    -- Billing information
    billing_name VARCHAR(255) NULL,
    billing_email VARCHAR(255) NULL,
    billing_phone VARCHAR(20) NULL,
    billing_address TEXT NULL,
    billing_city VARCHAR(100) NULL,
    billing_state VARCHAR(50) NULL,
    billing_zip VARCHAR(20) NULL,
    billing_country VARCHAR(100) NULL,
    
    -- Delivery information (if applicable)
    delivery_name VARCHAR(255) NULL,
    delivery_phone VARCHAR(20) NULL,
    delivery_address TEXT NULL,
    delivery_city VARCHAR(100) NULL,
    delivery_state VARCHAR(50) NULL,
    delivery_zip VARCHAR(20) NULL,
    delivery_country VARCHAR(100) NULL,
    delivery_instructions TEXT NULL,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_order_number (order_number),
    INDEX idx_status (status),
    INDEX idx_order_type (order_type),
    INDEX idx_payment_status (payment_status),
    INDEX idx_created_at (created_at),
    INDEX idx_total (total)
);

-- Order items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_price DECIMAL(10, 2) NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    size VARCHAR(50) NULL, -- Small, Medium, Large
    customizations JSON NULL, -- Array of customizations applied
    special_instructions TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    INDEX idx_order_id (order_id),
    INDEX idx_product_id (product_id)
);

-- Shopping cart table (persistent cart for logged-in users)
CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    size VARCHAR(50) NULL,
    customizations JSON NULL,
    special_instructions TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_product (user_id, product_id),
    INDEX idx_user_id (user_id)
);

-- Product reviews table
CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    order_id INT NULL, -- Link to order for verified purchases
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    title VARCHAR(255) NULL,
    comment TEXT NULL,
    verified_purchase BOOLEAN DEFAULT 0,
    helpful_count INT DEFAULT 0,
    active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE SET NULL,
    UNIQUE KEY unique_user_product_review (user_id, product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_rating (rating),
    INDEX idx_verified_purchase (verified_purchase),
    INDEX idx_active (active)
);

-- Coupons/discounts table
CREATE TABLE coupons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT NULL,
    type ENUM('percentage', 'fixed_amount', 'free_shipping') NOT NULL,
    value DECIMAL(10, 2) NOT NULL, -- Percentage (0-100) or fixed amount
    minimum_order_amount DECIMAL(10, 2) DEFAULT 0.00,
    maximum_discount_amount DECIMAL(10, 2) NULL,
    usage_limit INT NULL, -- NULL = unlimited
    usage_count INT DEFAULT 0,
    user_usage_limit INT DEFAULT 1, -- Per user limit
    valid_from TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    valid_until TIMESTAMP NULL,
    applicable_products JSON NULL, -- Specific product IDs
    applicable_categories JSON NULL, -- Specific category IDs
    active BOOLEAN DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_code (code),
    INDEX idx_active (active),
    INDEX idx_valid_dates (valid_from, valid_until)
);

-- Coupon usage tracking
CREATE TABLE coupon_usage (
    id INT AUTO_INCREMENT PRIMARY KEY,
    coupon_id INT NOT NULL,
    user_id INT NOT NULL,
    order_id INT NOT NULL,
    discount_amount DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (coupon_id) REFERENCES coupons(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    INDEX idx_coupon_id (coupon_id),
    INDEX idx_user_id (user_id),
    INDEX idx_order_id (order_id)
);

-- User sessions table (optional - for better session management)
CREATE TABLE user_sessions (
    id VARCHAR(128) PRIMARY KEY,
    user_id INT NOT NULL,
    ip_address VARCHAR(45) NULL,
    user_agent TEXT NULL,
    payload TEXT NOT NULL,
    last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NOT NULL DEFAULT (CURRENT_TIMESTAMP + INTERVAL 24 HOUR),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_last_activity (last_activity),
    INDEX idx_expires_at (expires_at)
);

-- Loyalty points table
CREATE TABLE loyalty_points (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_id INT NULL,
    points INT NOT NULL,
    type ENUM('earned', 'redeemed', 'expired', 'bonus') NOT NULL,
    description VARCHAR(255) NULL,
    expires_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id),
    INDEX idx_type (type),
    INDEX idx_expires_at (expires_at)
);

-- Admin activity log
CREATE TABLE admin_activity_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    admin_id INT NOT NULL,
    action VARCHAR(100) NOT NULL,
    resource_type VARCHAR(50) NOT NULL, -- 'product', 'order', 'user', etc.
    resource_id INT NULL,
    old_values JSON NULL,
    new_values JSON NULL,
    ip_address VARCHAR(45) NULL,
    user_agent TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (admin_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_admin_id (admin_id),
    INDEX idx_action (action),
    INDEX idx_resource (resource_type, resource_id),
    INDEX idx_created_at (created_at)
);

-- System settings table
CREATE TABLE settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(100) NOT NULL UNIQUE,
    setting_value TEXT NULL,
    setting_type ENUM('string', 'integer', 'float', 'boolean', 'json') DEFAULT 'string',
    description TEXT NULL,
    category VARCHAR(50) DEFAULT 'general',
    is_public BOOLEAN DEFAULT 0, -- Can be accessed without authentication
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_setting_key (setting_key),
    INDEX idx_category (category),
    INDEX idx_is_public (is_public)
);

-- Create triggers for updating product ratings
DELIMITER $$

CREATE TRIGGER update_product_rating_after_review_insert
AFTER INSERT ON reviews
FOR EACH ROW
BEGIN
    UPDATE products 
    SET 
        rating = (SELECT AVG(rating) FROM reviews WHERE product_id = NEW.product_id AND active = 1),
        review_count = (SELECT COUNT(*) FROM reviews WHERE product_id = NEW.product_id AND active = 1)
    WHERE id = NEW.product_id;
END$$

CREATE TRIGGER update_product_rating_after_review_update
AFTER UPDATE ON reviews
FOR EACH ROW
BEGIN
    UPDATE products 
    SET 
        rating = (SELECT AVG(rating) FROM reviews WHERE product_id = NEW.product_id AND active = 1),
        review_count = (SELECT COUNT(*) FROM reviews WHERE product_id = NEW.product_id AND active = 1)
    WHERE id = NEW.product_id;
END$$

CREATE TRIGGER update_product_rating_after_review_delete
AFTER DELETE ON reviews
FOR EACH ROW
BEGIN
    UPDATE products 
    SET 
        rating = COALESCE((SELECT AVG(rating) FROM reviews WHERE product_id = OLD.product_id AND active = 1), 0),
        review_count = (SELECT COUNT(*) FROM reviews WHERE product_id = OLD.product_id AND active = 1)
    WHERE id = OLD.product_id;
END$$

DELIMITER ;

-- Create views for common queries
CREATE VIEW product_summary AS
SELECT 
    p.id,
    p.name,
    p.description,
    p.price,
    p.category,
    c.name as category_name,
    p.image_url,
    p.stock,
    p.featured,
    p.rating,
    p.review_count,
    p.sales_count,
    p.active,
    p.created_at
FROM products p
LEFT JOIN categories c ON p.category_id = c.id
WHERE p.active = 1;

CREATE VIEW order_summary AS
SELECT 
    o.id,
    o.order_number,
    o.user_id,
    u.name as customer_name,
    u.email as customer_email,
    o.status,
    o.total,
    o.order_type,
    o.payment_status,
    o.created_at,
    COUNT(oi.id) as item_count
FROM orders o
JOIN users u ON o.user_id = u.id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, o.order_number, o.user_id, u.name, u.email, o.status, o.total, o.order_type, o.payment_status, o.created_at;

-- Create indexes for better performance
CREATE INDEX idx_orders_created_status ON orders (created_at, status);
CREATE INDEX idx_products_category_featured ON products (category, featured, active);
CREATE INDEX idx_order_items_product_date ON order_items (product_id, created_at);

-- End of schema