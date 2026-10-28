DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS addresses CASCADE;

CREATE TABLE addresses (
    address_id SERIAL PRIMARY KEY,
    street_line_one VARCHAR(255) NOT NULL,
    street_line_two VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    uuid UUID DEFAULT gen_random_uuid() NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    account_status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL,
    preferred_language VARCHAR(10) DEFAULT 'en-US' NOT NULL,
    billing_address_id INTEGER REFERENCES addresses(address_id),
    shipping_address_id INTEGER REFERENCES addresses(address_id),
    metadata JSON DEFAULT '{}'::json NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 4) NOT NULL,
    cost_price NUMERIC(12, 4) NOT NULL,
    weight_grams NUMERIC(10, 2),
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    reorder_threshold INTEGER DEFAULT 5 NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    is_featured BOOLEAN DEFAULT FALSE NOT NULL,
    is_available BOOLEAN DEFAULT TRUE NOT NULL,
    attributes JSON DEFAULT '{}'::json NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_reference VARCHAR(64) UNIQUE NOT NULL,
    customer_id INTEGER REFERENCES customers(customer_id) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'UNPAID' NOT NULL,
    shipping_status VARCHAR(50) DEFAULT 'UNFULFILLED' NOT NULL,
    subtotal_amount NUMERIC(12, 4) NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(12, 4) NOT NULL,
    shipping_address_snapshot JSON DEFAULT '{}'::json NOT NULL,
    billing_address_snapshot JSON DEFAULT '{}'::json NOT NULL,
    customer_notes TEXT,
    internal_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    product_id INTEGER REFERENCES products(product_id) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    unit_cost NUMERIC(12, 4) NOT NULL,
    total_price NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_applied NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    item_status VARCHAR(50) DEFAULT 'NORMAL' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_identifier VARCHAR(150) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INTEGER,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    execution_duration_ms NUMERIC(10, 3),
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_uuid ON customers(uuid);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_reference ON orders(order_reference);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_identifier);
CREATE INDEX idx_audit_logs_target ON audit_logs(target_table, target_record_id);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO addresses (street_line_one, city, state_province, postal_code, country) 
VALUES ('123 Migration Way', 'Postgres City', 'SQL', '97201', 'Database Land');

INSERT INTO customers (first_name, last_name, email, phone_number, billing_address_id, shipping_address_id)
VALUES ('Query', 'Executor', 'query.executor@example.com', '555-0199', 1, 1);

INSERT INTO categories (name, slug, description)
VALUES ('Databases', 'databases', 'Relational and non-relational database systems');

INSERT INTO products (sku, name, slug, description, price, cost_price, stock_quantity, category_id)
VALUES ('PG-16-ENT', 'PostgreSQL 16 Enterprise Edition', 'postgresql-16-enterprise', 'The world''s most advanced open source database', 999.9900, 100.0000, 50, 1);

INSERT INTO orders (order_reference, customer_id, subtotal_amount, total_amount, shipping_address_snapshot, billing_address_snapshot)
VALUES ('ORD-2023-0001', 1, 999.9900, 999.9900, '{"street": "123 Migration Way"}'::json, '{"street": "123 Migration Way"}'::json);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, unit_cost, total_price)
VALUES (1, 1, 1, 999.9900, 100.0000, 999.9900);

INSERT INTO audit_logs (actor_identifier, action_type, target_table, target_record_id, new_values)
VALUES ('migration_script', 'INITIALIZE', 'orders', 1, '{"status": "CREATED"}'::json);