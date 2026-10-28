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
    uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    account_balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    loyalty_tier VARCHAR(30) NOT NULL DEFAULT 'BRONZE',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    preferences JSON,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    display_order INT NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    summary VARCHAR(500),
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    dimensions JSON,
    weight_grams INT,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address JSON NOT NULL,
    billing_address JSON NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    internal_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    applied_discount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    fulfillment_status VARCHAR(50) NOT NULL DEFAULT 'UNFULFILLED',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id INT,
    previous_state JSON,
    new_state JSON,
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, account_balance, loyalty_tier, preferences)
VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 150.50, 'SILVER', '{"theme": "dark", "newsletter": true}'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 1200.00, 'GOLD', '{"theme": "light", "newsletter": false}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0300', 25.00, 'BRONZE', '{"theme": "dark", "newsletter": true}');

INSERT INTO categories (name, slug, description, display_order)
VALUES 
('Electronics', 'electronics', 'Gadgets and electronic devices', 1),
('Books', 'books', 'Paperbacks, hardcovers and e-books', 2),
('Home & Kitchen', 'home-kitchen', 'Appliances and decor for your home', 3);

INSERT INTO products (category_id, sku, name, summary, unit_price, cost_price, stock_quantity, dimensions)
VALUES 
(1, 'ELEC-PHONE-001', 'Smartphone X', 'Latest generation flagship smartphone', 999.99, 650.00, 50, '{"length": 15, "width": 7, "height": 1}'),
(1, 'ELEC-LAP-002', 'Pro Laptop 14', 'High performance portable workstation', 1499.99, 1100.00, 25, '{"length": 32, "width": 22, "height": 2}'),
(2, 'BOOK-SQL-001', 'Mastering PostgreSQL 16', 'Comprehensive guide to advanced database management', 49.99, 20.00, 100, '{"length": 24, "width": 18, "height": 4}');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, total_amount, internal_notes)
VALUES 
(1, 'COMPLETED', '{"street": "123 Main St", "city": "Metropolis", "zip": "10001"}', '{"street": "123 Main St", "city": "Metropolis", "zip": "10001"}', 1049.98, 84.00, 15.00, 1148.98, 'Express shipping requested.'),
(2, 'PROCESSING', '{"street": "456 Oak Ave", "city": "Gotham", "zip": "20002"}', '{"street": "456 Oak Ave", "city": "Gotham", "zip": "20002"}', 1499.99, 120.00, 0.00, 1619.99, 'VIP customer delivery.');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, applied_discount, fulfillment_status)
VALUES 
(1, 1, 1, 999.99, 999.99, 0.00, 'FULFILLED'),
(1, 3, 1, 49.99, 49.99, 0.00, 'FULFILLED'),
(2, 2, 1, 1499.99, 1499.99, 0.00, 'PROCESSING');

INSERT INTO audit_logs (actor_name, action_type, target_table, target_id, new_state)
VALUES 
('system', 'INITIALIZE', 'customers', 1, '{"status": "created"}'),
('system', 'INITIALIZE', 'products', 1, '{"status": "created"}');