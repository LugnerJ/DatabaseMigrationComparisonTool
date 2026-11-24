DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) CHECK (credit_limit >= 0.00),
    loyalty_tier VARCHAR(20) DEFAULT 'STANDARD'
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    category_description TEXT,
    is_promoted BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0.00),
    units_in_stock INT NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_applied NUMERIC(5, 2) NOT NULL DEFAULT 0.00 CHECK (discount_applied >= 0.00 AND discount_applied <= 1.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_tier) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', 5000.00, 'GOLD');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_tier) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 7500.00, 'PLATINUM');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_tier) 
VALUES ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', 1000.00, 'STANDARD');

INSERT INTO categories (category_name, category_description, is_promoted) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components', TRUE);

INSERT INTO categories (parent_category_id, category_name, category_description, is_promoted) 
VALUES (1, 'Smartphones', 'Mobile phones and accessories', TRUE);

INSERT INTO categories (parent_category_id, category_name, category_description, is_promoted) 
VALUES (1, 'Laptops', 'Portable computers and workstations', FALSE);

INSERT INTO products (category_id, product_code, product_name, unit_price, units_in_stock) 
VALUES (2, 'PHONE-001', 'Superphone X', 799.99, 150);

INSERT INTO products (category_id, product_code, product_name, unit_price, units_in_stock) 
VALUES (2, 'PHONE-002', 'Budgetphone Y', 299.99, 300);

INSERT INTO products (category_id, product_code, product_name, unit_price, units_in_stock) 
VALUES (3, 'LAPTOP-001', 'Workstation Pro 15', 1499.99, 75);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, shipping_cost, tax_amount) 
VALUES (1, 'COMPLETED', '123 Main St, Cityville', '123 Main St, Cityville', 15.00, 64.00);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, shipping_cost, tax_amount) 
VALUES (2, 'PROCESSING', '456 Market Rd, Townsville', '456 Market Rd, Townsville', 25.00, 120.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) 
VALUES (1, 1, 1, 799.99, 0.05);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) 
VALUES (1, 2, 2, 299.99, 0.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) 
VALUES (2, 3, 1, 1499.99, 0.10);

INSERT INTO audit_logs (table_name, operation_type, record_id, payload) 
VALUES ('customers', 'INSERT', 1, 'Initial seed for customer John Doe');

INSERT INTO audit_logs (table_name, operation_type, record_id, payload) 
VALUES ('products', 'INSERT', 1, 'Initial seed for product Superphone X')