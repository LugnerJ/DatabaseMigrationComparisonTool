DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_profiles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(50),
    birth_date DATE,
    loyalty_points INTEGER DEFAULT 0,
    preferences TEXT,
    CONSTRAINT fk_user_profile FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INTEGER,
    description TEXT,
    is_promoted BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    delivered_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_user_id INTEGER,
    action_type VARCHAR(100) NOT NULL,
    target_entity VARCHAR(100) NOT NULL,
    entity_id INTEGER,
    payload TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_user FOREIGN KEY (actor_user_id) REFERENCES users(user_id)
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO users (username, email, password_hash) VALUES 
('admin_boss', 'admin@example.com', 'hashed_pw_1'),
('john_doe', 'john@example.com', 'hashed_pw_2'),
('jane_smith', 'jane@example.com', 'hashed_pw_3');

INSERT INTO customer_profiles (user_id, first_name, last_name, phone_number, loyalty_points) VALUES 
(2, 'John', 'Doe', '555-0100', 150),
(3, 'Jane', 'Smith', '555-0200', 320);

INSERT INTO categories (category_name, description, is_promoted) VALUES 
('Electronics', 'Gadgets and devices', TRUE),
('Books', 'Paperbacks and hardcovers', FALSE);

INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity, weight_grams) VALUES 
(1, 'Smartphone X', 'ELEC-SMX-01', 799.99, 45, 180.50),
(1, 'Wireless Earbuds', 'ELEC-WEB-02', 129.99, 120, 45.00),
(2, 'PostgreSQL 16 Guide', 'BOOK-PG16-01', 59.99, 85, 850.00);

INSERT INTO orders (user_id, order_status, total_amount, shipping_address, billing_address, shipping_cost, tax_amount) VALUES 
(2, 'COMPLETED', 929.98, '123 Main St, Cityville', '123 Main St, Cityville', 15.00, 75.00),
(3, 'PROCESSING', 59.99, '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 5.00, 5.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) VALUES 
(1, 1, 1, 799.99, 0.00),
(1, 2, 1, 129.99, 0.00),
(2, 3, 1, 59.99, 0.00);

INSERT INTO audit_logs (actor_user_id, action_type, target_entity, entity_id, payload) VALUES 
(1, 'SYSTEM_INIT', 'database', 1, 'Initial migration executed successfully.');