DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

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
    phone_number VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    metadata TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

INSERT INTO categories (name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components for everyday use');
INSERT INTO categories (name, description) 
VALUES ('Books', 'Literature, educational materials, and fiction books');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points) 
VALUES ('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 150);
INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points) 
VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 75);

INSERT INTO products (category_id, sku, name, description, unit_price, stock_quantity, weight_kg) 
VALUES (1, 'ELEC-LAP-001', 'High Performance Laptop', '15-inch display, 16GB RAM, 512GB SSD', 1299.99, 45, 1.850);
INSERT INTO products (category_id, sku, name, description, unit_price, stock_quantity, weight_kg) 
VALUES (1, 'ELEC-MOU-002', 'Wireless Optical Mouse', 'Ergonomic design with USB receiver', 29.99, 200, 0.120);
INSERT INTO products (category_id, sku, name, description, unit_price, stock_quantity, weight_kg) 
VALUES (2, 'BOOK-SQL-001', 'Advanced PostgreSQL Administration', 'Comprehensive guide to running production databases', 59.99, 80, 0.750);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, total_amount) 
VALUES (1, 'COMPLETED', '123 Maple Street, Cityville', '123 Maple Street, Cityville', 1329.98, 106.40, 15.00, 1451.38);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, line_total) 
VALUES (1, 1, 1, 1299.99, 0.00, 1299.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, line_total) 
VALUES (1, 2, 1, 29.99, 0.00, 29.99);

INSERT INTO audit_logs (table_name, record_id, action_type, new_values) 
VALUES ('orders', 1, 'INSERT', 'Order created successfully for customer 1');