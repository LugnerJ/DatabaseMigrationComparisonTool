DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    preferences TEXT,
    account_balance NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_grams NUMERIC(8, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    total_line_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_balance) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', 150, 45.50);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_balance) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 300, 120.00);

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES ('Electronics', 'Devices, gadgets, and more', TRUE, 1);

INSERT INTO categories (parent_category_id, category_name, description, is_featured, display_order) 
VALUES (1, 'Smartphones', 'Latest mobile phones and accessories', TRUE, 1);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, dimensions) 
VALUES (2, 'ELEC-PHONE-001', 'SuperPhone X', 799.99, 50, 175.50, '150x70x8mm');

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, dimensions) 
VALUES (2, 'ELEC-PHONE-002', 'BudgetPhone Lite', 299.99, 120, 160.00, '145x68x9mm');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, shipping_cost, tax_amount, discount_amount, total_amount) 
VALUES (1, 'COMPLETED', '123 Elm St, Springfield', '123 Elm St, Springfield', 15.00, 64.00, 0.00, 878.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_line_price, fulfillment_status) 
VALUES (1, 1, 1, 799.99, 799.99, 'FULFILLED');

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data) 
VALUES ('customers', 1, 'INSERT', NULL, 'ID: 1, Name: John Doe');

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data) 
VALUES ('orders', 1, 'INSERT', NULL, 'ID: 1, Total: 878.99')