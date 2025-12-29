-- =====================================================
-- Coffee Shop - Initialize Admin User
-- Run this script after setting up the main database schema
-- =====================================================

USE coffee_shop;

-- Create default admin user
-- Password: admin123 (hashed)
INSERT INTO users (name, email, password_hash, role, active, email_verified, created_at) 
VALUES (
    'Admin User',
    'admin@coffeeshop.com',
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', -- password: admin123
    'admin',
    1,
    1,
    NOW()
) ON DUPLICATE KEY UPDATE 
    password_hash = '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    role = 'admin',
    active = 1;

-- Create a sample customer user
INSERT INTO users (name, email, password_hash, role, active, email_verified, created_at) 
VALUES (
    'John Doe',
    'john.doe@example.com',
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', -- password: password123
    'customer',
    1,
    1,
    NOW()
) ON DUPLICATE KEY UPDATE 
    password_hash = '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    active = 1;

-- Insert sample categories
INSERT INTO categories (name, slug, description, sort_order, active, created_at) VALUES
('Hot Coffee', 'hot-coffee', 'Our signature hot coffee beverages', 1, 1, NOW()),
('Cold Coffee', 'cold-coffee', 'Refreshing cold coffee drinks', 2, 1, NOW()),
('Tea & Others', 'tea-others', 'Tea and other non-coffee beverages', 3, 1, NOW()),
('Pastries & Snacks', 'pastries-snacks', 'Fresh pastries and light snacks', 4, 1, NOW())
ON DUPLICATE KEY UPDATE active = 1;

-- Insert sample products
INSERT INTO products (name, description, price, category, image_url, stock, featured, temperature, active, created_at) VALUES
('Classic Espresso', 'Rich and bold espresso shot made from premium coffee beans', 3.99, 'espresso', 'images/espresso.jpg', 50, 1, 'hot', 1, NOW()),
('Caffe Latte', 'Smooth espresso with perfectly steamed milk and a light layer of foam', 4.99, 'latte', 'images/latte.jpg', 45, 1, 'hot', 1, NOW()),
('Cappuccino', 'Equal parts espresso, steamed milk, and foam for the perfect balance', 4.49, 'cappuccino', 'images/cappuccino.jpg', 40, 1, 'hot', 1, NOW()),
('Cold Brew', 'Smooth and refreshing cold-brewed coffee, slow-steeped for 12 hours', 4.29, 'cold_brew', 'images/cold-brew.jpg', 30, 1, 'cold', 1, NOW()),
('Caramel Macchiato', 'Vanilla syrup, steamed milk, bold espresso, and rich caramel drizzle', 5.49, 'macchiato', 'images/macchiato.jpg', 35, 0, 'hot', 1, NOW()),
('Classic Mocha', 'Rich espresso with premium chocolate syrup and steamed milk', 5.29, 'mocha', 'images/mocha.jpg', 38, 1, 'hot', 1, NOW()),
('Iced Americano', 'Bold espresso shots poured over ice with cold water', 3.79, 'americano', 'images/americano.jpg', 42, 0, 'cold', 1, NOW()),
('Frappuccino', 'Blended coffee drink with ice, milk, and your choice of flavoring', 5.99, 'frappuccino', 'images/frappuccino.jpg', 28, 1, 'cold', 1, NOW()),
('Green Tea Latte', 'Premium matcha green tea with steamed milk', 4.79, 'tea', 'images/green-tea.jpg', 25, 0, 'hot', 1, NOW()),
('Chai Tea Latte', 'Spiced chai tea blend with steamed milk and a touch of sweetness', 4.49, 'tea', 'images/chai.jpg', 30, 0, 'hot', 1, NOW()),
('Butter Croissant', 'Flaky, buttery pastry perfect with your morning coffee', 3.49, 'pastries', 'images/croissant.jpg', 15, 0, 'both', 1, NOW()),
('Chocolate Muffin', 'Rich chocolate muffin loaded with chocolate chips', 3.99, 'pastries', 'images/muffin.jpg', 20, 0, 'both', 1, NOW()),
('Blueberry Scone', 'Fresh-baked scone with sweet blueberries', 3.79, 'pastries', 'images/scone.jpg', 18, 0, 'both', 1, NOW()),
('Banana Bread', 'Moist banana bread slice, perfect for sharing', 2.99, 'pastries', 'images/banana-bread.jpg', 12, 0, 'both', 1, NOW())
ON DUPLICATE KEY UPDATE active = 1;

-- Insert sample settings
INSERT INTO settings (setting_key, setting_value, setting_type, description, category, is_public, created_at) VALUES
('store_name', 'Coffee Shop', 'string', 'The name of the coffee shop', 'general', 1, NOW()),
('store_tagline', 'Premium Coffee & Pastries', 'string', 'Store tagline or slogan', 'general', 1, NOW()),
('store_address', '123 Main Street, City, State 12345', 'string', 'Store physical address', 'general', 1, NOW()),
('store_phone', '(555) 123-4567', 'string', 'Store phone number', 'general', 1, NOW()),
('store_email', 'info@coffeeshop.com', 'string', 'Store contact email', 'general', 1, NOW()),
('opening_hours', '{"monday": "6:00 AM - 8:00 PM", "tuesday": "6:00 AM - 8:00 PM", "wednesday": "6:00 AM - 8:00 PM", "thursday": "6:00 AM - 8:00 PM", "friday": "6:00 AM - 9:00 PM", "saturday": "7:00 AM - 9:00 PM", "sunday": "7:00 AM - 7:00 PM"}', 'json', 'Store operating hours', 'general', 1, NOW()),
('tax_rate', '0.08', 'float', 'Tax rate (decimal format, e.g., 0.08 for 8%)', 'billing', 0, NOW()),
('currency', 'USD', 'string', 'Store currency code', 'billing', 1, NOW()),
('low_stock_threshold', '10', 'integer', 'Alert when product stock falls below this number', 'inventory', 0, NOW()),
('max_order_items', '20', 'integer', 'Maximum number of items per order', 'orders', 0, NOW()),
('loyalty_points_rate', '1', 'integer', 'Points earned per dollar spent', 'loyalty', 0, NOW())
ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value);

-- Create indexes for better performance (if not already created)
CREATE INDEX IF NOT EXISTS idx_products_category_featured ON products (category, featured, active);
CREATE INDEX IF NOT EXISTS idx_products_name_search ON products (name);
CREATE INDEX IF NOT EXISTS idx_orders_status_date ON orders (status, created_at);
CREATE INDEX IF NOT EXISTS idx_users_email_active ON users (email, active);

-- Display success message
SELECT 'Database initialized successfully! Default credentials:' as message;
SELECT 'Admin: admin@coffeeshop.com / admin123' as admin_login;
SELECT 'Customer: john.doe@example.com / password123' as customer_login;