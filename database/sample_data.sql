-- Sample Data for Coffee Shop Database
-- Run this after schema.sql to populate with test data

USE coffee_shop;

-- Insert categories
INSERT INTO categories (name, slug, description, sort_order) VALUES
('Espresso', 'espresso', 'Rich and bold espresso-based drinks', 1),
('Americano', 'americano', 'Classic americano coffee variations', 2),
('Latte', 'latte', 'Creamy latte with steamed milk', 3),
('Cappuccino', 'cappuccino', 'Perfect balance of espresso and foam', 4),
('Macchiato', 'macchiato', 'Espresso "marked" with steamed milk', 5),
('Mocha', 'mocha', 'Chocolate-infused coffee drinks', 6),
('Cold Brew', 'cold_brew', 'Smooth cold-brewed coffee', 7),
('Frappuccino', 'frappuccino', 'Blended ice coffee drinks', 8),
('Tea', 'tea', 'Premium tea selection', 9),
('Pastries', 'pastries', 'Fresh baked pastries and snacks', 10);

-- Insert admin user (password: admin123)
INSERT INTO users (name, email, password_hash, role) VALUES
('Admin User', 'admin@coffeeshop.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

-- Insert sample customers (password: password123)
INSERT INTO users (name, email, password_hash, role, phone, address, city, state, zip_code) VALUES
('John Smith', 'john@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', '555-0101', '123 Main St', 'Anytown', 'CA', '90210'),
('Jane Doe', 'jane@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', '555-0102', '456 Oak Ave', 'Somewhere', 'NY', '10001'),
('Mike Johnson', 'mike@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', '555-0103', '789 Pine St', 'Elsewhere', 'TX', '73301'),
('Sarah Wilson', 'sarah@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', '555-0104', '321 Elm Dr', 'Nowhere', 'FL', '33101'),
('David Brown', 'david@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', '555-0105', '654 Maple Ln', 'Anywhere', 'WA', '98101');

-- Insert sample products
INSERT INTO products (name, description, price, category, category_id, image_url, stock, sku, calories, caffeine_content, featured, temperature, ingredients) VALUES

-- Espresso
('Classic Espresso', 'Rich, full-bodied espresso shot with perfect crema. Our signature blend of premium Arabica beans.', 2.99, 'espresso', 1, 'products/espresso-classic.jpg', 100, 'ESP001', 5, 63, 1, 'hot', 'Premium Arabica coffee beans'),
('Double Espresso', 'Double shot of our classic espresso for the ultimate coffee experience.', 4.99, 'espresso', 1, 'products/espresso-double.jpg', 100, 'ESP002', 10, 126, 0, 'hot', 'Premium Arabica coffee beans (double shot)'),
('Espresso Romano', 'Traditional espresso served with a twist of lemon peel.', 3.49, 'espresso', 1, 'products/espresso-romano.jpg', 50, 'ESP003', 5, 63, 0, 'hot', 'Premium Arabica coffee beans, lemon peel'),

-- Americano
('Classic Americano', 'Espresso diluted with hot water for a smooth, rich coffee experience.', 3.99, 'americano', 2, 'products/americano-classic.jpg', 100, 'AME001', 15, 63, 1, 'both', 'Premium Arabica coffee beans, hot water'),
('Iced Americano', 'Our classic americano served over ice with cold water.', 4.49, 'americano', 2, 'products/americano-iced.jpg', 80, 'AME002', 15, 63, 0, 'cold', 'Premium Arabica coffee beans, cold water, ice'),
('Long Black', 'Australian-style americano with espresso poured over hot water.', 4.29, 'americano', 2, 'products/americano-long-black.jpg', 60, 'AME003', 15, 63, 0, 'hot', 'Premium Arabica coffee beans, hot water'),

-- Latte
('Classic Latte', 'Smooth espresso with steamed milk and light foam. A coffee shop favorite.', 5.49, 'latte', 3, 'products/latte-classic.jpg', 100, 'LAT001', 150, 63, 1, 'both', 'Premium Arabica coffee beans, whole milk'),
('Vanilla Latte', 'Our classic latte enhanced with rich vanilla syrup.', 5.99, 'latte', 3, 'products/latte-vanilla.jpg', 80, 'LAT002', 180, 63, 1, 'both', 'Premium Arabica coffee beans, whole milk, vanilla syrup'),
('Caramel Latte', 'Decadent latte with sweet caramel syrup and caramel drizzle.', 6.49, 'latte', 3, 'products/latte-caramel.jpg', 70, 'LAT003', 220, 63, 0, 'both', 'Premium Arabica coffee beans, whole milk, caramel syrup'),
('Hazelnut Latte', 'Nutty and aromatic latte with premium hazelnut flavoring.', 5.99, 'latte', 3, 'products/latte-hazelnut.jpg', 60, 'LAT004', 190, 63, 0, 'both', 'Premium Arabica coffee beans, whole milk, hazelnut syrup'),

-- Cappuccino
('Classic Cappuccino', 'Perfect balance of espresso, steamed milk, and dense foam.', 4.99, 'cappuccino', 4, 'products/cappuccino-classic.jpg', 100, 'CAP001', 80, 63, 1, 'hot', 'Premium Arabica coffee beans, whole milk'),
('Cinnamon Cappuccino', 'Traditional cappuccino dusted with aromatic cinnamon.', 5.49, 'cappuccino', 4, 'products/cappuccino-cinnamon.jpg', 70, 'CAP002', 85, 63, 0, 'hot', 'Premium Arabica coffee beans, whole milk, cinnamon'),
('Dry Cappuccino', 'Extra foamy cappuccino with minimal steamed milk.', 4.99, 'cappuccino', 4, 'products/cappuccino-dry.jpg', 50, 'CAP003', 60, 63, 0, 'hot', 'Premium Arabica coffee beans, milk foam'),

-- Macchiato
('Caramel Macchiato', 'Espresso "marked" with vanilla steamed milk and caramel drizzle.', 5.99, 'macchiato', 5, 'products/macchiato-caramel.jpg', 80, 'MAC001', 240, 75, 1, 'both', 'Premium Arabica coffee beans, whole milk, vanilla syrup, caramel sauce'),
('Classic Macchiato', 'Traditional espresso macchiato with a dollop of foam.', 4.49, 'macchiato', 5, 'products/macchiato-classic.jpg', 60, 'MAC002', 20, 75, 0, 'hot', 'Premium Arabica coffee beans, milk foam'),
('Coconut Macchiato', 'Tropical twist on the classic with coconut milk and coconut flakes.', 6.49, 'macchiato', 5, 'products/macchiato-coconut.jpg', 40, 'MAC003', 180, 75, 0, 'both', 'Premium Arabica coffee beans, coconut milk, coconut flakes'),

-- Mocha
('Classic Mocha', 'Perfect blend of espresso, chocolate, and steamed milk topped with whipped cream.', 6.49, 'mocha', 6, 'products/mocha-classic.jpg', 90, 'MOC001', 350, 95, 1, 'both', 'Premium Arabica coffee beans, chocolate syrup, whole milk, whipped cream'),
('White Chocolate Mocha', 'Luxurious white chocolate mocha with espresso and steamed milk.', 6.99, 'mocha', 6, 'products/mocha-white.jpg', 70, 'MOC002', 380, 95, 0, 'both', 'Premium Arabica coffee beans, white chocolate syrup, whole milk, whipped cream'),
('Dark Chocolate Mocha', 'Rich dark chocolate mocha for the ultimate indulgence.', 6.99, 'mocha', 6, 'products/mocha-dark.jpg', 60, 'MOC003', 320, 95, 0, 'both', 'Premium Arabica coffee beans, dark chocolate syrup, whole milk, whipped cream'),

-- Cold Brew
('Classic Cold Brew', 'Smooth, less acidic coffee steeped cold for 12+ hours.', 4.49, 'cold_brew', 7, 'products/coldbrew-classic.jpg', 100, 'COL001', 5, 200, 1, 'cold', 'Premium Arabica coffee beans, cold water'),
('Vanilla Cold Brew', 'Our signature cold brew enhanced with vanilla syrup.', 4.99, 'cold_brew', 7, 'products/coldbrew-vanilla.jpg', 80, 'COL002', 45, 200, 0, 'cold', 'Premium Arabica coffee beans, cold water, vanilla syrup'),
('Nitro Cold Brew', 'Cold brew infused with nitrogen for a creamy, smooth texture.', 5.49, 'cold_brew', 7, 'products/coldbrew-nitro.jpg', 50, 'COL003', 5, 200, 1, 'cold', 'Premium Arabica coffee beans, cold water, nitrogen'),

-- Frappuccino
('Coffee Frappuccino', 'Blended iced coffee drink with whipped cream topping.', 6.99, 'frappuccino', 8, 'products/frappuccino-coffee.jpg', 80, 'FRA001', 420, 95, 1, 'cold', 'Premium Arabica coffee, milk, ice, whipped cream, sugar'),
('Caramel Frappuccino', 'Blended coffee with caramel syrup and caramel drizzle.', 7.49, 'frappuccino', 8, 'products/frappuccino-caramel.jpg', 70, 'FRA002', 470, 95, 1, 'cold', 'Premium Arabica coffee, milk, caramel syrup, ice, whipped cream, caramel sauce'),
('Mocha Frappuccino', 'Chocolate and coffee blended with ice and topped with whipped cream.', 7.49, 'frappuccino', 8, 'products/frappuccino-mocha.jpg', 60, 'FRA003', 450, 95, 0, 'cold', 'Premium Arabica coffee, chocolate syrup, milk, ice, whipped cream'),

-- Tea
('Earl Grey Tea', 'Classic bergamot-infused black tea blend.', 3.49, 'tea', 9, 'products/tea-earl-grey.jpg', 100, 'TEA001', 2, 40, 0, 'hot', 'Black tea, bergamot oil'),
('Green Tea', 'Antioxidant-rich green tea with delicate flavor.', 3.29, 'tea', 9, 'products/tea-green.jpg', 100, 'TEA002', 2, 25, 0, 'both', 'Premium green tea leaves'),
('Chamomile Tea', 'Caffeine-free herbal tea perfect for relaxation.', 3.29, 'tea', 9, 'products/tea-chamomile.jpg', 80, 'TEA003', 2, 0, 0, 'hot', 'Dried chamomile flowers'),
('Chai Latte', 'Spiced black tea with steamed milk and aromatic spices.', 5.49, 'tea', 9, 'products/tea-chai-latte.jpg', 70, 'TEA004', 120, 40, 1, 'both', 'Black tea, spices (cinnamon, cardamom, ginger), whole milk'),

-- Pastries
('Croissant', 'Buttery, flaky French pastry perfect with coffee.', 2.99, 'pastries', 10, 'products/pastry-croissant.jpg', 30, 'PAS001', 280, 0, 0, 'both', 'Flour, butter, yeast, salt'),
('Chocolate Croissant', 'Classic croissant filled with rich dark chocolate.', 3.49, 'pastries', 10, 'products/pastry-chocolate-croissant.jpg', 25, 'PAS002', 350, 0, 0, 'both', 'Flour, butter, dark chocolate, yeast, salt'),
('Blueberry Muffin', 'Fresh baked muffin bursting with wild blueberries.', 3.99, 'pastries', 10, 'products/pastry-blueberry-muffin.jpg', 40, 'PAS003', 380, 0, 1, 'both', 'Flour, blueberries, eggs, butter, sugar'),
('Banana Bread', 'Moist, homemade banana bread slice.', 3.49, 'pastries', 10, 'products/pastry-banana-bread.jpg', 20, 'PAS004', 320, 0, 0, 'both', 'Bananas, flour, eggs, butter, sugar, nuts'),
('Danish Pastry', 'Flaky pastry with sweet cream cheese filling.', 4.49, 'pastries', 10, 'products/pastry-danish.jpg', 15, 'PAS005', 420, 0, 0, 'both', 'Flour, butter, cream cheese, sugar, eggs');

-- Insert sample orders
INSERT INTO orders (user_id, order_number, status, subtotal, tax_amount, total, order_type, payment_method, payment_status, billing_name, billing_email) VALUES
(2, 'ORD001', 'completed', 12.48, 1.00, 13.48, 'pickup', 'card', 'completed', 'John Smith', 'john@example.com'),
(3, 'ORD002', 'preparing', 8.98, 0.72, 9.70, 'pickup', 'card', 'completed', 'Jane Doe', 'jane@example.com'),
(4, 'ORD003', 'pending', 15.97, 1.28, 17.25, 'delivery', 'paypal', 'pending', 'Mike Johnson', 'mike@example.com'),
(5, 'ORD004', 'completed', 6.49, 0.52, 7.01, 'pickup', 'cash', 'completed', 'Sarah Wilson', 'sarah@example.com'),
(6, 'ORD005', 'ready', 11.98, 0.96, 12.94, 'pickup', 'card', 'completed', 'David Brown', 'david@example.com');

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, size) VALUES
-- Order 1 (John Smith)
(1, 4, 1, 5.49, 5.49, 'Large'), -- Classic Latte
(1, 5, 1, 5.99, 5.99, 'Medium'), -- Vanilla Latte
(1, 21, 1, 2.99, 2.99, NULL), -- Croissant

