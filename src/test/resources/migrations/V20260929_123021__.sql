DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS shipping_carriers;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_read_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id UUID REFERENCES categories(category_id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id UUID NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id UUID PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    location_address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id UUID PRIMARY KEY,
    product_id UUID NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id UUID NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    last_restocked_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT unique_product_warehouse UNIQUE(product_id, warehouse_id)
);

CREATE TABLE shipping_carriers (
    carrier_id UUID PRIMARY KEY,
    carrier_name VARCHAR(100) NOT NULL,
    contact_phone VARCHAR(50),
    api_endpoint VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery DATE,
    carrier_id UUID REFERENCES shipping_carriers(carrier_id)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00,
    CONSTRAINT unique_order_product UNIQUE (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    row_id UUID NOT NULL,
    old_values JSONB,
    new_values JSONB,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN external_reference_id VARCHAR(100);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_carriers TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_admin_user;

GRANT SELECT ON TABLE customers TO migration_read_user;
GRANT SELECT ON TABLE categories TO migration_read_user;
GRANT SELECT ON TABLE products TO migration_read_user;
GRANT SELECT ON TABLE warehouses TO migration_read_user;
GRANT SELECT ON TABLE inventory TO migration_read_user;
GRANT SELECT ON TABLE shipping_carriers TO migration_read_user;
GRANT SELECT ON TABLE orders TO migration_read_user;
GRANT SELECT ON TABLE order_items TO migration_read_user;
GRANT SELECT ON TABLE audit_logs TO migration_read_user;

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, date_of_birth, created_at, updated_at, is_active, metadata, middle_name) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'John', 'Doe', 'john.doe@example.com', '+1555010011', '1985-05-12', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, '{"source": "marketing_campaign", "preferred_language": "en"}'::jsonb, 'Robert'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Jane', 'Smith', 'jane.smith@example.com', '+1555010012', '1990-09-21', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, '{"source": "organic_search", "preferred_language": "en"}'::jsonb, 'Elizabeth'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'Alice', 'Johnson', 'alice.johnson@example.com', '+1555010013', '1978-03-30', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, '{"source": "referral", "preferred_language": "en"}'::jsonb, NULL),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', 'Bob', 'Miller', 'bob.miller@example.com', '+1555010014', '1992-11-05', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE, '{"source": "direct", "preferred_language": "en"}'::jsonb, 'William');

INSERT INTO categories (category_id, category_name, description, parent_category_id, created_at) VALUES
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'Electronics', 'Electronic devices and gadgets', NULL, CURRENT_TIMESTAMP),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Computers & Laptops', 'Desktop computers, laptops, and netbooks', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', CURRENT_TIMESTAMP),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a23', 'Smartphones & Accessories', 'Mobile phones, chargers, and cases', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', CURRENT_TIMESTAMP),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a24', 'Home Appliances', 'Appliances for home comfort and utility', NULL, CURRENT_TIMESTAMP);

INSERT INTO products (product_id, category_id, product_name, sku, description, price, cost, weight_kg, is_discontinued, created_at, updated_at, internal_notes) VALUES
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Titanium Pro Book 15', 'SKU-LAP-TITAN-15', 'High-performance professional laptop with titanium alloy body', 1499.99, 950.00, 1.850, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Ensure packaging meets high fragile standard'),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Pro Docking Station 10-in-1', 'SKU-DOCK-PRO-10', 'Universal docking station with triple display support', 129.99, 60.00, 0.450, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Compatible with all major brands'),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a23', 'Quantum Phone Max', 'SKU-PHN-QUANT-MAX', 'Smartphone with quantum-dot display and advanced camera array', 999.99, 580.00, 0.210, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Include high-quality screen protector in bundle'),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a34', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a24', 'Eco Breeze Smart Air Purifier', 'SKU-APP-ECOBREEZE', 'HEPA filter air purifier with smart home integration', 249.99, 110.00, 4.200, FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Stock heavily before summer season');

