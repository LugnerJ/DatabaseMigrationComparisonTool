DROP ROLE IF EXISTS migration_app_user;
CREATE ROLE migration_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS addresses CASCADE;

CREATE TABLE addresses (
    id SERIAL PRIMARY KEY,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON NOT NULL DEFAULT '{}'::json
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    address_id INT REFERENCES addresses(id) ON DELETE RESTRICT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    loyalty_points INT DEFAULT 0 NOT NULL,
    account_balance NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    birth_date DATE,
    preferences JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    parent_id INT REFERENCES categories(id) ON DELETE RESTRICT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INT DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0 NOT NULL,
    reorder_threshold INT DEFAULT 5 NOT NULL,
    category_id INT REFERENCES categories(id) ON DELETE RESTRICT,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    dimensions JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) ON DELETE RESTRICT NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_address_id INT REFERENCES addresses(id) ON DELETE RESTRICT NOT NULL,
    billing_address_id INT REFERENCES addresses(id) ON DELETE RESTRICT NOT NULL,
    subtotal NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    notes TEXT,
    order_metadata JSON NOT NULL DEFAULT '{}'::json,
    placed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE RESTRICT NOT NULL,
    product_id INT REFERENCES products(id) ON DELETE RESTRICT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000 NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED' NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO addresses (street, city, state, postal_code, country, metadata) 
VALUES ('123 Migration St', 'Postgres City', 'SQL State', '12345', 'Database Land', '{"source": "seed"}'::json);

INSERT INTO customers (first_name, last_name, email, phone_number, address_id, account_balance, preferences)
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0199', 1, 150.00, '{"theme": "dark", "notifications": true}'::json);

INSERT INTO categories (name, description, display_order)
VALUES ('Electronics', 'Devices and gadgets', 1);

INSERT INTO products (sku, name, description, price, cost_price, stock_quantity, category_id, dimensions)
VALUES ('ELEC-001', 'Super Widget', 'A very useful widget for everyday database migrations.', 49.99, 20.00, 100, 1, '{"weight": 1.2, "unit": "kg"}'::json);

INSERT INTO orders (customer_id, order_status, shipping_address_id, billing_address_id, subtotal, tax_amount, shipping_cost, total_amount, order_metadata)
VALUES (1, 'COMPLETED', 1, 1, 49.99, 5.00, 10.00, 64.99, '{"channel": "web", "ip": "127.0.0.1"}'::json);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, tax_rate, discount_applied, fulfillment_status)
VALUES (1, 1, 1, 49.99, 49.99, 0.1000, 0.00, 'FULFILLED');

INSERT INTO audit_logs (table_name, record_id, action_type, new_values)
VALUES ('orders', 1, 'INSERT', '{"order_id": 1, "total": 64.99}'::json);