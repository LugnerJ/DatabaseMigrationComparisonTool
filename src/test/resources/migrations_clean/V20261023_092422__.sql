DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_app;

CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    balance NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_payload TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    parent_category_id UUID REFERENCES categories(category_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id UUID REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(6, 2),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_street VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    promo_code VARCHAR(50)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id),
    product_id UUID REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    item_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory (
    inventory_id UUID PRIMARY KEY,
    product_id UUID REFERENCES products(product_id),
    warehouse_code VARCHAR(50) NOT NULL,
    bin_location VARCHAR(50),
    quantity_on_hand INTEGER DEFAULT 0,
    quantity_reserved INTEGER DEFAULT 0,
    last_audit_date TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE shipping_details (
    shipping_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipping_method VARCHAR(50),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(10, 2)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id UUID NOT NULL,
    old_data TEXT,
    new_data TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN estimated_shipping_weight NUMERIC(8, 2);

GRANT USAGE ON SCHEMA public TO migration_analyst;
GRANT SELECT ON customers TO migration_analyst;
GRANT SELECT ON categories TO migration_analyst;
GRANT SELECT ON products TO migration_analyst;
GRANT SELECT ON orders TO migration_analyst;
GRANT SELECT ON order_items TO migration_analyst;
GRANT SELECT ON inventory TO migration_analyst;
GRANT SELECT ON shipping_details TO migration_analyst;
GRANT SELECT ON audit_logs TO migration_analyst;

GRANT ALL PRIVILEGES ON TABLE customers TO migration_app;
GRANT ALL PRIVILEGES ON TABLE categories TO migration_app;
GRANT ALL PRIVILEGES ON TABLE products TO migration_app;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_app;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_app;
GRANT ALL PRIVILEGES ON TABLE inventory TO migration_app;
GRANT ALL PRIVILEGES ON TABLE shipping_details TO migration_app;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_app;

INSERT INTO categories (category_id, category_name, description, parent_category_id)
VALUES 
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Electronics', 'Devices, gadgets, and components', NULL),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Computers', 'Desktop PCs, laptops, and servers', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'Accessories', 'Cables, chargers, and peripheral equipment', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11');

INSERT INTO products (product_id, category_id, sku, product_name, description, price, cost, weight_kg, dimensions_cm, is_discontinued, internal_notes)
VALUES 
(
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 
    'LAP-PRO-15', 
    'Developer Pro Laptop 15"', 
    'High performance workstation laptop optimized for software engineering and compilation workloads.', 
    1899.99, 
    1100.00, 
    2.10, 
    '35x24x1.8', 
    FALSE, 
    'Main supplier: TechCorp. Margin targets met.'
),
(
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 
    'USB-C-DOCK', 
    'Multi-port USB-C Docking Station', 
    'Expansion hub offering HDMI, Ethernet, USB 3.0 ports, and power delivery integration.', 
    89.99, 
    35.00, 
    0.35, 
    '12x5x1.5', 
    FALSE, 
    'Requires checking compatibility logs on returns.'
);

INSERT INTO customers (customer_id, first_name, middle_name, last_name, email, phone, balance, is_active, preferences_payload)
VALUES 
(
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 
    'John', 
    'Robert', 
    'Doe', 
    'john.doe@enterprise-domain.invalid', 
    '+1-555-0199', 
    150.00, 
    TRUE, 
    '{"theme": "dark", "notifications": "email"}'
),
(
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 
    'Jane', 
    'Elizabeth', 
    'Smith', 
    'jane.smith@corporate-net.invalid', 
    '+1-555-0144', 
    0.00, 
    TRUE, 
    '{"theme": "light", "notifications": "sms"}'
);

INSERT INTO orders (order_id, customer_id, order_date, order_status, total_amount, tax_amount, discount_amount, shipping_street, shipping_city, shipping_state, shipping_postal_code, shipping_country, promo_code, estimated_shipping_weight)
VALUES 
(
    'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 
    CURRENT_TIMESTAMP - INTERVAL '2 days', 
    'Shipped', 
    1989.98, 
    149.25, 
    50.00, 
    '100 Technology Drive Suite 400', 
    'Pittsburgh', 
    'PA', 
    '15219', 
    'USA', 
    'WELCOME50', 
    2.45
);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_applied, item_total)
VALUES 
(
    'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a51', 
    'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 
    1, 
    1899.99, 
    50.00, 
    1849.99
),
(
    'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a52', 
    'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 
    1, 
    89.99, 
    0.00, 
    89.99
);

INSERT INTO inventory (inventory_id, product_id, warehouse_code, bin_location, quantity_on_hand, quantity_reserved, last_audit_date)
VALUES 
(
    'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 
    'WH-EAST', 
    'A-12-04', 
    45, 
    3, 
    CURRENT_TIMESTAMP - INTERVAL '5 days'
),
(
    'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 
    'WH-EAST', 
    'B-03-11', 
    120, 
    12, 
    CURRENT_TIMESTAMP - INTERVAL '5 days'
);

INSERT INTO shipping_details (shipping_id, order_id, carrier_name, tracking_number, shipping_method, estimated_delivery, actual_delivery, shipping_cost)
VALUES 
(
    '10eebc99-9c0b-4ef8-bb6d-6bb9bd380a71', 
    'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 
    'GlobalExpress', 
    'GE-99882211-US', 
    'Two-Day Air', 
    CURRENT_TIMESTAMP + INTERVAL '1 day', 
    NULL, 
    18.50
);

INSERT INTO audit_logs (log_id, table_name, operation_type, record_id, old_data, new_data)
VALUES 
(
    '20eebc99-9c0b-4ef8-bb6d-6bb9bd380a81', 
    'customers', 
    'INSERT', 
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 
    NULL, 
    '{"first_name": "John", "last_name": "Doe", "email": "john.doe@enterprise-domain.invalid", "balance": 150.00}'
);