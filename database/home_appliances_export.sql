-- Create and use database
DROP DATABASE IF EXISTS home_appliances_db;
CREATE DATABASE home_appliances_db;
USE home_appliances_db;

-- Table structure for table `users`
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table structure for table `products`
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` text,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(500) DEFAULT NULL,
  `category` varchar(100) NOT NULL,
  `stock_quantity` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table structure for table `orders`
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'pending',
  `shipping_address` text,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table structure for table `order_items`
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table structure for table `cart`
CREATE TABLE `cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sample data for products (15 home appliances across 5 categories)
INSERT INTO `products` (`name`, `description`, `price`, `image`, `category`, `stock_quantity`) VALUES
-- Kitchen Appliances
('Samsung French Door Refrigerator', 'Energy-efficient 28 cu ft French door refrigerator with ice maker and water dispenser', 1299.99, 'images/samsung-french-fridge.jpg', 'Kitchen', 15),
('LG Microwave Oven', '1.5 cu ft countertop microwave with sensor cooking and easy clean interior', 189.99, 'images/lg-microwave.jpg', 'Kitchen', 25),
('Bosch Dishwasher', 'Quiet 24-inch built-in dishwasher with multiple wash cycles and stainless steel tub', 649.99, 'images/bosch-dishwasher.jpg', 'Kitchen', 12),

-- Laundry Appliances  
('Whirlpool Front Load Washer', 'High-efficiency 4.5 cu ft front load washer with steam clean option', 799.99, 'images/whirlpool-washer.jpg', 'Laundry', 18),
('Samsung Top Load Washer', '5.0 cu ft top load washer with activewash sink and vibration reduction', 699.99, 'images/samsung-washer.jpg', 'Laundry', 20),
('LG Electric Dryer', '7.4 cu ft electric dryer with sensor dry and wrinkle care option', 649.99, 'images/lg-dryer.jpg', 'Laundry', 16),

-- Cooling Appliances
('Daikin Split AC Unit', '1.5 ton inverter split AC with copper coil and 5-star energy rating', 549.99, 'images/daikin-ac.jpg', 'Cooling', 22),
('Blue Star Window AC', '1 ton window AC with rotary compressor and anti-corrosive coating', 349.99, 'images/bluestar-window-ac.jpg', 'Cooling', 14),
('Voltas Tower Fan', '50-inch tower fan with remote control and timer function', 129.99, 'images/voltas-tower-fan.jpg', 'Cooling', 30),

-- Cleaning Appliances
('Dyson Cordless Vacuum', 'V11 cordless stick vacuum with powerful suction and LCD screen', 599.99, 'images/dyson-vacuum.jpg', 'Cleaning', 10),
('Eureka Canister Vacuum', 'Lightweight canister vacuum with HEPA filter and pet hair removal', 149.99, 'images/eureka-vacuum.jpg', 'Cleaning', 25),
('Black+Decker Steam Mop', 'Steam mop with washable pads for chemical-free floor cleaning', 79.99, 'images/blackdecker-steammop.jpg', 'Cleaning', 35),

-- Entertainment Appliances
('Sony 55" Smart TV', '4K Ultra HD smart TV with HDR and built-in streaming apps', 899.99, 'images/sony-smart-tv.jpg', 'Entertainment', 8),
('LG Soundbar', '2.1 channel soundbar with wireless subwoofer and Bluetooth connectivity', 199.99, 'images/lg-soundbar.jpg', 'Entertainment', 20),
('Samsung Home Theater', '5.1 channel home theater system with DVD player and USB connectivity', 299.99, 'images/samsung-hometheater.jpg', 'Entertainment', 12);

-- Sample admin user (password: admin123 - hashed with SHA-256)
INSERT INTO `users` (`username`, `email`, `password`, `full_name`, `phone`, `address`) VALUES
('admin', 'admin@homeappliances.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'System Administrator', '555-0123', '123 Admin Street, Tech City, TC 12345');

-- Sample customer user (password: customer123 - hashed with SHA-256)  
INSERT INTO `users` (`username`, `email`, `password`, `full_name`, `phone`, `address`) VALUES
('customer1', 'customer@example.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'John Customer', '555-0456', '456 Customer Ave, User City, UC 67890');
