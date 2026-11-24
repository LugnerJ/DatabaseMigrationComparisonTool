DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS app_users CASCADE;

DROP USER IF EXISTS migration_app_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    assigned_user_id INTEGER REFERENCES app_users(user_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id INTEGER,
    details TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE app_users ADD COLUMN profile_data TEXT;
ALTER TABLE app_users DROP COLUMN profile_data;

ALTER TABLE categories ADD COLUMN display_order INTEGER DEFAULT 0;
ALTER TABLE categories DROP COLUMN display_order;

ALTER TABLE products ADD COLUMN weight_grams NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE products DROP COLUMN weight_grams;

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE customers DROP COLUMN notes;

ALTER TABLE orders ADD COLUMN tracking_code VARCHAR(100);
ALTER TABLE orders DROP COLUMN tracking_code;

ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED';
ALTER TABLE order_items DROP COLUMN fulfillment_status;

ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs DROP COLUMN severity_level;

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO app_users (username, email) VALUES ('admin_system', 'admin@internal.local');
INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Gadgets and devices');
INSERT INTO categories (category_name, parent_category_id, description) VALUES ('Smartphones', 1, 'Mobile phones and accessories');
INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity) VALUES (2, 'SuperPhone X', 'SPX-999', 999.99, 50);
INSERT INTO customers (first_name, last_name, email, phone_number) VALUES ('John', 'Doe', 'john.doe@example.com', '555-0199');
INSERT INTO orders (customer_id, assigned_user_id, order_status, total_amount, shipping_address) VALUES (1, 1, 'COMPLETED', 999.99, '123 Main Street, Metropolis');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99);
INSERT INTO audit_logs (actor_name, action_type, target_table, target_id, details) VALUES ('admin_system', 'INSERT', 'orders', 1, 'Initial seed order created');