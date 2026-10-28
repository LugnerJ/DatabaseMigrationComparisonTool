DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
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
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    CONSTRAINT price_must_be_positive CHECK (unit_price >= 0.00)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) GENERATED ALWAYS AS ((quantity * unit_price) * (1.00 - discount)) STORED
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150) UNIQUE,
    dispatched_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_shipments_tracking ON shipments(tracking_number);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, account_balance, metadata) 
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 150.50, '{"tier": "gold", "preferences": {"newsletter": true}}'::json),
('Bob', 'Jones', 'bob.jones@example.com', '555-0202', 45.00, '{"tier": "silver", "preferences": {"newsletter": false}}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 200.00, '{"tier": "platinum", "preferences": {"newsletter": true}}'::json);

INSERT INTO categories (category_name, description) 
VALUES 
('Electronics', 'Devices, gadgets and electronic components'),
('Books', 'Physical and electronic books'),
('Home & Kitchen', 'Household appliances and kitchenware');

INSERT INTO products (sku, product_name, category_id, unit_price, units_in_stock, weight_kg, attributes) 
VALUES 
('ELEC-001', 'Wireless Mouse', 1, 29.99, 150, 0.150, '{"color": "black", "wireless": true, "battery": "AA"}'::json),
('ELEC-002', 'Mechanical Keyboard', 1, 89.99, 75, 0.950, '{"color": "rgb", "switches": "blue", "wired": true}'::json),
('BOOK-001', 'SQL Database Design Guide', 2, 45.50, 200, 0.800, '{"pages": 420, "publisher": "TechPress", "edition": "2nd"}'::json),
('HOME-001', 'Stainless Steel Kettle', 3, 34.99, 60, 1.200, '{"capacity_liters": 1.7, "auto_shutoff": true}'::json);

INSERT INTO orders (customer_id, order_date, required_date, status, shipping_address, billing_address, total_amount, tax_amount, discount_amount) 
VALUES 
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'Shipped', '123 Elm St, Cityville', '123 Elm St, Cityville', 119.98, 9.60, 0.00),
(2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', 'Processing', '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 45.50, 3.64, 5.00),
(3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '7 days', 'Pending', '789 Pine Ave, Villageburg', '789 Pine Ave, Villageburg', 34.99, 2.80, 0.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) 
VALUES 
(1, 1, 2, 29.99, 0.00),
(1, 1, 1, 59.99, 0.10),
(2, 3, 1, 45.50, 0.00),
(3, 4, 1, 34.99, 0.00);

INSERT INTO shipments (order_id, carrier_name, tracking_number, dispatched_at, estimated_delivery, shipping_cost) 
VALUES 
(1, 'FastEx', 'TRK9876543210', CURRENT_TIMESTAMP - INTERVAL '4 days', CURRENT_TIMESTAMP + INTERVAL '1 day', 7.50);

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values) 
VALUES 
('customers', 1, 'INSERT', NULL, '{"customer_id": 1, "email": "alice.smith@example.com"}'::json),
('orders', 1, 'INSERT', NULL, '{"order_id": 1, "status": "Pending"}'::json),
('orders', 1, 'UPDATE', '{"status": "Pending"}'::json, '{"status": "Shipped"}'::json);

SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS lifetime_spend
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;