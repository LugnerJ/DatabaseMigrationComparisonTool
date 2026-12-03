DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) NOT NULL DEFAULT 0.0000,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    metadata JSON,
    is_promotional BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    account_balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    preferences JSON,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    attributes JSON,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    order_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    old_values JSON,
    new_values JSON,
    logged_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO regions (region_code, region_name, tax_rate, is_active) 
VALUES ('NA-01', 'North America East', 0.0825, TRUE);

INSERT INTO regions (region_code, region_name, tax_rate, is_active) 
VALUES ('EU-01', 'European Union Central', 0.1900, TRUE);

INSERT INTO categories (parent_category_id, category_name, description, metadata, is_promotional)
VALUES (NULL, 'Electronics', 'Devices, gadgets and components', '{"department": "tech", "priority": 1}', FALSE);

INSERT INTO categories (parent_category_id, category_name, description, metadata, is_promotional)
VALUES (1, 'Computers', 'Laptops, desktops and accessories', '{"department": "tech", "priority": 2}', TRUE);

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, date_of_birth, loyalty_points, account_balance, status, preferences)
VALUES (1, 'John', 'Doe', 'john.doe.migration.test@example.com', '+1-555-0199', '1985-06-15', 150, 450.75, 'ACTIVE', '{"theme": "dark", "notifications": true}');

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, date_of_birth, loyalty_points, account_balance, status, preferences)
VALUES (2, 'Jane', 'Smith', 'jane.smith.migration.test@example.com', '+44-20-7946-0912', '1990-11-22', 320, 1250.00, 'ACTIVE', '{"theme": "light", "notifications": false}');

INSERT INTO products (category_id, sku, product_name, description, unit_price, cost_price, stock_quantity, weight_kg, dimensions, attributes, is_discontinued)
VALUES (2, 'LAP-PRO-15-X', 'Pro Laptop 15 inch', 'High performance portable computer with advanced processor', 1299.99, 850.00, 45, 1.850, '35x24x2 cm', '{"processor": "Octa-core", "ram_gb": 32, "ssd_tb": 1}', FALSE);

INSERT INTO products (category_id, sku, product_name, description, unit_price, cost_price, stock_quantity, weight_kg, dimensions, attributes, is_discontinued)
VALUES (2, 'MOU-WL-02', 'Wireless Ergonomic Mouse', 'Comfortable wireless mouse for daily productivity', 49.99, 18.50, 200, 0.120, '12x7x4 cm', '{"connectivity": "Bluetooth", "dpi": 4000}', FALSE);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, discount_amount, tax_amount, shipping_amount, total_amount, order_notes)
VALUES (1, 'COMPLETED', '123 Main St, New York, NY 10001', '123 Main St, New York, NY 10001', 1349.98, 50.00, 107.49, 15.00, 1422.47, 'Leave package at front door');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_line_amount)
VALUES (1, 1, 1, 1299.99, 50.00, 1249.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_line_amount)
VALUES (1, 2, 1, 49.99, 0.00, 49.99);

INSERT INTO audit_log (actor_name, action_type, table_name, record_id, old_values, new_values)
VALUES ('migration_admin', 'INITIAL_SEED', 'orders', 1, NULL, '{"status": "COMPLETED", "total": 1422.47}');

ALTER TABLE customers ADD COLUMN internal_rating NUMERIC(3, 2) DEFAULT 3.00;

ALTER TABLE products ADD COLUMN promotional_tag VARCHAR(50);

ALTER TABLE orders ALTER COLUMN order_status SET DEFAULT 'PROCESSING';

GRANT CONNECT ON DATABASE postgres TO app_user;

GRANT USAGE ON SCHEMA public TO app_user;

GRANT SELECT, INSERT, UPDATE ON TABLE customers, orders, order_items TO app_user;

GRANT SELECT ON TABLE regions, categories, products, audit_log TO app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq, orders_order_id_seq, order_items_order_item_id_seq TO app_user;

REVOKE ALL PRIVILEGES ON DATABASE postgres FROM app_user;

GRANT CONNECT ON DATABASE postgres TO app_user;