DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_profiles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP ROLE IF EXISTS migration_app_user;

CREATE ROLE migration_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    metadata JSON DEFAULT '{}'::json NOT NULL
);

CREATE TABLE customer_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(20),
    birth_date DATE,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    preferences JSON DEFAULT '{}'::json NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE SET NULL,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    dimensions JSON DEFAULT '{}'::json NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
    order_status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address JSON DEFAULT '{}'::json NOT NULL,
    billing_address JSON DEFAULT '{}'::json NOT NULL,
    placed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fulfilled_at TIMESTAMP,
    cancelled_at TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_user_id INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    target_record_id INTEGER,
    old_values JSON,
    new_values JSON,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO users (username, email, password_hash, metadata) 
VALUES ('admin_system', 'admin@internal.system', 'hashed_secure_string_998877', '{"role": "superuser", "department": "IT"}'::json);

INSERT INTO users (username, email, password_hash, metadata) 
VALUES ('john_doe', 'john.doe@example.com', 'hashed_secure_string_112233', '{"role": "customer", "tier": "gold"}'::json);

INSERT INTO customer_profiles (user_id, first_name, last_name, phone_number, birth_date, loyalty_points, preferences) 
VALUES (2, 'John', 'Doe', '+15550199', '1985-06-15', 1250, '{"newsletter": true, "theme": "dark"}'::json);

INSERT INTO categories (category_name, description, is_visible) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components', TRUE);

INSERT INTO categories (parent_category_id, category_name, description, is_visible) 
VALUES (1, 'Smartphones', 'Mobile phones and accessories', TRUE);

INSERT INTO products (category_id, sku, product_name, description, unit_price, stock_quantity, dimensions) 
VALUES (2, 'PHONE-X99-BLK', 'Flagship Smartphone X99', 'Latest generation high-end smartphone with OLED screen', 999.99, 150, '{"weight_g": 185, "height_mm": 146, "width_mm": 70}'::json);

INSERT INTO products (category_id, sku, product_name, description, unit_price, stock_quantity, dimensions) 
VALUES (2, 'PHONE-S88-WHT', 'Midrange Smartphone S88', 'Reliable everyday smartphone with great battery life', 499.99, 300, '{"weight_g": 195, "height_mm": 150, "width_mm": 75}'::json);

INSERT INTO orders (user_id, order_status, total_amount, shipping_address, billing_address) 
VALUES (2, 'COMPLETED', 1499.98, '{"street": "123 Main St", "city": "Metropolis", "country": "US"}'::json, '{"street": "123 Main St", "city": "Metropolis", "country": "US"}'::json);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES (1, 1, 1, 999.99, 0.00, 999.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES (1, 2, 1, 499.99, 0.00, 499.99);

INSERT INTO audit_logs (actor_user_id, action_type, target_table, target_record_id, new_values) 
VALUES (1, 'INSERT', 'users', 2, '{"username": "john_doe", "email": "john.doe@example.com"}'::json);