INSERT INTO warehouses (warehouse_id, warehouse_name, location_address, city, state, postal_code, country, capacity_cubic_meters, created_at) VALUES
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 'East Coast Logistics Hub', '100 Distribution Way', 'Newark', 'New Jersey', '07101', 'United States', 55000.00, CURRENT_TIMESTAMP),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 'West Coast Fulfillment Center', '500 Pacific Boulevard', 'Oakland', 'California', '94601', 'United States', 72000.00, CURRENT_TIMESTAMP);

INSERT INTO inventory (inventory_id, product_id, warehouse_id, quantity_on_hand, quantity_reserved, reorder_level, last_restocked_at) VALUES
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a51', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 150, 12, 15, CURRENT_TIMESTAMP),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a52', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 80, 5, 10, CURRENT_TIMESTAMP),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a53', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 400, 45, 50, CURRENT_TIMESTAMP),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a54', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 300, 20, 30, CURRENT_TIMESTAMP);

INSERT INTO shipping_carriers (carrier_id, carrier_name, contact_phone, api_endpoint, is_active) VALUES
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'Global Express Parcel', '+1555020091', 'https://api.globalexpress.com/v1', TRUE),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 'Swift Delivery Logistics', '+1555020092', 'https://api.swiftdelivery.net/v2', TRUE);

INSERT INTO orders (order_id, customer_id, order_date, status, shipping_address, shipping_city, shipping_state, shipping_postal_code, shipping_country, total_amount, tax_amount, shipping_cost, tracking_number, estimated_delivery, carrier_id, external_reference_id) VALUES
('10eebc99-9c0b-4ef8-bb6d-6bb9bd380a71', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', CURRENT_TIMESTAMP, 'Shipped', '123 Maple Street', 'Arlington', 'Virginia', '22201', 'United States', 1649.97, 120.00, 29.98, 'TRK-GEX-998877', '2023-11-20', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'REF-ORD-2023-0001'),
('10eebc99-9c0b-4ef8-bb6d-6bb9bd380a72', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', CURRENT_TIMESTAMP, 'Processing', '456 Oak Avenue', 'Seattle', 'Washington', '98101', 'United States', 1144.98, 85.00, 59.99, NULL, '2023-11-25', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 'REF-ORD-2023-0002');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount, tax_rate) VALUES
('20eebc99-9c0b-4ef8-bb6d-6bb9bd380a81', '10eebc99-9c0b-4ef8-bb6d-6bb9bd380a71', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 1, 1499.99, 0.00, 8.00),
('20eebc99-9c0b-4ef8-bb6d-6bb9bd380a82', '10eebc99-9c0b-4ef8-bb6d-6bb9bd380a71', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 1, 129.99, 10.00, 8.00),
('20eebc99-9c0b-4ef8-bb6d-6bb9bd380a83', '10eebc99-9c0b-4ef8-bb6d-6bb9bd380a72', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 1, 999.99, 0.00, 8.50);

INSERT INTO audit_logs (log_id, table_name, action_type, row_id, old_values, new_values, changed_by) VALUES
('30eebc99-9c0b-4ef8-bb6d-6bb9bd380a91', 'customers', 'INSERT', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', NULL, '{"first_name": "John", "last_name": "Doe", "email": "john.doe@example.com"}'::jsonb, 'migration_admin_user'),
('30eebc99-9c0b-4ef8-bb6d-6bb9bd380a92', 'customers', 'INSERT', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', NULL, '{"first_name": "Jane", "last_name": "Smith", "email": "jane.smith@example.com"}'::jsonb, 'migration_admin_user');

WITH price_update AS (
    SELECT product_id, price * 1.05 AS new_price
    FROM products
    WHERE is_discontinued = FALSE
)
UPDATE products
SET price = price_update.new_price,
    updated_at = CURRENT_TIMESTAMP
FROM price_update
WHERE products.product_id = price_update.product_id;

WITH order_summary AS (
    SELECT oi.order_id,
           SUM(oi.quantity * (oi.unit_price - oi.discount)) AS calculated_subtotal
    FROM order_items oi
    GROUP BY oi.order_id
)
UPDATE orders
SET total_amount = order_summary.calculated_subtotal + orders.tax_amount + orders.shipping_cost
FROM order_summary
WHERE orders.order_id = order_summary.order_id;