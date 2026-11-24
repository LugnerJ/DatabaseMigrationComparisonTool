DROP TABLE IF EXISTS application_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_app;
DROP USER IF EXISTS erp_reporting;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_reporting WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    company_name VARCHAR(200),
    billing_address TEXT,
    shipping_address TEXT,
    credit_limit NUMERIC(15, 2) DEFAULT 5000.00,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    is_tax_exempt BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(15, 2) NOT NULL,
    cost_price NUMERIC(15, 2) NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    subtotal_amount NUMERIC(15, 2) DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    discount_amount NUMERIC(15, 2) DEFAULT 0.00,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_method VARCHAR(100) DEFAULT 'Standard',
    tracking_number VARCHAR(150),
    payment_status VARCHAR(50) DEFAULT 'Unpaid'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount_amount NUMERIC(15, 2) DEFAULT 0.00,
    total_price NUMERIC(15, 2) NOT NULL
);

CREATE TABLE inventory_transactions (
    transaction_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity INTEGER NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reference_order_id INTEGER REFERENCES orders(order_id),
    notes TEXT
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    shipping_status VARCHAR(50) NOT NULL,
    estimated_delivery DATE,
    actual_delivery DATE,
    shipping_cost NUMERIC(15, 2) DEFAULT 0.00,
    dimension_width NUMERIC(8, 2),
    dimension_height NUMERIC(8, 2),
    dimension_length NUMERIC(8, 2)
);

CREATE TABLE application_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20) NOT NULL,
    message TEXT NOT NULL,
    logged_by VARCHAR(150) NOT NULL,
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO erp_admin, erp_app, erp_reporting;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_transactions TO erp_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO erp_app;
GRANT SELECT, INSERT, UPDATE ON TABLE application_logs TO erp_app;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_app;

GRANT SELECT ON TABLE customers TO erp_reporting;
GRANT SELECT ON TABLE products TO erp_reporting;
GRANT SELECT ON TABLE orders TO erp_reporting;
GRANT SELECT ON TABLE order_items TO erp_reporting;
GRANT SELECT ON TABLE inventory_transactions TO erp_reporting;
GRANT SELECT ON TABLE shipping_details TO erp_reporting;

INSERT INTO app_users (username, email, password_hash, is_active)
VALUES 
('admin_user', 'admin@enterprise-erp.com', MD5('iAmAHighlySecure!Password!1' || 'admin_user'), TRUE),
('sales_manager', 'sales@enterprise-erp.com', MD5('iAmAHighlySecure!Password!1' || 'sales_manager'), TRUE),
('inventory_clerk', 'inventory@enterprise-erp.com', MD5('iAmAHighlySecure!Password!1' || 'inventory_clerk'), TRUE),
('support_agent', 'support@enterprise-erp.com', MD5('iAmAHighlySecure!Password!1' || 'support_agent'), FALSE);

INSERT INTO customers (first_name, last_name, email, phone, company_name, billing_address, shipping_address, credit_limit, account_balance, is_tax_exempt)
VALUES
('John', 'Doe', 'john.doe@gmail.com', '1-555-0199', 'Acme Corp', '123 Industrial Parkway, Sector 4, Metropolis', '123 Industrial Parkway, Sector 4, Metropolis', 10000.00, 1500.50, FALSE),
('Jane', 'Smith', 'jane.smith@yahoo.com', '1-555-0120', 'Global Industries', '456 Business Blvd, Suite 100, Capital City', '456 Business Blvd, Suite 100, Capital City', 25000.00, 0.00, TRUE),
('Robert', 'Johnson', 'rjohnson@outlook.com', '1-555-0143', NULL, '789 Residential Way, Suburbia', '789 Residential Way, Suburbia', 1500.00, 240.00, FALSE),
('Alice', 'Williams', 'alice.w@techstartup.io', '1-555-0188', 'TechStartup Inc', '101 Innovation Hub, Silicon Valley', '101 Innovation Hub, Silicon Valley', 50000.00, 12500.00, FALSE);

