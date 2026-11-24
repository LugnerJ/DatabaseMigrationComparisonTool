DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(150) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    display_order INTEGER DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_title VARCHAR(100),
    phone_number VARCHAR(50),
    email_address VARCHAR(255),
    website_url VARCHAR(255),
    physical_address TEXT,
    postal_code VARCHAR(20),
    country_code VARCHAR(3) DEFAULT 'USA',
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_id BIGINT REFERENCES categories(category_id),
    supplier_id BIGINT REFERENCES suppliers(supplier_id),
    short_description VARCHAR(500),
    long_description TEXT,
    unit_price NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    compare_at_price NUMERIC(12, 4),
    cost_price NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    dimensions_json JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    billing_address_line1 VARCHAR(255) NOT NULL,
    billing_address_line2 VARCHAR(255),
    billing_city VARCHAR(100) NOT NULL,
    billing_state VARCHAR(100),
    billing_zip_code VARCHAR(20) NOT NULL,
    billing_country VARCHAR(100) NOT NULL DEFAULT 'United States',
    shipping_address_line1 VARCHAR(255),
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_zip_code VARCHAR(20),
    shipping_country VARCHAR(100),
    total_spent NUMERIC(14, 4) DEFAULT 0.0000,
    tier VARCHAR(20) DEFAULT 'Standard',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_number BIGSERIAL UNIQUE,
    customer_id UUID REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'Unpaid',
    shipping_method VARCHAR(100),
    subtotal_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    shipping_fee NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    total_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    promo_code VARCHAR(50),
    shipping_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    processed_at TIMESTAMP WITH TIME ZONE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    cancelled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id),
    product_id UUID REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(12, 4) DEFAULT 0.0000,
    total_price NUMERIC(14, 4) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'Unfulfilled',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    estimated_delivery_date TIMESTAMP WITH TIME ZONE,
    actual_delivery_date TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) NOT NULL DEFAULT 'Label Created',
    shipping_cost NUMERIC(12, 4) DEFAULT 0.0000,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id UUID REFERENCES products(product_id),
    quantity_changed INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    performed_by UUID REFERENCES app_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id VARCHAR(100) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by_user VARCHAR(150),
    client_ip VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE orders ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_supplier ON products(supplier_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_shipments_order ON shipments(order_id);
CREATE INDEX idx_inventory_logs_product ON inventory_logs(product_id);
CREATE INDEX idx_audit_trails_table_record ON audit_trails(table_name, record_id);

DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON TABLE app_users TO app_read_user;
GRANT SELECT ON TABLE categories TO app_read_user;
GRANT SELECT ON TABLE suppliers TO app_read_user;
GRANT SELECT ON TABLE products TO app_read_user;
GRANT SELECT ON TABLE customers TO app_read_user;
GRANT SELECT ON TABLE orders TO app_read_user;
GRANT SELECT ON TABLE order_items TO app_read_user;
GRANT SELECT ON TABLE shipments TO app_read_user;
GRANT SELECT ON TABLE inventory_logs TO app_read_user;
GRANT SELECT ON TABLE audit_trails TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_logs TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_trails TO app_write_user;

INSERT INTO categories (category_name, slug, description, display_order)
VALUES 
('Electronics', 'electronics', 'Consumer electronics and gadgets including smart devices ' || COALESCE((SELECT 'and accessories'::text), ''), 1 * 10),
('Home Appliances', 'home-appliances', 'Kitchen and living room appliances, refrigerators, microwave ovens, and more', (2 * 5) + 10);

INSERT INTO suppliers (company_name, contact_name, contact_title, phone_number, email_address, website_url, country_code, is_preferred)
VALUES
('Global Tech Corp', 'John Doe', 'VP of Sales', '+1-555-0199', 'sales@' || 'globaltech.com', 'https://www.' || 'globaltech.com', 'USA', TRUE),
('Apex Appliances', 'Jane Smith', 'Logistics Manager', '+1-555-0144', 'contact@' || 'apexappliances.com', 'https://www.' || 'apexappliances.com', 'CAN', FALSE);

INSERT INTO products (sku, product_name, category_id, supplier_id, short_description, unit_price, cost_price, quantity_in_stock, reorder_level, dimensions_json)
VALUES
(
    'ELEC-SMART-001', 
    'Quantum Smart Watch', 
    (SELECT category_id FROM categories WHERE slug = 'electronics' LIMIT 1),
    (SELECT supplier_id FROM suppliers WHERE company_name = 'Global Tech Corp' LIMIT 1),
    'Next-generation wearable health tracker with high-definition AMOLED display and multi-sport mode tracking capabilities',
    199.9900 + 49.9900 - 0.0100, 
    120.0000 * 0.95, 
    150 + 25,
    15 * 2,
    '{"width_cm": 4.2, "height_cm": 4.8, "depth_cm": 1.2, "weight_g": 45.0}'::json
),
(
    'APPL-MICRO-002',
    'Apex 1200W Microwave',
    (SELECT category_id FROM categories WHERE slug = 'home-appliances' LIMIT 1),
    (SELECT supplier_id FROM suppliers WHERE company_name = 'Apex Appliances' LIMIT 1),
    'High-capacity countertop microwave oven with smart inverter technology and sensor cooking modes',
    149.9900 * 1.15,
    90.0000,
    50,
    10,
    '{"width_cm": 52.0, "height_cm": 32.0, "depth_cm": 41.0, "weight_g": 12500.0}'::json
);

INSERT INTO customers (first_name, last_name, email_address, phone_number, billing_address_line1, billing_city, billing_state, billing_zip_code, billing_country, total_spent)
VALUES
('Alice', 'Johnson', 'alice.johnson@' || 'domain.com', '555-123-4567', '123 Pine St', 'Seattle', 'WA', '98101', 'United States', 249.9800),
('Bob', 'Miller', 'bob.miller@' || 'example.org', '555-987-6543', '456 Oak Ave', 'Vancouver', 'BC', 'V6B 1A1', 'Canada', 172.4885);

INSERT INTO orders (customer_id, order_status, payment_status, shipping_method, subtotal_amount, tax_amount, shipping_fee, discount_amount, total_amount, placed_at, is_gift)
VALUES
(
    (SELECT customer_id FROM customers WHERE email_address = 'alice.johnson@domain.com' LIMIT 1),
    'Processed',
    'Paid',
    'FedEx Priority Express Overnight',
    249.9800,
    249.9800 * 0.10, 
    15.0000,
    0.0000,
    249.9800 + (249.9800 * 0.10) + 15.0000,
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    TRUE
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price)
VALUES
(
    (SELECT order_id FROM orders ORDER BY placed_at DESC LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'ELEC-SMART-001' LIMIT 1),
    1,
    249.9800,
    0.0000,
    249.9800
);

INSERT INTO shipments (order_id, carrier_name, tracking_number, estimated_delivery_date, actual_delivery_date, shipment_status, shipping_cost)
VALUES
(
    (SELECT order_id FROM orders ORDER BY placed_at DESC LIMIT 1),
    'FedEx',
    'TRK' || CAST(EXTRACT(EPOCH FROM CURRENT_TIMESTAMP) AS BIGINT),
    CURRENT_TIMESTAMP + INTERVAL '1 day',
    NULL,
    'Shipped',
    15.0000
);

INSERT INTO audit_trails (table_name, record_id, action_type, old_values, new_values, performed_by_user, client_ip)
VALUES
(
    'orders',
    (SELECT CAST(order_id AS VARCHAR) FROM orders ORDER BY placed_at DESC LIMIT 1),
    'INSERT',
    NULL,
    '{"order_status": "Processed", "payment_status": "Paid"}'::jsonb,
    'system_migration',
    '127.0.0.1'
);