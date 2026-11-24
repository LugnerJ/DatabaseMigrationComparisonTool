-- Drop existing views if they exist to prevent conflicts
DROP VIEW IF EXISTS sales_summary;

-- Drop existing tables in reverse order of foreign keys to avoid dependency issues
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

-- Drop existing users if they exist
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;

-- Create security users with highly secure password
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Create Audit Logs table to track system migrations and errors
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(100) NOT NULL,
    description TEXT,
    performed_by VARCHAR(100) DEFAULT 'system',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Suppliers table for storing product supply sources
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    phone VARCHAR(50),
    email VARCHAR(150),
    address TEXT,
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Products table containing catalog details
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    unit_price NUMERIC(12, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'available',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Inventory table to monitor stock status
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT DEFAULT 0,
    warehouse_location VARCHAR(100),
    last_restocked TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Customers table to track registered users
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE
);

-- Create Orders table to document transaction records
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending'
);

-- Create Order Items table referencing individual order selections
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

-- Create Payment Transactions table
CREATE TABLE payment_transactions (
    transaction_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(50) NOT NULL,
    transaction_status VARCHAR(50) NOT NULL,
    amount_paid NUMERIC(12, 2) NOT NULL,
    processed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Shipping Details table
CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipping_status VARCHAR(50) DEFAULT 'processing',
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE
);

-- Alter Tables to add metadata tracking columns safely
ALTER TABLE products ADD COLUMN tax_rate NUMERIC(4, 2) DEFAULT 0.19;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN country VARCHAR(100) DEFAULT 'Germany';

-- Insert Initial Seed Data for Suppliers
INSERT INTO suppliers (company_name, contact_name, phone, email, address, status, country) VALUES
('Global Logistics Corp', 'John Doe', '+1-555-0199', 'john.doe@globalcorp.com', '123 Industrial Way, New York', 'active', 'USA'),
('EuroTech Parts', 'Marie Schmidt', '+49-89-123456', 'marie.schmidt@eurotech.de', 'Industriestrasse 12, Munich', 'active', 'Germany'),
('AsiaSource Electronics', 'Li Wei', '+86-21-98765432', 'li.wei@asiasource.cn', '456 Pudong Road, Shanghai', 'active', 'China');

-- Insert Initial Seed Data for Products
INSERT INTO products (sku, name, description, supplier_id, unit_price, status) VALUES
('TECH-001', 'High-Performance Router', 'Dual-band gigabit wireless router', 2, 129.99, 'available'),
('TECH-002', 'Mechanical Keyboard', 'RGB Backlit mechanical keyboard with brown switches', 3, 89.95, 'available'),
('TECH-003', 'USB-C Hub 8-in-1', 'Multi-port adapter with HDMI, USB 3.0, and SD reader', 3, 45.00, 'available'),
('OFFICE-101', 'Ergonomic Desk Chair', 'Breathable mesh chair with lumbar support', 1, 249.99, 'available');

-- Insert Initial Seed Data for Inventory
INSERT INTO inventory (product_id, quantity, warehouse_location) VALUES
(1, 150, 'Aisle 3, Shelf B'),
(2, 300, 'Aisle 12, Shelf A'),
(3, 500, 'Aisle 12, Shelf C'),
(4, 45, 'Aisle 1, Shelf D');

-- Insert Initial Seed Data for Customers
INSERT INTO customers (first_name, last_name, email, active) VALUES
('Alice', 'Smith', 'alice.smith@example.com', TRUE),
('Bob', 'Johnson', 'bob.johnson@example.com', TRUE),
('Charlie', 'Brown', 'charlie.brown@example.com', FALSE);

-- Insert Initial Seed Data for Orders
INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', 219.98, 'completed'),
(2, CURRENT_TIMESTAMP - INTERVAL '2 days', 89.95, 'shipped'),
(1, CURRENT_TIMESTAMP, 45.00, 'pending');

-- Insert Initial Seed Data for Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 129.99, 0.00),
(1, 2, 1, 89.99, 0.00),
(2, 2, 1, 89.95, 0.00),
(3, 3, 1, 45.00, 0.00);

-- Insert Initial Seed Data for Payment Transactions
INSERT INTO payment_transactions (order_id, payment_method, transaction_status, amount_paid) VALUES
(1, 'credit_card', 'approved', 219.98),
(2, 'paypal', 'approved', 89.95),
(3, 'invoice', 'pending', 45.00);

-- Insert Initial Seed Data for Shipping Details
INSERT INTO shipping_details (order_id, carrier, tracking_number, shipping_status, estimated_delivery) VALUES
(1, 'DHL Express', 'DHL9876543210', 'delivered', CURRENT_TIMESTAMP - INTERVAL '3 days'),
(2, 'FedEx', 'FDX1234567890', 'in_transit', CURRENT_TIMESTAMP + INTERVAL '2 days');

-- Insert logs tracking schema initial execution
INSERT INTO audit_logs (event_type, description, performed_by) VALUES
('MIGRATION_START', 'Starting the complex database schema creation.', 'migration_script'),
('TABLE_CREATION', 'Tables for customers, orders, inventory, products and logs created.', 'migration_script'),
('DATA_SEED', 'Successfully seeded suppliers, products, and order data.', 'migration_script'),
('SECURITY_UPDATE', 'Users migration_admin and migration_readonly roles provisioned.', 'migration_script');

-- Create sales summary View aggregating multi-table sales and shipping metrics
CREATE VIEW sales_summary AS
SELECT 
    o.order_id,
    o.order_date,
    c.first_name || ' ' || c.last_name AS customer_name,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) - oi.discount AS final_item_price,
    o.status AS order_status,
    pt.payment_method,
    pt.transaction_status,
    sd.carrier,
    sd.shipping_status,
    s.company_name AS supplier_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
LEFT JOIN payment_transactions pt ON o.order_id = pt.order_id
LEFT JOIN shipping_details sd ON o.order_id = sd.order_id;

-- Revoke default public schema access to prevent unauthenticated access
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

-- Assign administrative permissions to migration_admin
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

-- Assign read-only permissions to migration_readonly
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;