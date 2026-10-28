DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_app_user;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(20) DEFAULT 'Standard'
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    product_details JSON DEFAULT '{}'::json
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    freight NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    extra_data JSON DEFAULT '{}'::json
);

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and electronic accessories'),
('Books', 'Paperbacks, hardcovers, and digital publications'),
('Clothing', 'Apparel and fashion items for all ages'),
('Home & Kitchen', 'Appliances, furniture, and kitchenware'),
('Sports', 'Sports equipment and outdoor gear');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_tier) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 'Gold'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 'Silver'),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 'Standard'),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', 'Platinum'),
('Evan', 'Wright', 'evan.wright@example.com', '555-0505', 'Standard');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, product_details) VALUES
(1, 'Wireless Mouse', 'EL-WM-001', 29.99, 150, '{"color": "black", "wireless": true}'),
(1, 'Mechanical Keyboard', 'EL-MK-002', 89.99, 75, '{"switches": "blue", "rgb": true}'),
(2, 'SQL Database Design', 'BK-SQL-101', 45.50, 200, '{"pages": 400, "author": "John Doe"}'),
(2, 'Advanced PostgreSQL', 'BK-PG-102', 59.99, 120, '{"pages": 550, "author": "Jane Smith"}'),
(3, 'Cotton T-Shirt', 'CL-TS-201', 19.99, 300, '{"sizes": ["S", "M", "L", "XL"], "material": "100% cotton"}'),
(4, 'Coffee Maker', 'HK-CM-301', 129.99, 50, '{"capacity": "12 cups", "programmable": true}'),
(5, 'Yoga Mat', 'SP-YM-401', 24.99, 180, '{"thickness": "6mm", "material": "TPE"}');

INSERT INTO orders (customer_id, required_date, shipped_date, status, shipping_address, shipping_city, shipping_country, freight) VALUES
(1, CURRENT_TIMESTAMP + INTERVAL '3 days', CURRENT_TIMESTAMP + INTERVAL '1 day', 'Shipped', '123 Main St', 'Metropolis', 'USA', 12.50),
(2, CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 'Processing', '456 Oak Ave', 'Gotham', 'USA', 8.00),
(3, CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP, 'Delivered', '789 Pine Rd', 'Star City', 'USA', 15.00),
(4, CURRENT_TIMESTAMP + INTERVAL '7 days', NULL, 'Pending', '321 Elm St', 'Central City', 'USA', 22.50),
(5, CURRENT_TIMESTAMP + INTERVAL '4 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'Shipped', '654 Maple Dr', 'Coast City', 'USA', 10.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 29.99, 2, 0.00),
(1, 3, 45.50, 1, 0.05),
(2, 2, 89.99, 1, 0.10),
(3, 5, 19.99, 3, 0.00),
(4, 6, 129.99, 1, 0.00),
(5, 7, 24.99, 2, 0.15),
(5, 4, 59.99, 1, 0.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, extra_data) VALUES
('categories', 'INSERT', 1, '{"status": "success"}'),
('customers', 'INSERT', 1, '{"status": "success"}'),
('products', 'INSERT', 1, '{"status": "success"}'),
('orders', 'INSERT', 1, '{"status": "success"}'),
('order_items', 'INSERT', 1, '{"status": "success"}');

ALTER TABLE categories ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE customers ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE products ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE orders ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE order_items ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;

REVOKE DELETE ON orders FROM migration_app_user;
REVOKE DELETE ON order_items FROM migration_app_user;
REVOKE DELETE ON products FROM migration_app_user;

SELECT count(*) FROM categories;
SELECT count(*) FROM customers;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;
SELECT count(*) FROM order_items;
SELECT count(*) FROM audit_logs;