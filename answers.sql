
-- 1. Create the Database
CREATE DATABASE inventory_db;
USE inventory_db;



-- Table for product categories
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- Table for suppliers
CREATE TABLE suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100)
);

-- Table for storage locations/warehouses
CREATE TABLE locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL, 
    address VARCHAR(255)
);

-- Table for products
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Many-to-Many relationship between Products and Locations
CREATE TABLE inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    location_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    last_restocked DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);


-- Insert  categories data
INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices and components'),
('Office Supplies', 'Pens, paper, staplers, etc.'),
('Furniture', 'Desks, chairs, and storage units');

-- Insert  suppliers data
INSERT INTO suppliers (supplier_name, contact_name, phone, email) VALUES
('CleanTechnologies Inc.', 'Ann Wanjiku', '1234567', 'cleantech@gmail.com'),
('SupplyWorld Ltd.', 'James Kamau', '8765432', 'supplyworld@gmail.com');

-- Insert  locations data
INSERT INTO locations (location_name, address) VALUES
('Main Warehouse', '123 Moi ave, Tech City'),
('Store Downtown', '456 Main St, Tech City');

-- Insert  products data
INSERT INTO products (product_name, description, price, category_id, supplier_id) VALUES
('Wireless Mouse', 'Wireless mouse with USB receiver', 1000.00, 1, 1),
('Keyboard', 'RGB backlit mechanical keyboard', 499.00, 1, 1),
('Stapler', 'Standard office stapler', 400.00, 2, 2);

-- Insert sample inventory records
INSERT INTO inventory (product_id, location_id, quantity, last_restocked) VALUES
(1, 1, 100, '2024-7-15'), 
(1, 2, 25, '2025-10-20'),  
(2, 1, 50, '2023-8-10'),  
(3, 1, 200, '2025-09-01'), -- 200 Staplers in Main Warehouse
(3, 2, 35, '2024-10-25');  -- 35 Staplers in Store Downtown