-- Order 2 (Jane Doe)
(2, 1, 1, 2.99, 2.99, NULL), -- Classic Espresso
(2, 11, 1, 4.99, 4.99, 'Large'), -- Classic Cappuccino
(2, 23, 1, 3.99, 3.99, NULL), -- Blueberry Muffin

-- Order 3 (Mike Johnson)
(3, 16, 1, 6.49, 6.49, 'Large'), -- Classic Mocha
(3, 18, 1, 6.99, 6.99, 'Medium'), -- Coffee Frappuccino
(3, 22, 1, 3.49, 3.49, NULL), -- Chocolate Croissant

-- Order 4 (Sarah Wilson)
(4, 16, 1, 6.49, 6.49, 'Medium'), -- Classic Mocha

-- Order 5 (David Brown)
(5, 15, 1, 4.49, 4.49, 'Large'), -- Classic Cold Brew
(5, 20, 1, 5.49, 5.49, 'Large'), -- Chai Latte
(5, 24, 1, 3.49, 3.49, NULL); -- Banana Bread

-- Insert sample reviews
INSERT INTO reviews (user_id, product_id, order_id, rating, title, comment, verified_purchase) VALUES
(2, 4, 1, 5, 'Perfect Latte!', 'The Classic Latte is absolutely perfect. Smooth, creamy, and the right balance of coffee and milk.', 1),
(2, 21, 1, 4, 'Good croissant', 'Flaky and buttery, goes great with coffee. Could be a bit warmer.', 1),
(3, 1, 2, 5, 'Best Espresso in Town', 'Rich, bold flavor with perfect crema. This is how espresso should taste!', 1),
(4, 16, 4, 5, 'Amazing Mocha', 'The perfect blend of chocolate and coffee. Will definitely order again!', 1),
(6, 15, 5, 4, 'Great Cold Brew', 'Smooth and less acidic than regular coffee. Perfect for hot days.', 1),
(6, 20, 5, 5, 'Love the Chai Latte', 'Perfect spice blend and creamy texture. Best chai latte I have had!', 1);