INSERT INTO products (sku, product_name, description, unit_price, cost_price, quantity_on_hand, reorder_level, is_discontinued, weight_kg)
VALUES
('PRD-COMP-001', 'High-End Workstation Laptop', 'Developer edition laptop with 64GB RAM, 2TB NVMe SSD', ROUND(1500.00 * 1.25, 2), 1500.00, 45, 5, FALSE, 2.450),
('PRD-MONI-002', 'UltraWide 34-Inch Monitor', 'IPS curved monitor with 144Hz refresh rate and HDR', ROUND(450.00 * 1.30, 2), 450.00, 120, 15, FALSE, 8.100),
('PRD-KEYB-003', 'Mechanical Keyboard Pro', 'Tactile switches with customizable RGB backlighting', ROUND(80.00 * 1.50, 2), 80.00, 300, 50, FALSE, 1.150),
('PRD-MOUS-004', 'Ergonomic Wireless Mouse', 'High precision wireless mouse with fast charging', ROUND(45.00 * 1.60, 2), 45.00, 500, 75, FALSE, 0.150),
('PRD-CABL-005', 'Thunderbolt 4 Cable 2m', 'High speed data transfer and charging cable', ROUND(15.00 * 2.00, 2), 15.00, 1500, 200, FALSE, 0.080);

INSERT INTO orders (customer_id, order_date, status, subtotal_amount, tax_amount, discount_amount, total_amount, shipping_method, tracking_number, payment_status)
VALUES
(
    (SELECT customer_id FROM customers WHERE email = 'john.doe@gmail.com'),
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    'Shipped',
    ROUND((1875.00 * 1) + (585.00 * 2), 2),
    ROUND(((1875.00 * 1) + (585.00 * 2)) * 0.08, 2),
    ROUND(((1875.00 * 1) + (585.00 * 2)) * 0.05, 2),
    ROUND(((1875.00 * 1) + (585.00 * 2)) * 1.03, 2),
    'Expedited Shipping',
    'TRK-METRO-998877',
    'Paid'
),
(
    (SELECT customer_id FROM customers WHERE email = 'jane.smith@yahoo.com'),
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    'Processing',
    ROUND((120.00 * 5) + (72.00 * 10), 2),
    0.00,
    ROUND(((120.00 * 5) + (72.00 * 10)) * 0.10, 2),
    ROUND(((120.00 * 5) + (72.00 * 10)) * 0.90, 2),
    'Standard Freight',
    NULL,
    'Pending'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
VALUES
(
    1, 
    (SELECT product_id FROM products WHERE sku = 'PRD-COMP-001'), 
    1, 
    (SELECT unit_price FROM products WHERE sku = 'PRD-COMP-001'), 
    0.00, 
    (SELECT unit_price FROM products WHERE sku = 'PRD-COMP-001') * 1
),
(
    1, 
    (SELECT product_id FROM products WHERE sku = 'PRD-MONI-002'), 
    2, 
    (SELECT unit_price FROM products WHERE sku = 'PRD-MONI-002'), 
    0.00, 
    (SELECT unit_price FROM products WHERE sku = 'PRD-MONI-002') * 2
),
(
    2, 
    (SELECT product_id FROM products WHERE sku = 'PRD-KEYB-003'), 
    5, 
    (SELECT unit_price FROM products WHERE sku = 'PRD-KEYB-003'), 
    ROUND((SELECT unit_price FROM products WHERE sku = 'PRD-KEYB-003') * 5 * 0.10, 2), 
    ROUND((SELECT unit_price FROM products WHERE sku = 'PRD-KEYB-003') * 5 * 0.90, 2)
);

UPDATE customers
SET account_balance = COALESCE(
    (
        SELECT SUM(total_amount) 
        FROM orders 
        WHERE orders.customer_id = customers.customer_id 
          AND orders.payment_status = 'Pending'
    ), 0.00
) + ROUND(credit_limit * 0.02, 2)
WHERE email IN ('john.doe@gmail.com', 'jane.smith@yahoo.com', 'alice.w@techstartup.io');

UPDATE products
SET quantity_on_hand = quantity_on_hand - COALESCE(
    (
        SELECT SUM(quantity)
        FROM order_items
        WHERE order_items.product_id = products.product_id
    ), 0
)
WHERE is_discontinued = FALSE;

UPDATE products
SET unit_price = CASE 
    WHEN quantity_on_hand < reorder_level THEN ROUND(unit_price * 1.15, 2)
    WHEN quantity_on_hand > (reorder_level * 10) THEN ROUND(unit_price * 0.90, 2)
    ELSE unit_price
END
WHERE is_discontinued = FALSE;

INSERT INTO application_logs (log_level, message, logged_by, ip_address, created_at)
VALUES
('INFO', 'Database migration executing tables recreation and access permissions resets.', 'migration_agent', '127.0.0.1', CURRENT_TIMESTAMP),
('WARNING', 'Database structural cleanup of pre-existing schemas completed successfully.', 'migration_agent', '127.0.0.1', CURRENT_TIMESTAMP),
('INFO', 'Customer and inventory transaction schemas successfully integrated into active cluster.', 'migration_agent', '127.0.0.1', CURRENT_TIMESTAMP);