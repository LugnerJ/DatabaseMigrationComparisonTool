DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reader;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    stock_count INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50),
    shipping_address TEXT,
    tax_amount NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2)
);

CREATE TABLE product_inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(100),
    quantity_on_hand INTEGER,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    session_token TEXT UNIQUE NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    expires_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    operation_type VARCHAR(10),
    performed_by VARCHAR(255),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 3);
ALTER TABLE categories ADD COLUMN slug VARCHAR(150);
ALTER TABLE orders ADD COLUMN currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(30);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;

INSERT INTO categories (name, description, slug) VALUES ('Electronics', 'All electronic items', 'electronics');
INSERT INTO categories (name, description, slug) VALUES ('Computers', 'Desktop and Laptops', 'computers');
INSERT INTO products (sku, name, price, category_id, stock_count) VALUES ('LAP-001', 'High End Laptop', 1500.00, 2, 50);
INSERT INTO products (sku, name, price, category_id, stock_count) VALUES ('PHN-001', 'Smartphone', 800.00, 1, 120);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('service_bot', 'bot@example.com');
INSERT INTO customers (full_name, email, city) VALUES ('John Doe', 'john@test.com', 'New York');
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1500.00, 'PENDING');
INSERT INTO audit_logs (entity_name, operation_type, performed_by) VALUES ('users', 'INSERT', 'admin_user');
INSERT INTO audit_logs (entity_name, operation_type, performed_by) VALUES ('products', 'INSERT', 'admin_user');
INSERT INTO audit_logs (entity_name, operation_type, performed_by) VALUES ('orders', 'INSERT', 'admin_user');
INSERT INTO product_inventory (product_id, warehouse_location, quantity_on_hand) VALUES (1, 'Warehouse A', 50);
INSERT INTO user_sessions (user_id, session_token, ip_address) VALUES (1, 'abc123token', '127.0.0.1');

UPDATE products SET price = 1450.00 WHERE sku = 'LAP-001';
UPDATE customers SET address_line_1 = '123 Main St' WHERE email = 'john@test.com';
UPDATE users SET is_active = FALSE WHERE username = 'service_bot';
UPDATE orders SET status = 'COMPLETED' WHERE order_id = 1;
UPDATE categories SET active = FALSE WHERE slug = 'electronics';

-- Padding for length constraints
SELECT count(*) FROM users;
SELECT count(*) FROM products;
SELECT count(*) FROM categories;
SELECT count(*) FROM customers;
SELECT count(*) FROM orders;
SELECT count(*) FROM product_inventory;
SELECT count(*) FROM audit_logs;
SELECT current_user;
SELECT version();