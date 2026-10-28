DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    country_name VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    uuid UUID NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    region_id INTEGER REFERENCES regions(region_id),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    metadata BYTEA,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    stock_quantity INTEGER DEFAULT 0,
    reorder_threshold INTEGER DEFAULT 10,
    attributes JSON,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL UNIQUE,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) DEFAULT 'PENDING',
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    internal_notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE regions ADD COLUMN notes TEXT;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN promo_tag VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON customers, orders, order_items TO app_user;
GRANT SELECT ON products, categories, regions TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

REVOKE INSERT ON customers FROM data_analyst;
REVOKE UPDATE ON customers FROM data_analyst;
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM data_analyst;
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM app_user;

INSERT INTO regions (region_code, region_name, country_name, tax_rate) VALUES 
('NA-US', 'North America East', 'United States', 0.0825),
('EU-DE', 'Central Europe', 'Germany', 0.1900),
('AP-JP', 'East Asia', 'Japan', 0.1000);

INSERT INTO customers (uuid, first_name, last_name, email, phone_number, date_of_birth, credit_limit, region_id, status) VALUES 
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'John', 'Doe', 'john.doe@example.com', '+1-555-0199', '1985-06-15', 5000.00, 1, 'ACTIVE'),
('b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Jane', 'Smith', 'jane.smith@example.com', '+49-30-123456', '1990-11-22', 3500.00, 2, 'ACTIVE'),
('c2eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'Kenji', 'Sato', 'kenji.sato@example.com', '+81-3-5555-0143', '1978-03-04', 7500.00, 3, 'ACTIVE');

INSERT INTO categories (parent_category_id, category_name, description, display_order, is_featured) VALUES 
(NULL, 'Electronics', 'Electronic devices and accessories', 1, TRUE),
(NULL, 'Apparel', 'Clothing and garments', 2, FALSE),
(1, 'Computers', 'Laptops, desktops, and components', 1, TRUE),
(2, 'Footwear', 'Shoes and boots', 1, FALSE);

INSERT INTO products (sku, product_name, category_id, unit_price, cost_price, weight_kg, stock_quantity, reorder_threshold, attributes) VALUES 
('ELEC-LAP-001', 'Pro Enterprise Laptop 15', 3, 1299.99, 850.00, 1.850, 45, 5, '{"processor": "i7", "ram": "16GB", "ssd": "512GB"}'),
('ELEC-MOU-002', 'Wireless Ergonomic Mouse', 1, 49.99, 18.50, 0.120, 150, 20, '{"dpi": "4000", "battery": "AA"}'),
('APP-SHO-001', 'Running Sneakers Air', 4, 89.99, 35.00, 0.650, 80, 15, '{"size": "10", "color": "Blue"}');

INSERT INTO orders (order_reference, customer_id, order_date, required_date, status, subtotal_amount, discount_amount, tax_amount, shipping_cost, total_amount, shipping_address, billing_address, internal_notes) VALUES 
('ORD-2023-0001', 1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'PROCESSING', 1349.98, 50.00, 111.37, 15.00, 1426.35, '123 Main St, New York, NY', '123 Main St, New York, NY', 'Priority handling requested'),
('ORD-2023-0002', 2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', 'PENDING', 89.99, 0.00, 17.10, 10.00, 117.09, 'Hauptstrasse 45, Berlin', 'Hauptstrasse 45, Berlin', 'Standard shipping');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage, line_total, fulfillment_status) VALUES 
(1, 1, 1, 1299.99, 0.00, 1299.99, 'PROCESSING'),
(1, 2, 1, 49.99, 100.00, 0.00, 'PROCESSING'),
(2, 3, 1, 89.99, 0.00, 89.99, 'UNFULFILLED');

INSERT INTO audit_log (table_name, record_id, action_type, old_values, new_values) VALUES 
('products', 1, 'INSERT', NULL, '{"sku": "ELEC-LAP-001", "unit_price": 1299.99}'),
('orders', 1, 'INSERT', NULL, '{"order_reference": "ORD-2023-0001", "total_amount": 1426.35}');

UPDATE products SET stock_quantity = stock_quantity - 1, updated_at = CURRENT_TIMESTAMP WHERE product_id = 1;
UPDATE customers SET loyalty_points = loyalty_points + 125, updated_at = CURRENT_TIMESTAMP WHERE customer_id = 1;

SELECT c.first_name, c.last_name, o.order_reference, o.total_amount, r.region_name 
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id 
JOIN regions r ON c.region_id = r.region_id