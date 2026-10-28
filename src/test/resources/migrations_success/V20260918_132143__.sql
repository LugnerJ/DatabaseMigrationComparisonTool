DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipment_items CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE',
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    metadata JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(255),
    dispatched_at TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'PREPARING'
);

CREATE TABLE shipment_items (
    shipment_item_id SERIAL PRIMARY KEY,
    shipment_id INT REFERENCES shipments(shipment_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    condition_notes TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSON DEFAULT '{}'::json,
    new_data JSON DEFAULT '{}'::json
);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and electronic components for everyday use and professional environments.'),
('Apparel', 'Clothing, footwear, and fashion accessories spanning multiple seasons and demographics.'),
('Home & Kitchen', 'Furniture, cookware, appliances, and decorative items to improve living spaces.');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, credit_limit) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 'GOLD', 5000.00),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 'SILVER', 2500.00),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 'PLATINUM', 10000.00);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, metadata) VALUES
(1, 'ELEC-LAP-001', 'High Performance Laptop 15-inch', 1299.99, 45, '{"brand": "TechCorp", "warranty_years": 2}'::json),
(1, 'ELEC-MOU-002', 'Wireless Ergonomic Mouse', 49.99, 150, '{"brand": "ErgoGear", "warranty_years": 1}'::json),
(2, 'APPA-JAC-001', 'All-Weather Winter Jacket', 199.99, 80, '{"size": "L", "color": "Navy Blue"}'::json),
(3, 'HOME-BLN-001', 'High-Speed Countertop Blender', 89.99, 60, '{"power_watts": 1200, "capacity_liters": 1.5}'::json);

INSERT INTO orders (customer_id, order_date, required_date, status, shipping_address, billing_address, total_amount, tax_amount, freight_charge) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'PROCESSING', '123 Maple Street, Springfield', '123 Maple Street, Springfield', 1349.98, 108.00, 25.00),
(2, CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP + INTERVAL '4 days', 'PENDING', '456 Oak Avenue, Shelbyville', '456 Oak Avenue, Shelbyville', 289.98, 23.20, 15.00),
(3, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '6 days', 'SHIPPED', '789 Pine Road, Capital City', '789 Pine Road, Capital City', 1299.99, 104.00, 30.00);

INSERT INTO shipments (order_id, carrier_name, tracking_number, dispatched_at, estimated_delivery, status) VALUES
(3, 'FastParcel Logistics', 'TRK9876543210', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '3 days', 'IN_TRANSIT');

INSERT INTO shipment_items (shipment_id, product_id, quantity, condition_notes) VALUES
(1, 1, 1, 'Package securely sealed with heavy-duty tape');

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data) VALUES
('products', 1, 'UPDATE', '{"units_in_stock": 50}'::json, '{"units_in_stock": 45}'::json);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_shipments_order ON shipments(order_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);
CREATE INDEX idx_customers_email ON customers(email)