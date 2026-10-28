DROP ROLE IF EXISTS migration_user;

CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INT DEFAULT 0
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INT NOT NULL CHECK (units_in_stock >= 0),
    discontinued BOOLEAN DEFAULT FALSE,
    product_details TEXT
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00)
);

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and electronic components for everyday use'),
('Books', 'Literature, educational materials, fiction, and non-fiction titles'),
('Home & Kitchen', 'Appliances, cookware, and decorative items for residential properties'),
('Apparel', 'Clothing, footwear, and fashion accessories for all seasons'),
('Sports', 'Equipment and gear for outdoor activities and athletic training');

INSERT INTO customers (first_name, last_name, email, phone, is_active, loyalty_points) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', TRUE, 120),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', TRUE, 45),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0103', FALSE, 0),
('Diana', 'Prince', 'diana.prince@example.com', '555-0104', TRUE, 890),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '555-0105', TRUE, 310);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, product_details) VALUES
(1, 'Smartphone X', 'ELEC-SMX-001', 799.99, 150, 'Latest generation smartphone with high-res camera'),
(1, 'Wireless Earbuds', 'ELEC-WEB-002', 129.99, 300, 'Active noise cancelling Bluetooth earbuds'),
(2, 'SQL Database Design', 'BOOK-SQL-001', 49.99, 85, 'Comprehensive guide to relational database architecture'),
(2, 'Advanced PostgreSQL', 'BOOK-PGS-002', 64.99, 40, 'Deep dive into performance tuning and administration'),
(3, 'Stainless Steel Kettle', 'HOME-KET-001', 39.99, 120, 'Rapid boil electric kettle with auto shut-off'),
(4, 'Running Shoes', 'APPA-RUN-001', 89.99, 210, 'Lightweight breathable mesh athletic footwear'),
(5, 'Yoga Mat', 'SPOR-YOG-001', 25.00, 175, 'Non-slip eco-friendly exercise yoga mat');

INSERT INTO orders (customer_id, order_date, shipped_date, order_status, shipping_address, shipping_city, shipping_country, shipping_postal_code, freight_charge) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '4 days', 'Delivered', '123 Maple Street', 'Springfield', 'USA', '62701', 15.00),
(2, CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP - INTERVAL '2 days', 'Shipped', '456 Oak Avenue', 'Shelbyville', 'USA', '62702', 10.50),
(4, CURRENT_TIMESTAMP - INTERVAL '1 day', NULL, 'Processing', '789 Pine Road', 'Capital City', 'USA', '62703', 25.00),
(5, CURRENT_TIMESTAMP, NULL, 'Pending', '321 Elm Boulevard', 'Ogdenville', 'USA', '62704', 5.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 799.99, 1, 0.00),
(1, 2, 129.99, 1, 0.10),
(2, 3, 49.99, 2, 0.05),
(3, 4, 64.99, 1, 0.00),
(3, 6, 89.99, 2, 0.15),
(4, 5, 39.99, 1, 0.00),
(4, 7, 25.00, 3, 0.20);

GRANT CONNECT ON DATABASE postgres TO migration_user;
GRANT USAGE ON SCHEMA public TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;

SELECT current_database(), current_user;