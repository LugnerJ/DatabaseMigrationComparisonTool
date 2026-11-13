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
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE' CHECK (loyalty_tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM')),
    account_balance NUMERIC(12, 2) DEFAULT 0.00 CHECK (account_balance >= 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    display_order INT DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    summary VARCHAR(500),
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price > 0.00),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price > 0.00),
    weight_kg NUMERIC(8, 3) CHECK (weight_kg >= 0),
    dimensions_cm VARCHAR(50),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    reorder_threshold INT DEFAULT 5,
    is_discontinued BOOLEAN DEFAULT FALSE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_reference UUID NOT NULL UNIQUE,
    order_status VARCHAR(50) DEFAULT 'PENDING' CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED')),
    subtotal_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_reference VARCHAR(255),
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_applied >= 0.00),
    total_price NUMERIC(12, 2) NOT NULL CHECK (total_price >= 0.00),
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED' CHECK (fulfillment_status IN ('UNFULFILLED', 'PARTIAL', 'FULFILLED', 'RETURNED')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    old_values JSON,
    new_values JSON,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_names ON customers(last_name, first_name);
CREATE INDEX idx_categories_slug ON categories(category_slug);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_reference ON orders(order_reference);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_name);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, preferences) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', 'GOLD', 150.50, '{"theme": "dark", "newsletter": true}');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, preferences) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 'PLATINUM', 520.00, '{"theme": "light", "newsletter": false}');

INSERT INTO categories (category_name, category_slug, description, display_order) 
VALUES ('Electronics', 'electronics', 'Devices, gadgets, and electronic components', 1);

INSERT INTO categories (parent_category_id, category_name, category_slug, description, display_order) 
VALUES (1, 'Smartphones', 'smartphones', 'Mobile phones and accessories', 1);

INSERT INTO products (category_id, sku, product_name, summary, description, unit_price, cost_price, weight_kg, stock_quantity) 
VALUES (2, 'PHONE-X99-BLK', 'Smartphone X99', 'High-end flagship smartphone', 'Latest generation processor with stunning OLED screen', 999.99, 600.00, 0.185, 50);

INSERT INTO products (category_id, sku, product_name, summary, description, unit_price, cost_price, weight_kg, stock_quantity) 
VALUES (2, 'PHONE-X99-WHT', 'Smartphone X99 White', 'High-end flagship smartphone in white', 'Latest generation processor with stunning OLED screen in pearl white edition', 999.99, 600.00, 0.185, 30);

INSERT INTO orders (customer_id, order_reference, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address, payment_method) 
VALUES (1, 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'PROCESSING', 999.99, 80.00, 15.00, 1094.99, '123 Main St, Cityville', '123 Main St, Cityville', 'CREDIT_CARD');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price) 
VALUES (1, 1, 1, 999.99, 0.00, 999.99);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, new_values) 
VALUES ('system_init', 'INSERT', 'customers', 1, '{"email": "john.doe@example.com"}');