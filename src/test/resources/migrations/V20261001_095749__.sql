DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    signup_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    account_balance NUMERIC(15, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE,
    risk_score NUMERIC(5, 2) DEFAULT 50.00
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    base_price NUMERIC(15, 4) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0500,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(15, 4) DEFAULT 0.0000,
    discount_applied NUMERIC(15, 4) DEFAULT 0.0000,
    net_amount NUMERIC(15, 4) DEFAULT 0.0000
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 4) NOT NULL,
    subtotal NUMERIC(15, 4) NOT NULL
);

CREATE TABLE inventory (
    inventory_id UUID PRIMARY KEY,
    product_id UUID REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0,
    quantity_reserved INTEGER DEFAULT 0,
    reorder_threshold INTEGER DEFAULT 10
);

CREATE TABLE shipping_details (
    shipping_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    recipient_name VARCHAR(200) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    estimated_delivery TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id UUID NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100)
);

ALTER TABLE customers ADD COLUMN calculated_rating NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN margin_percentage NUMERIC(5, 2) DEFAULT 25.00;
ALTER TABLE orders ADD COLUMN billing_address TEXT;

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, signup_date, account_balance, is_active, risk_score)
VALUES 
('d1b11b11-1111-1111-1111-111111111111', 'John', 'Doe', 'john.doe@example.com', '123-456-7890', CURRENT_TIMESTAMP - INTERVAL '10 days', 1500.25, TRUE, (SELECT COALESCE(AVG(g), 45.50) FROM generate_series(1, 100) g) * 0.85),
('d2b22b22-2222-2222-2222-222222222222', 'Jane', 'Smith', 'jane.smith@example.com', '098-765-4321', CURRENT_TIMESTAMP - INTERVAL '25 days', 350.50, TRUE, (SELECT SQRT(SUM(val)) FROM (VALUES (1000), (2000), (3000)) AS t(val)) * 0.5),
('d3b33b33-3333-3333-3333-333333333333', 'Alice', 'Johnson', 'alice.j@example.com', NULL, CURRENT_TIMESTAMP - INTERVAL '5 days', 0.00, FALSE, 72.15),
('d4b44b44-4444-4444-4444-444444444444', 'Bob', 'Brown', 'bob.brown@example.com', '555-666-7777', CURRENT_TIMESTAMP - INTERVAL '60 days', 12000.99, TRUE, 55.40);

UPDATE customers SET calculated_rating = (risk_score * 0.8) + 10.0;

INSERT INTO products (product_id, sku, product_name, description, base_price, tax_rate)
VALUES 
('f1111111-1111-1111-1111-111111111111', 'SKU-LAPTOP-01', 'High-End Developer Laptop', 'A laptop capable of running complex multi-threaded database queries and virtual environments.', 1899.99, 0.0825),
('f2222222-2222-2222-2222-222222222222', 'SKU-MONITOR-02', 'Ultra-wide 4K Monitor', '34 inch curved monitor with high dynamic range and superb color accuracy.', 450.00, 0.0825),
('f3333333-3333-3333-3333-333333333333', 'SKU-KEYBOARD-03', 'Mechanical Keyboard', 'Tactile switch mechanical keyboard with custom programmable keys.', 129.99, 0.0500),
('f4444444-4444-4444-4444-444444444444', 'SKU-MOUSE-04', 'Ergonomic Wireless Mouse', 'Rechargeable wireless ergonomic mouse with precision laser tracking.', 89.99, 0.0500);

INSERT INTO inventory (inventory_id, product_id, warehouse_code, quantity_on_hand, quantity_reserved, reorder_threshold)
VALUES 
('a1111111-1111-1111-1111-111111111111', 'f1111111-1111-1111-1111-111111111111', 'WH-EAST-01', 150, 12, 15),
('a2222222-2222-2222-2222-222222222222', 'f2222222-2222-2222-2222-222222222222', 'WH-EAST-01', 80, 5, 10),
('a3333333-3333-3333-3333-333333333333', 'f3333333-3333-3333-3333-333333333333', 'WH-WEST-02', 300, 45, 50),
('a4444444-4444-4444-4444-444444444444', 'f4444444-4444-4444-4444-444444444444', 'WH-WEST-02', 250, 20, 40);

INSERT INTO orders (order_id, customer_id, order_date, order_status, total_amount, discount_applied, net_amount)
VALUES 
('b1111111-1111-1111-1111-111111111111', 'd1b11b11-1111-1111-1111-111111111111', CURRENT_TIMESTAMP - INTERVAL '2 days', 'Shipped', 
  (2 * 1899.99) + 450.00, 
  100.00, 
  ((2 * 1899.99) + 450.00) - 100.00),
('b2222222-2222-2222-2222-222222222222', 'd2b22b22-2222-2222-2222-222222222222', CURRENT_TIMESTAMP - INTERVAL '1 days', 'Processing', 
  129.99 + (2 * 89.99), 
  0.00, 
  129.99 + (2 * 89.99)),
