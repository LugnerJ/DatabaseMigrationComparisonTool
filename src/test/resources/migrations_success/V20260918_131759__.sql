DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS app_users CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    loyalty_points INT DEFAULT 0,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    account_status VARCHAR(50) DEFAULT 'ACTIVE'
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    category_id INT NOT NULL REFERENCES categories(category_id) ON DELETE RESTRICT,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    shipping_fee NUMERIC(10, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INT NOT NULL DEFAULT 1,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    additional_details TEXT
);

GRANT CONNECT ON DATABASE postgres TO report_viewer;
GRANT USAGE ON SCHEMA public TO report_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO app_users (username, email, password_hash) 
VALUES ('admin_user', 'admin@example.com', 'hash_string_placeholder_1');

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets and electronic components');

INSERT INTO categories (category_name, description, parent_category_id) 
VALUES ('Smartphones', 'Mobile phones and accessories', 1);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', 150);

INSERT INTO products (product_name, sku, category_id, unit_price, units_in_stock, weight_kg) 
VALUES ('Super Phone X', 'SPX-9988-US', 2, 999.99, 50, 0.450);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, total_amount, tax_amount, shipping_fee) 
VALUES (1, 'PROCESSING', '123 Main St, Cityville', '123 Main St, Cityville', 1039.98, 80.00, 15.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES (1, 1, 1, 999.99, 0.00, 999.99);

INSERT INTO audit_logs (table_name, operation_type, record_id, performed_by, additional_details) 
VALUES ('orders', 'INSERT', 1, 'admin_user', 'Initial order creation via complex migration script.');

SELECT COUNT(*) FROM app_users;
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_logs