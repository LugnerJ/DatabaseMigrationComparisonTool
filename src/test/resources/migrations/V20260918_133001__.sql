DROP ROLE IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(16) NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(128) DEFAULT current_user,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS permissions CASCADE;
CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(64) UNIQUE NOT NULL,
    permission_description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS roles CASCADE;
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_code VARCHAR(32) UNIQUE NOT NULL,
    role_title VARCHAR(128) NOT NULL,
    priority_level INTEGER DEFAULT 100,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS role_permissions CASCADE;
CREATE TABLE role_permissions (
    role_id INTEGER REFERENCES roles(role_id) ON DELETE RESTRICT,
    permission_id INTEGER REFERENCES permissions(permission_id) ON DELETE RESTRICT,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp(),
    PRIMARY KEY (role_id, permission_id)
);

DROP TABLE IF EXISTS users CASCADE;
CREATE TABLE users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(64),
    last_name VARCHAR(64),
    is_verified BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp(),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS user_roles CASCADE;
CREATE TABLE user_roles (
    user_id BIGINT REFERENCES users(user_id) ON DELETE RESTRICT,
    role_id INTEGER REFERENCES roles(role_id) ON DELETE RESTRICT,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp(),
    PRIMARY KEY (user_id, role_id)
);

DROP TABLE IF EXISTS categories CASCADE;
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    category_name VARCHAR(128) NOT NULL,
    category_slug VARCHAR(128) UNIQUE NOT NULL,
    display_order INTEGER DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS products CASCADE;
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight_grams NUMERIC(10, 2),
    is_available BOOLEAN DEFAULT TRUE,
    metadata_blob TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp(),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS orders CASCADE;
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES users(user_id) ON DELETE RESTRICT,
    order_status VARCHAR(32) NOT NULL DEFAULT 'PENDING',
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp(),
    fulfilled_at TIMESTAMP WITHOUT TIME ZONE
);

DROP TABLE IF EXISTS order_items CASCADE;
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id BIGINT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity_ordered INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS product_reviews CASCADE;
CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE RESTRICT,
    user_id BIGINT REFERENCES users(user_id) ON DELETE RESTRICT,
    rating_score INTEGER NOT NULL,
    review_title VARCHAR(255),
    review_body TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

DROP TABLE IF EXISTS system_configurations CASCADE;
CREATE TABLE system_configurations (
    config_key VARCHAR(128) PRIMARY KEY,
    config_value TEXT NOT NULL,
    description TEXT,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT clock_timestamp()
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO system_configurations (config_key, config_value, description) 
VALUES ('MAINTENANCE_MODE', 'false', 'Global flag to toggle system-wide maintenance mode preventing user checkouts.');

INSERT INTO roles (role_code, role_title, priority_level) 
VALUES ('SYS_ADMIN', 'System Administrator', 1000), ('STORE_MANAGER', 'Store Manager', 500), ('CUSTOMER', 'Standard Customer', 10);

INSERT INTO permissions (permission_name, permission_description) 
VALUES ('MANAGE_USERS', 'Allows creation, deletion, and modification of user accounts.'),
       ('MANAGE_PRODUCTS', 'Allows adding and updating catalog products.'),
       ('VIEW_REPORTS', 'Allows access to financial and analytical reports.');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id 
FROM roles r, permissions p 
WHERE r.role_code = 'SYS_ADMIN';

INSERT INTO categories (category_name, category_slug, display_order) 
VALUES ('Electronics', 'electronics', 10), ('Books', 'books', 20);

INSERT INTO products (category_id, sku, product_name, product_description, unit_price, stock_quantity, weight_grams)
VALUES (1, 'ELEC-LAPTOP-001', 'High Performance Laptop 16-inch', 'A very fast laptop for software development and heavy database migrations.', 1499.99, 45, 2100.00),
       (2, 'BOOK-SQL-001', 'Advanced PostgreSQL Internals', 'Deep dive into database engine execution plans, WAL logs, and concurrency control.', 59.99, 120, 750.00);

INSERT INTO users (username, email_address, password_hash, first_name, last_name, is_verified)
VALUES ('admin_user', 'admin@example.com', 'dummy_hashed_string_value_for_security', 'System', 'Administrator', TRUE),
       ('john_doe', 'john.doe@example.com', 'dummy_hashed_string_value_for_security', 'John', 'Doe', TRUE);

INSERT INTO user_roles (user_id, role_id)
SELECT u.user_id, r.role_id 
FROM users u, roles r 
WHERE u.username = 'admin_user' AND r.role_code = 'SYS_ADMIN';

INSERT INTO user_roles (user_id, role_id)
SELECT u.user_id, r.role_id 
FROM users u, roles r 
WHERE u.username = 'john_doe' AND r.role_code = 'CUSTOMER';

INSERT INTO orders (customer_id, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address)
SELECT u.user_id, 'COMPLETED', 1499.99, 120.00, 15.00, 1634.99, '123 Main Street, Cityville', '123 Main Street, Cityville'
FROM users u 
WHERE u.username = 'john_doe';

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_purchase, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price
FROM orders o, products p
WHERE p.sku = 'ELEC-LAPTOP-001';

INSERT INTO product_reviews (product_id, user_id, rating_score, review_title, review_body, is_approved)
SELECT p.product_id, u.user_id, 5, 'Absolute Beast!', 'This laptop handles heavy SQL queries and running multi-threaded processes like a breeze.', TRUE
FROM products p, users u
WHERE p.sku = 'ELEC-LAPTOP-001' AND u.username = 'john_doe';

INSERT INTO audit_log (table_name, record_id, action_type, new_data)
VALUES ('products', 1, 'INSERT', 'Product ELEC-LAPTOP-001 added to inventory via migration script.');