('b3333333-3333-3333-3333-333333333333', 'd4b44b44-4444-4444-4444-444444444444', CURRENT_TIMESTAMP, 'Pending', 
  (5 * 129.99), 
  50.00, 
  (5 * 129.99) - 50.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, subtotal)
VALUES 
('11111111-aaaa-bbbb-cccc-dddddddddddd', 'b1111111-1111-1111-1111-111111111111', 'f1111111-1111-1111-1111-111111111111', 2, 1899.99, 2 * 1899.99),
('22222222-aaaa-bbbb-cccc-dddddddddddd', 'b1111111-1111-1111-1111-111111111111', 'f2222222-2222-2222-2222-222222222222', 1, 450.00, 450.00),
('33333333-aaaa-bbbb-cccc-dddddddddddd', 'b2222222-2222-2222-2222-222222222222', 'f3333333-3333-3333-3333-333333333333', 1, 129.99, 129.99),
('44444444-aaaa-bbbb-cccc-dddddddddddd', 'b2222222-2222-2222-2222-222222222222', 'f4444444-4444-4444-4444-444444444444', 2, 89.99, 2 * 89.99),
('55555555-aaaa-bbbb-cccc-dddddddddddd', 'b3333333-3333-3333-3333-333333333333', 'f3333333-3333-3333-3333-333333333333', 5, 129.99, 5 * 129.99);

INSERT INTO shipping_details (shipping_id, order_id, recipient_name, address_line1, address_line2, city, state, postal_code, country, carrier, tracking_number, estimated_delivery)
VALUES 
('c1111111-1111-1111-1111-111111111111', 'b1111111-1111-1111-1111-111111111111', 'John Doe', '123 Main St', 'Suite 400', 'New York', 'NY', '10001', 'USA', 'FedEx', 'TRK-EAST-882194', CURRENT_TIMESTAMP + INTERVAL '3 days'),
('c2222222-2222-2222-2222-222222222222', 'b2222222-2222-2222-2222-222222222222', 'Jane Smith', '456 Oak Rd', NULL, 'Austin', 'TX', '78701', 'USA', 'UPS', 'TRK-SOUTH-998822', CURRENT_TIMESTAMP + INTERVAL '5 days');

INSERT INTO audit_logs (log_id, event_timestamp, table_name, action_type, record_id, old_data, new_data, performed_by)
SELECT 
    gen_random_uuid(),
    CURRENT_TIMESTAMP - INTERVAL '1 hour',
    'customers',
    'INSERT',
    c.customer_id,
    NULL,
    'Customer record inserted: Name: ' || c.first_name || ' ' || c.last_name || ' | Email: ' || c.email || ' | Initial Rating: ' || ((c.account_balance / CASE WHEN c.risk_score = 0 THEN 1.0 ELSE c.risk_score END) * 100.0)::text,
    'SYSTEM_MIGRATION'
FROM customers c;

UPDATE products p
SET description = description || ' | Stock Evaluation: ' || 
    COALESCE(
        (SELECT CASE 
            WHEN i.quantity_on_hand > i.reorder_threshold * 5 THEN 'HIGH STOCK'
            WHEN i.quantity_on_hand > i.reorder_threshold THEN 'NORMAL STOCK'
            ELSE 'CRITICAL STOCK LEVEL'
         END 
         FROM inventory i 
         WHERE i.product_id = p.product_id), 
        'UNKNOWN'
    ) || ' | Base cost multiplier: ' || (p.base_price * 1.15)::text;

UPDATE orders o
SET billing_address = (
    SELECT s.address_line1 || ', ' || COALESCE(s.address_line2 || ', ', '') || s.city || ', ' || COALESCE(s.state, '') || ' ' || s.postal_code || ', ' || s.country
    FROM shipping_details s
    WHERE s.order_id = o.order_id
)
WHERE EXISTS (
    SELECT 1 
    FROM shipping_details s 
    WHERE s.order_id = o.order_id
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE shipping_details TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO migration_app;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app;

GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE inventory TO migration_readonly;
GRANT SELECT ON TABLE shipping_details TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;

SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    COALESCE(SUM(o.net_amount), 0) AS total_spent,
    CASE 
        WHEN COALESCE(SUM(o.net_amount), 0) > 1000 THEN 'Platinum Tier'
        WHEN COALESCE(SUM(o.net_amount), 0) > 500 THEN 'Gold Tier'
        ELSE 'Silver Tier'
    END AS customer_tier,
    COUNT(o.order_id) AS total_orders_placed,
    AVG(o.net_amount) AS average_order_value,
    (c.risk_score * (SELECT COUNT(*) FROM order_items WHERE product_id IN (SELECT product_id FROM products WHERE base_price > 100))) / (1 + COUNT(o.order_id)) AS raw_analytics_score
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.risk_score;