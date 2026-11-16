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
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_available BOOLEAN DEFAULT TRUE,
    dimensions JSON DEFAULT '{}'::json,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    order_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL CHECK (unit_price_at_purchase >= 0.00),
    discount_applied NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount_applied >= 0.00 AND discount_applied <= 100.00),
    line_total NUMERIC(14, 2) NOT NULL CHECK (line_total >= 0.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INTEGER,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;
GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences, metadata) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', 150, 'Prefers email notifications', '{"theme": "dark", "language": "en"}'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 320, 'Prefers SMS notifications', '{"theme": "light", "language": "en"}'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', 50, 'No preferences specified', '{"theme": "system", "language": "fr"}');

INSERT INTO categories (parent_category_id, category_name, description) VALUES
(NULL, 'Electronics', 'Devices, gadgets, and electronic components'),
(1, 'Computers', 'Laptops, desktops, and peripherals'),
(1, 'Smartphones', 'Mobile phones and accessories');

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, dimensions, weight_kg) VALUES
(2, 'COMP-LAP-001', 'Pro Laptop 15-inch', 1299.99, 45, '{"width": 35.5, "height": 1.8, "depth": 24.0}', 1.850),
(2, 'COMP-MOS-002', 'Wireless Optical Mouse', 29.99, 200, '{"width": 6.5, "height": 3.8, "depth": 11.0}', 0.095),
(3, 'PHONE-FLG-003', 'Flagship Smartphone 5G', 899.50, 80, '{"width": 7.1, "height": 0.8, "depth": 14.6}', 0.170);

INSERT INTO orders (customer_id, order_status, total_amount, shipping_address, billing_address, order_notes) VALUES
(1, 'COMPLETED', 1329.98, '123 Elm Street, Springfield', '123 Elm Street, Springfield', 'Leave package at front door'),
(2, 'PROCESSING', 899.50, '456 Oak Avenue, Metropolis', '456 Oak Avenue, Metropolis', 'Call upon arrival');

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_purchase, discount_applied, line_total) VALUES
(1, 1, 1, 1299.99, 0.00, 1299.99),
(1, 2, 1, 29.99, 0.00, 29.99),
(2, 3, 1, 899.50, 0.00, 899.50);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_values, new_values) VALUES
('migration_script', 'INSERT', 'customers', 1, '{}'::json, '{"email": "john.doe@example.com"}'::json),
('migration_script', 'INSERT', 'products', 1, '{}'::json, '{"sku": "COMP-LAP-001"}'::json);