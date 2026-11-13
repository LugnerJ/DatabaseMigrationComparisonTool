DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) CHECK (credit_limit >= 0.00),
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    preferred_language VARCHAR(10) DEFAULT 'en',
    notes TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0.00),
    weight_kg NUMERIC(8, 3) CHECK (weight_kg > 0.000),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    reorder_threshold INTEGER NOT NULL DEFAULT 5,
    is_discontinued BOOLEAN DEFAULT FALSE,
    manufacture_date DATE,
    metadata JSON
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address_line1 VARCHAR(150) NOT NULL,
    shipping_address_line2 VARCHAR(150),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(64) NOT NULL,
    operation_type VARCHAR(16) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(64) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON
);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO report_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_log TO app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO app_user;

GRANT SELECT ON customers TO report_user;
GRANT SELECT ON categories TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT ON audit_log TO report_user;

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_points, preferred_language, notes) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', 1000.00, 50, 'en', 'Frequent buyer');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_points, preferred_language, notes) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 2500.00, 120, 'en', 'VIP customer');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_points, preferred_language, notes) 
VALUES ('Hans', 'Mueller', 'hans.mueller@example.com', '555-0300', 1500.00, 10, 'de', 'Corporate client');

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components', TRUE, 1);

INSERT INTO categories (category_name, parent_category_id, description, is_featured, display_order) 
VALUES ('Smartphones', 1, 'Mobile phones and accessories', TRUE, 2);

INSERT INTO categories (category_name, parent_category_id, description, is_featured, display_order) 
VALUES ('Laptops', 1, 'Portable computers and notebooks', TRUE, 3);

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES ('Books', 'Printed and electronic books', FALSE, 4);

INSERT INTO products (sku, product_name, category_id, unit_price, weight_kg, stock_quantity, reorder_threshold, manufacture_date, metadata) 
VALUES ('ELEC-SM-001', 'Smartphone X', 2, 699.99, 0.175, 150, 10, '2023-01-15', '{"color": "black", "storage": "128GB"}');

INSERT INTO products (sku, product_name, category_id, unit_price, weight_kg, stock_quantity, reorder_threshold, manufacture_date, metadata) 
VALUES ('ELEC-SM-002', 'Smartphone Y', 2, 899.99, 0.185, 80, 5, '2023-03-20', '{"color": "silver", "storage": "256GB"}');

INSERT INTO products (sku, product_name, category_id, unit_price, weight_kg, stock_quantity, reorder_threshold, manufacture_date, metadata) 
VALUES ('ELEC-LP-001', 'UltraBook 14', 3, 1299.99, 1.250, 45, 8, '2023-02-10', '{"processor": "i7", "ram": "16GB"}');

INSERT INTO products (sku, product_name, category_id, unit_price, weight_kg, stock_quantity, reorder_threshold, manufacture_date, metadata) 
VALUES ('BOOK-SQL-01', 'Mastering PostgreSQL', 4, 49.99, 0.850, 200, 15, '2022-11-01', '{"pages": 500, "binding": "hardcover"}');

INSERT INTO orders (customer_id, order_date, shipped_date, order_status, shipping_address_line1, shipping_city, shipping_postal_code, shipping_country, tax_amount, shipping_cost, discount_amount, total_amount, internal_notes) 
VALUES (1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '4 days', 'DELIVERED', '123 Elm St', 'Springfield', '62701', 'USA', 49.00, 15.00, 0.00, 763.99, 'Leave at front door');

INSERT INTO orders (customer_id, order_date, shipped_date, order_status, shipping_address_line1, shipping_city, shipping_postal_code, shipping_country, tax_amount, shipping_cost, discount_amount, total_amount, internal_notes) 
VALUES (2, CURRENT_TIMESTAMP - INTERVAL '2 days', NULL, 'PROCESSING', '456 Oak Ave', 'Metropolis', '54321', 'USA', 91.00, 20.00, 10.00, 1300.99, 'Express shipping requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES (1, 1, 1, 699.99, 0.00, 699.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES (2, 3, 1, 1299.99, 10.00, 1289.99);

INSERT INTO audit_log (table_name, operation_type, record_id, old_values, new_values) 
VALUES ('customers', 'INSERT', 1, NULL, '{"customer_id": 1, "first_name": "John", "last_name": "Doe"}');

INSERT INTO audit_log (table_name, operation_type, record_id, old_values, new_values) 
VALUES ('products', 'INSERT', 1, NULL, '{"product_id": 1, "sku": "ELEC-SM-001", "unit_price": 699.99}')