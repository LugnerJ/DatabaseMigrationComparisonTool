DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(30),
    is_active BOOLEAN DEFAULT TRUE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON DEFAULT '{}'::json
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    total_price NUMERIC(14, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSON,
    new_data JSON
);
INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and electronic components'),
('Books', 'Physical and electronic books across genres'),
('Clothing', 'Apparel and fashion accessories for all ages'),
('Home & Kitchen', 'Appliances, decor, and furniture for home');
INSERT INTO customers (first_name, last_name, email, phone, metadata) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '{"tier": "gold", "newsletter": true}'::json),
('Bob', 'Jones', 'bob.jones@example.com', '555-0202', '{"tier": "silver", "newsletter": false}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', '{"tier": "bronze", "newsletter": true}'::json),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', '{"tier": "platinum", "newsletter": true}'::json);
INSERT INTO products (category_id, sku, name, description, unit_price, stock_quantity) VALUES
(1, 'ELEC-LAP-001', 'High-Performance Laptop', '16GB RAM, 512GB SSD', 1200.00, 45),
(1, 'ELEC-MOU-002', 'Wireless Optical Mouse', 'Ergonomic design with USB receiver', 25.50, 150),
(2, 'BOOK-SQL-001', 'Mastering PostgreSQL 16', 'Comprehensive guide to advanced SQL and administration', 59.99, 80),
(3, 'CLTH-JCK-001', 'Winter Waterproof Jacket', 'All-weather insulation with hood', 149.99, 30),
(4, 'HOME-BLN-001', 'Countertop High-Speed Blender', '1200W motor with glass jar', 89.99, 60);
INSERT INTO orders (customer_id, status, shipping_address, billing_address, total_amount, tax_amount) VALUES
(1, 'COMPLETED', '123 Main St, Cityville', '123 Main St, Cityville', 1225.50, 98.04),
(2, 'PROCESSING', '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 59.99, 4.80),
(3, 'SHIPPED', '789 Pine Ave, Villageburg', '789 Pine Ave, Villageburg', 239.98, 19.20),
(4, 'PENDING', '321 Elm St, Metropolis', '321 Elm St, Metropolis', 1200.00, 96.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, total_price) VALUES
(1, 1, 1, 1200.00, 0.00, 1200.00),
(1, 2, 1, 25.50, 0.00, 25.50),
(2, 3, 1, 59.99, 0.00, 59.99),
(3, 4, 1, 149.99, 0.00, 149.99),
(3, 5, 1, 89.99, 0.00, 89.99),
(4, 1, 1, 1200.00, 0.00, 1200.00);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
ALTER TABLE customers ALTER COLUMN phone SET DATA TYPE VARCHAR(50);
ALTER TABLE products ALTER COLUMN description SET DATA TYPE TEXT;
ALTER TABLE orders ALTER COLUMN status SET DATA TYPE VARCHAR(100);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name)