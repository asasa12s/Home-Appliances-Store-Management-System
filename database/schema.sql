CREATE DATABASE home_appliances_db;
USE home_appliances_db;

-- Required Table 1: users - User account information
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Required Table 2: products - Product catalog
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image VARCHAR(500),
    category VARCHAR(100) NOT NULL,
    stock_quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Required Table 3: orders - Order headers
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    total_amount DECIMAL(10,2),
    status VARCHAR(50) DEFAULT 'pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Required Table 4: order_items - Items within each order
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Supporting table for cart functionality
CREATE TABLE cart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    product_id INT,
    quantity INT DEFAULT 1,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Sample Data: 15 Home Appliances Products across 5 Categories
INSERT INTO products (name, description, price, image, category, stock_quantity) VALUES

-- Kitchen Category
('Samsung French Door Refrigerator', '28 cu ft French door refrigerator with ice maker and water dispenser', 89999.00, 'https://via.placeholder.com/400x400/3498db/ffffff?text=Samsung+Refrigerator', 'Kitchen', 8),
('LG Microwave Oven 32L', 'Convection microwave with grill function and auto cook menus', 15999.00, 'https://via.placeholder.com/400x400/e74c3c/ffffff?text=LG+Microwave', 'Kitchen', 15),
('Bosch Built-in Dishwasher', '12 place settings dishwasher with multiple wash programs', 45999.00, 'https://via.placeholder.com/400x400/27ae60/ffffff?text=Bosch+Dishwasher', 'Kitchen', 6),

-- Laundry Category  
('Whirlpool Front Load Washer', '8kg front loading washing machine with steam wash technology', 32999.00, 'https://via.placeholder.com/400x400/9b59b6/ffffff?text=Whirlpool+Washer', 'Laundry', 10),
('Samsung Top Load Washer', '7kg top loading fully automatic washing machine', 24999.00, 'https://via.placeholder.com/400x400/f39c12/ffffff?text=Samsung+Washer', 'Laundry', 12),
('LG Dryer Machine', '8kg heat pump dryer with sensor dry technology', 38999.00, 'https://via.placeholder.com/400x400/1abc9c/ffffff?text=LG+Dryer', 'Laundry', 7),

-- Cooling Category
('Daikin Split AC 1.5 Ton', 'Inverter split AC with copper coil and 5 star rating', 42999.00, 'https://via.placeholder.com/400x400/34495e/ffffff?text=Daikin+AC', 'Cooling', 9),
('Blue Star Window AC', '1 ton window AC with rotary compressor', 28999.00, 'https://via.placeholder.com/400x400/2c3e50/ffffff?text=Blue+Star+AC', 'Cooling', 11),
('Voltas Tower Fan', '50 inch tower fan with remote control and timer', 8999.00, 'https://via.placeholder.com/400x400/16a085/ffffff?text=Voltas+Fan', 'Cooling', 20),

-- Cleaning Category
('Dyson Vacuum Cleaner', 'Cordless stick vacuum with cyclone technology', 35999.00, 'https://via.placeholder.com/400x400/8e44ad/ffffff?text=Dyson+Vacuum', 'Cleaning', 8),
('Eureka Forbes Wet & Dry Vacuum', '20L wet and dry vacuum cleaner with blower function', 12999.00, 'https://via.placeholder.com/400x400/d35400/ffffff?text=Eureka+Vacuum', 'Cleaning', 14),
('Black+Decker Steam Mop', 'Steam mop with adjustable steam settings for floor cleaning', 6999.00, 'https://via.placeholder.com/400x400/c0392b/ffffff?text=Steam+Mop', 'Cleaning', 18),

-- Entertainment Category
('Sony 55 inch Smart TV', '4K Ultra HD Smart LED TV with Android TV', 65999.00, 'https://via.placeholder.com/400x400/2980b9/ffffff?text=Sony+Smart+TV', 'Entertainment', 5),
('LG Sound Bar', '2.1 channel soundbar with wireless subwoofer', 18999.00, 'https://via.placeholder.com/400x400/7f8c8d/ffffff?text=LG+Soundbar', 'Entertainment', 12),
('Samsung Home Theater', '5.1 channel home theater system with Bluetooth', 24999.00, 'https://via.placeholder.com/400x400/95a5a6/ffffff?text=Samsung+Theater', 'Entertainment', 8);

ALTER TABLE products CHANGE image image_url VARCHAR(500);
DESCRIBE products;
UPDATE products SET image_url = 
CASE id
    WHEN 1 THEN 'images/products/01_refrigerator.jpg'
    WHEN 2 THEN 'images/products/02_microwave.jpg'
    WHEN 3 THEN 'images/products/03_dishwasher.jpg'
    WHEN 4 THEN 'images/products/04_washer_front.jpg'
    WHEN 5 THEN 'images/products/05_washer_top.jpg'
    WHEN 6 THEN 'images/products/06_dryer.jpg'
    WHEN 7 THEN 'images/products/07_split_ac.jpg'
    WHEN 8 THEN 'images/products/08_window_ac.jpg'
    WHEN 9 THEN 'images/products/09_tower_fan.jpg'
    WHEN 10 THEN 'images/products/10_vacuum.jpg'
    WHEN 11 THEN 'images/products/11_wet_dry_vacuum.jpg'
    WHEN 12 THEN 'images/products/12_steam_mop.jpg'
    WHEN 13 THEN 'images/products/13_smart_tv.jpg'
    WHEN 14 THEN 'images/products/14_soundbar.jpg'
    WHEN 15 THEN 'images/products/15_home_theater.jpg'
END;
SELECT id, name, image_url FROM products ORDER BY id;
SELECT * FROM users;
UPDATE users 
SET password = 'admin123' 
WHERE username = 'admin' AND email = 'admin@homeappliances.com';
SELECT username, email, password FROM users WHERE username = 'admin';
CREATE TABLE contact_messages (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    subject VARCHAR(200),
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read BOOLEAN DEFAULT FALSE
);

-- Insert sample messages (optional)
INSERT INTO contact_messages (name, email, phone, subject, message) VALUES
('John Doe', 'john@email.com', '1234567890', 'Product Inquiry', 'Do you have this in stock?'),
('Jane Smith', 'jane@email.com', NULL, 'Complaint', 'Delivery was late');

-- Verify
SELECT * FROM contact_messages;
ALTER TABLE users ADD COLUMN role VARCHAR(20) DEFAULT 'user';
UPDATE users SET role = 'admin' WHERE username = 'admin';
ALTER TABLE users ADD COLUMN phone VARCHAR(20) AFTER email;
ALTER TABLE users ADD COLUMN address TEXT AFTER phone;
ALTER TABLE users ADD COLUMN profile_image VARCHAR(500) AFTER address;
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP AFTER created_at;

CREATE TABLE messages (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    subject VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'unread',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

SELECT * FROM users;

ALTER TABLE users ADD COLUMN profile_picture VARCHAR(255);
ALTER TABLE users ADD COLUMN phone VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;

ALTER TABLE users ADD COLUMN profile_picture VARCHAR(255) DEFAULT NULL AFTER address;
ALTER TABLE orders ADD COLUMN shipping_name VARCHAR(200) DEFAULT NULL AFTER total_amount;
ALTER TABLE orders ADD COLUMN shipping_city VARCHAR(100) DEFAULT NULL AFTER shipping_address;
ALTER TABLE orders ADD COLUMN shipping_zip VARCHAR(20) DEFAULT NULL AFTER shipping_city;
ALTER TABLE orders ADD COLUMN shipping_phone VARCHAR(20) DEFAULT NULL AFTER shipping_zip;

SELECT * FROM users;