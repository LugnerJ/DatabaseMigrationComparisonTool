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
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_customer_balance CHECK (account_balance >= -1000.00),
    CONSTRAINT chk_loyalty_tier CHECK (loyalty_tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM', 'DIAMOND'))
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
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
    product_name VARCHAR(250) NOT NULL,
    short_description VARCHAR(500),
    full_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    low_stock_threshold INT NOT NULL DEFAULT 5,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(100),
    tags TEXT[],
    is_digital BOOLEAN NOT NULL DEFAULT FALSE,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_product_prices CHECK (unit_price >= 0.00 AND cost_price >= 0.00)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    customer_notes TEXT,
    internal_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT chk_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'PAID', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED'))
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) NOT NULL DEFAULT 'UNFULFILLED',
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_fulfillment_status CHECK (fulfillment_status IN ('UNFULFILLED', 'PARTIAL', 'FULFILLED', 'RETURNED'))
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(150) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    old_state JSON,
    new_state JSON,
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_uuid ON customers(uuid);
CREATE INDEX idx_customers_loyalty ON customers(loyalty_tier);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_categories_slug ON categories(slug);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_available ON products(is_available) WHERE is_available = TRUE;
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_number ON orders(order_number);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_name);
CREATE INDEX idx_audit_logs_performed ON audit_logs(performed_at);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA PUBLIC TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA PUBLIC TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, account_balance, loyalty_tier, preferences) 
VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 150.00, 'SILVER', '{"theme": "dark", "notifications": true}'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 1250.50, 'GOLD', '{"theme": "light", "notifications": false}'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', 50.00, 'BRONZE', '{"theme": "auto", "notifications": true}');

INSERT INTO categories (category_name, slug, description, display_order)
VALUES 
('Electronics', 'electronics', 'Devices, gadgets and electronic components', 1),
('Books', 'books', 'Paperbacks, hardcovers, and e-books', 2),
('Home & Kitchen', 'home-kitchen', 'Appliances and decor for home', 3);

INSERT INTO products (category_id, sku, product_name, short_description, unit_price, cost_price, stock_quantity, tags)
VALUES 
(1, 'ELEC-PHONE-001', 'Smartphone X', 'Latest generation flagship smartphone', 999.99, 650.00, 50, ARRAY['smartphone', 'electronics', 'mobile']),
(1, 'ELEC-LAP-002', 'Pro Laptop 15', 'High performance laptop for professionals', 1499.99, 1100.00, 20, ARRAY['laptop', 'computer', 'pro']),
(2, 'BOOK-SQL-001', 'Mastering PostgreSQL 16', 'Comprehensive guide to advanced PostgreSQL', 49.99, 25.00, 100, ARRAY['book', 'database', 'sql', 'postgres']),
(3, 'HOME-BLND-001', 'Super Blender 3000', 'High speed kitchen blender', 89.99, 45.00, 35, ARRAY['home', 'kitchen', 'appliance']);

INSERT INTO orders (customer_id, order_number, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address)
VALUES 
(1, 'ORD-2023-0001', 'DELIVERED', 1049.98, 84.00, 15.00, 1148.98, '123 Main St, Cityville', '123 Main St, Cityville'),
(2, 'ORD-2023-0002', 'PROCESSING', 49.99, 4.00, 5.00, 58.99, '456 Oak Rd, Townsville', '456 Oak Rd, Townsville');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price, fulfillment_status)
VALUES 
(1, 1, 1, 999.99, 0.00, 999.99, 'FULFILLED'),
(1, 3, 1, 49.99, 0.00, 49.99, 'FULFILLED'),
(2, 3, 1, 49.99, 0.00, 49.99, 'UNFULFILLED');

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, new_state)
VALUES 
('migration_app_user', 'INITIALIZE', 'customers', 1, '{"status": "created"}'),
('migration_app_user', 'INITIALIZE', 'products', 1, '{"status": "created"}')