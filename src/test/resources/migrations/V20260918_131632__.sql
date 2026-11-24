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
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    metadata JSON DEFAULT '{}'::json NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    attributes JSON DEFAULT '{}'::json NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT price_must_be_positive CHECK (unit_price >= 0.00)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fulfilled_at TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    product_id INTEGER REFERENCES products(product_id) NOT NULL,
    quantity INTEGER DEFAULT 1 NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT quantity_must_be_positive CHECK (quantity > 0)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INTEGER,
    log_details JSON DEFAULT '{}'::json NOT NULL,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

INSERT INTO customers (first_name, last_name, email, phone_number, is_active, metadata)
VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', TRUE, '{"tier": "gold", "loyalty_points": 1500}'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', TRUE, '{"tier": "silver", "loyalty_points": 800}'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', FALSE, '{"tier": "bronze", "loyalty_points": 120}');

INSERT INTO categories (parent_category_id, category_name, category_code, description)
VALUES 
(NULL, 'Electronics', 'ELEC', 'Electronic devices and accessories'),
(1, 'Computers', 'COMP', 'Laptops, desktops, and components'),
(1, 'Smartphones', 'PHONE', 'Mobile phones and gadgets');

INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity, attributes)
VALUES 
(2, 'Pro Laptop 15', 'COMP-LAP-015', 1299.99, 45, '{"brand": "TechCorp", "ram_gb": 16, "storage_gb": 512}'),
(2, 'Wireless Ergonomic Mouse', 'COMP-MSE-002', 49.99, 200, '{"brand": "ErgoGear", "wireless": true, "dpi": 4000}'),
(3, 'Flagship Phone 5G', 'PHONE-FLG-5G', 899.50, 85, '{"brand": "MobileX", "screen_size": 6.5, "storage_gb": 256}');

INSERT INTO orders (customer_id, order_status, total_amount, shipping_address, billing_address)
VALUES 
(1, 'COMPLETED', 1349.98, '123 Elm Street, Springfield, IL', '123 Elm Street, Springfield, IL'),
(2, 'PROCESSING', 899.50, '456 Oak Avenue, Metropolis, NY', '456 Oak Avenue, Metropolis, NY');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
VALUES 
(1, 1, 1, 1299.99, 0.00, 1299.99),
(1, 2, 1, 49.99, 0.00, 49.99),
(2, 3, 1, 899.50, 0.00, 899.50);

INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, log_details)
VALUES 
('system', 'BULK_INSERT', 'customers', 1, '{"status": "success", "count": 3}'),
('system', 'BULK_INSERT', 'products', 1, '{"status": "success", "count": 3}');

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user