-- Insert sample coupons
INSERT INTO coupons (code, name, description, type, value, minimum_order_amount, usage_limit, valid_until) VALUES
('WELCOME10', 'Welcome Discount', 'Get 10% off your first order', 'percentage', 10.00, 5.00, 100, '2025-12-31 23:59:59'),
('SAVE5', 'Save $5', 'Get $5 off orders over $20', 'fixed_amount', 5.00, 20.00, 50, '2025-12-31 23:59:59'),
('FREESHIP', 'Free Delivery', 'Free delivery on orders over $15', 'free_shipping', 0.00, 15.00, NULL, '2025-12-31 23:59:59');

-- Insert loyalty points
INSERT INTO loyalty_points (user_id, order_id, points, type, description) VALUES
(2, 1, 13, 'earned', 'Points earned from order ORD001'),
(3, 2, 10, 'earned', 'Points earned from order ORD002'),
(4, 3, 17, 'earned', 'Points earned from order ORD003'),
(5, 4, 7, 'earned', 'Points earned from order ORD004'),
(6, 5, 13, 'earned', 'Points earned from order ORD005'),
(2, NULL, 50, 'bonus', 'Welcome bonus points');

-- Insert system settings
INSERT INTO settings (setting_key, setting_value, setting_type, description, category, is_public) VALUES
('site_name', 'Coffee Shop', 'string', 'Website name', 'general', 1),
('currency', 'USD', 'string', 'Default currency', 'general', 1),
('tax_rate', '0.08', 'float', 'Tax rate (8%)', 'financial', 0),
('delivery_fee', '2.99', 'float', 'Standard delivery fee', 'delivery', 1),
('free_delivery_threshold', '25.00', 'float', 'Minimum order for free delivery', 'delivery', 1),
('loyalty_points_rate', '1', 'integer', 'Points per dollar spent', 'loyalty', 0),
('business_hours', '{"monday": "6:00-22:00", "tuesday": "6:00-22:00", "wednesday": "6:00-22:00", "thursday": "6:00-22:00", "friday": "6:00-23:00", "saturday": "7:00-23:00", "sunday": "7:00-21:00"}', 'json', 'Business operating hours', 'general', 1),
('contact_email', 'hello@coffeeshop.com', 'string', 'Customer service email', 'contact', 1),
('contact_phone', '(555) 123-CAFE', 'string', 'Customer service phone', 'contact', 1),
('address', '123 Coffee Street, Bean City, BC 12345', 'string', 'Store address', 'contact', 1);

-- Update order timestamps for realistic data
UPDATE orders SET created_at = DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 30) DAY) WHERE id = 1;
UPDATE orders SET created_at = DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 7) DAY) WHERE id = 2;
UPDATE orders SET created_at = DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 3) DAY) WHERE id = 3;
UPDATE orders SET created_at = DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 1) DAY) WHERE id = 4;
UPDATE orders SET created_at = DATE_SUB(NOW(), INTERVAL FLOOR(RAND() * 12) HOUR) WHERE id = 5;

-- Set completed orders completion time
UPDATE orders SET completed_at = DATE_ADD(created_at, INTERVAL 15 MINUTE) WHERE status = 'completed';

-- Sample cart items for active users
INSERT INTO cart (user_id, product_id, quantity, size) VALUES
(3, 7, 1, 'Large'), -- Jane has Caramel Latte in cart
(3, 23, 2, NULL), -- Jane has 2 Blueberry Muffins in cart
(4, 19, 1, 'Medium'), -- Mike has Caramel Frappuccino in cart
(5, 1, 2, NULL); -- Sarah has 2 Classic Espressos in cart

-- End of sample data