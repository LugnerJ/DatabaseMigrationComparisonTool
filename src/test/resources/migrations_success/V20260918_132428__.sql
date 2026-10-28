DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipment_items CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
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
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    internal_notes TEXT,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    display_order INT DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    attributes JSON DEFAULT '{}'::json
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) NOT NULL,
    shipping_fee NUMERIC(10, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150) UNIQUE,
    dispatched_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) DEFAULT 'PREPARING'
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INT REFERENCES shipments(shipment_id),
    order_item_id INT REFERENCES order_items(order_item_id),
    quantity_shipped INT NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_data JSON DEFAULT NULL,
    new_data JSON DEFAULT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN loyalty_tier VARCHAR(50) DEFAULT 'Bronze';
ALTER TABLE products ADD COLUMN supplier_code VARCHAR(100);
ALTER TABLE orders ADD COLUMN tracking_hash VARCHAR(256);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, internal_notes, metadata, loyalty_tier) 
VALUES ('John', 'Doe', 'john.doe@example.com', '+1-555-0199', 5000.00, 'Preferred corporate client with premium SLA terms.', '{"tier_override": true, "segment": "enterprise"}'::json, 'Gold');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, internal_notes, metadata, loyalty_tier) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '+1-555-0142', 2500.00, 'Regular retail consumer with historical dispute resolution.', '{"tier_override": false, "segment": "retail"}'::json, 'Silver');

INSERT INTO categories (category_name, slug, description, display_order, is_visible) 
VALUES ('Electronics', 'electronics', 'High-tech gadgets, computers, and home entertainment devices.', 1, TRUE);

INSERT INTO categories (parent_category_id, category_name, slug, description, display_order, is_visible) 
VALUES (1, 'Smartphones', 'smartphones', 'Latest generation mobile phones and unlocked communication devices.', 1, TRUE);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, dimensions_cm, supplier_code, attributes) 
VALUES (2, 'PHONE-APPL-IP15-128', 'Flagship Smartphone 128GB', 999.99, 150, 0.174, '14.6 x 7.1 x 0.8', 'SUPP-APPL-01', '{"color": "Graphite", "screen_size": "6.1 inch", "warranty_years": 2}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, dimensions_cm, supplier_code, attributes) 
VALUES (2, 'PHONE-ANDR-GS24-256', 'Ultra Flagship Phone 256GB', 899.99, 200, 0.196, '15.2 x 7.4 x 0.9', 'SUPP-SAMS-02', '{"color": "Phantom Black", "screen_size": "6.8 inch", "warranty_years": 1}'::json);

INSERT INTO orders (customer_id, order_status, billing_address, shipping_address, subtotal_amount, tax_amount, shipping_fee, total_amount, payment_method, tracking_hash) 
VALUES (1, 'COMPLETED', '123 Main St, New York, NY 10001', '123 Main St, New York, NY 10001', 999.99, 88.00, 15.00, 1102.99, 'CREDIT_CARD', 'a99933e80147d21bab6b4d3b1451f165');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_line_amount) 
VALUES (1, 1, 1, 999.99, 0.00, 999.99);

INSERT INTO shipments (order_id, carrier_name, tracking_number, estimated_delivery, shipment_status) 
VALUES (1, 'FedEx Express', 'FX-9988776655-US', CURRENT_TIMESTAMP + INTERVAL '2 days', 'DELIVERED');

INSERT INTO shipment_items (shipment_id, order_item_id, quantity_shipped) 
VALUES (1, 1, 1);

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data) 
VALUES ('orders', 1, 'INSERT', NULL, '{"order_id": 1, "status": "COMPLETED", "total": 1102.99}'::json);