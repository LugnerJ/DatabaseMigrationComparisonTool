DROP ROLE IF EXISTS migration_app_user;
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
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    weight_grams NUMERIC(10, 2),
    attributes JSON,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    customer_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(14, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    item_status VARCHAR(50) DEFAULT 'PROCESSING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id INT,
    old_data JSON,
    new_data JSON,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_uuid ON customers(uuid);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_name);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (category_name, category_slug, description, is_featured, display_order)
VALUES 
('Electronics', 'electronics', 'Devices, gadgets, and electronic components', TRUE, 1),
('Books', 'books', 'Physical and electronic books', FALSE, 2),
('Home & Kitchen', 'home-kitchen', 'Appliances and tools for home and kitchen', TRUE, 3);

INSERT INTO categories (parent_id, category_name, category_slug, description, is_featured, display_order)
VALUES 
(1, 'Smartphones', 'smartphones', 'Mobile phones and accessories', TRUE, 1),
(1, 'Laptops', 'laptops', 'Portable computers and notebooks', TRUE, 2),
(2, 'Programming', 'programming', 'Software development and programming books', FALSE, 1);

INSERT INTO customers (first_name, last_name, email, phone_number, metadata)
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '+1-555-0101', '{"tier": "gold", "preferences": {"newsletter": true}}'::json),
('Bob', 'Jones', 'bob.jones@example.com', '+1-555-0102', '{"tier": "silver", "preferences": {"newsletter": false}}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '+1-555-0103', '{"tier": "bronze", "preferences": {"newsletter": true}}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, stock_quantity, weight_grams, attributes)
VALUES 
(4, 'PHONE-001', 'SuperPhone X', 999.99, 650.00, 150, 180.00, '{"brand": "TechCorp", "color": "Black", "storage": "128GB"}'::json),
(5, 'LAPTOP-001', 'DevBook Pro 16', 2499.99, 1800.00, 45, 2000.00, '{"brand": "ComputeInc", "ram": "32GB", "cpu": "M-Series"}'::json),
(6, 'BOOK-001', 'Mastering PostgreSQL 16', 59.99, 25.00, 300, 750.50, '{"author": "Database Expert", "pages": 650, "format": "Paperback"}'::json);

INSERT INTO orders (customer_id, order_status, total_amount, tax_amount, shipping_amount, billing_address, shipping_address, customer_notes)
VALUES 
(1, 'COMPLETED', 1059.98, 80.00, 15.00, '123 Main St, Cityville', '123 Main St, Cityville', 'Leave at front door'),
(2, 'PROCESSING', 2514.99, 190.00, 25.00, '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 'Signature required');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, discount_applied, item_status)
VALUES 
(1, 1, 1, 999.99, 999.99, 0.00, 'FULFILLED'),
(1, 3, 1, 59.99, 59.99, 0.00, 'FULFILLED'),
(2, 2, 1, 2499.99, 2499.99, 0.00, 'PROCESSING');

INSERT INTO audit_logs (actor_name, action_type, target_table, target_id, old_data, new_data)
VALUES 
('system', 'INSERT', 'customers', 1, NULL, '{"customer_id": 1, "email": "alice.smith@example.com"}'::json),
('system', 'INSERT', 'orders', 1, NULL, '{"order_id": 1, "total_amount": 1059.98}'::json);