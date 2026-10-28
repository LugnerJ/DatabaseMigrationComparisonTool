-- Migration Script: E-Commerce Schema & Access Control Setup
-- Targets: PostgreSQL 16
-- Clean up existing entities if they exist to support idempotency

DROP VIEW IF EXISTS customer_spending_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_analyst;

-- Create application users with mandatory migration password
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Create core tables
CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    age INTEGER,
    country VARCHAR(100) DEFAULT 'Unknown',
    postal_code VARCHAR(20),
    signup_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_metadata JSONB,
    loyalty_points INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000,
    category VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_restocked_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    shipping_address TEXT,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0500,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    discount_at_purchase NUMERIC(5, 4) DEFAULT 0.0000
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSONB,
    new_values JSONB
);

-- Schema Evolution / Alter Table Examples (Strictly following constraint limitations)
ALTER TABLE customers ADD COLUMN risk_score NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;

-- Insert Seed Data with Complex Literal and JSON Casts
INSERT INTO customers (customer_id, first_name, last_name, email, age, country, postal_code, is_active, profile_metadata, loyalty_points, risk_score)
VALUES
('a1111111-1111-1111-1111-111111111111', 'John', 'Doe', 'john.doe@example.com', 28, 'USA', '90210', TRUE, '{"preferred_genre": "Sci-Fi", "newsletter": true}'::jsonb, 150, 1.25),
('b2222222-2222-2222-2222-222222222222', 'Jane', 'Smith', 'jane.smith@example.com', 34, 'Canada', 'K1A0B1', TRUE, '{"preferred_genre": "Drama", "newsletter": false}'::jsonb, 620, 0.50),
('c3333333-3333-3333-3333-333333333333', 'Alice', 'Johnson', 'alice.johnson@example.com', 17, 'UK', 'SW1A1AA', TRUE, '{"preferred_genre": "Comedy", "newsletter": true}'::jsonb, 50, 0.10),
('d4444444-4444-4444-4444-444444444444', 'Bob', 'Brown', 'bob.brown@example.com', 56, 'Germany', '10115', FALSE, '{"preferred_genre": "Action", "newsletter": false}'::jsonb, 1200, 4.80);

INSERT INTO products (product_id, sku, product_name, description, unit_price, stock_quantity, discount_rate, category)
VALUES
('11111111-1111-1111-1111-111111111111', 'PROD-BOOK-001', 'The Great Galactic Empire', 'An epic sci-fi novel about space conquest.', 19.99, 150, 0.0500, 'Books'),
('22222222-2222-2222-2222-222222222222', 'PROD-ELEC-002', 'Wireless Earbuds X10', 'High-quality wireless earbuds with noise cancellation.', 89.99, 45, 0.1000, 'Electronics'),
('33333333-3333-3333-3333-333333333333', 'PROD-CLOT-003', 'Organic Cotton T-Shirt', 'Eco-friendly and comfortable everyday wear.', 24.99, 200, 0.0000, 'Clothing'),
('44444444-4444-4444-4444-444444444444', 'PROD-HOME-004', 'Stainless Steel Water Bottle', 'Insulated water bottle keeping drinks cold for 24h.', 15.49, 120, 0.1500, 'Home & Kitchen');

INSERT INTO orders (order_id, customer_id, order_date, status, shipping_address, tax_rate, shipping_cost)
VALUES
('91111111-1111-1111-1111-111111111111', 'a1111111-1111-1111-1111-111111111111', CURRENT_TIMESTAMP - INTERVAL '10 days', 'Completed', '123 SciFi Lane, Los Angeles, CA 90210', 0.0825, 5.99),
('92222222-2222-2222-2222-222222222222', 'b2222222-2222-2222-2222-222222222222', CURRENT_TIMESTAMP - INTERVAL '5 days', 'Completed', '456 Maple Blvd, Ottawa, ON K1A0B1', 0.1300, 12.50),
('93333333-3333-3333-3333-333333333333', 'd4444444-4444-4444-4444-444444444444', CURRENT_TIMESTAMP - INTERVAL '2 days', 'Shipped', '789 Berlin Way, Berlin 10115', 0.1900, 15.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price_at_purchase, discount_at_purchase)
VALUES
('e1111111-1111-1111-1111-111111111111', '91111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111111', 2, 19.99, 0.0500),
('e2222222-2222-2222-2222-222222222222', '91111111-1111-1111-1111-111111111111', '44444444-4444-4444-4444-444444444444', 1, 15.49, 0.0000),
('e3333333-3333-3333-3333-333333333333', '92222222-2222-2222-2222-222222222222', '22222222-2222-2222-2222-222222222222', 1, 89.99, 0.1000),
('e4444444-4444-4444-4444-444444444444', '93333333-3333-3333-3333-333333333333', '33333333-3333-3333-3333-333333333333', 4, 24.99, 0.0000),
('e5555555-5555-5555-5555-555555555555', '93333333-3333-3333-3333-333333333333', '11111111-1111-1111-1111-111111111111', 1, 19.99, 0.0500);

INSERT INTO audit_logs (log_id, action_type, target_table, performed_by, performed_at, old_values, new_values)
VALUES
('f1111111-1111-1111-1111-111111111111', 'INSERT', 'customers', 'migration_admin', CURRENT_TIMESTAMP, NULL, '{"customer_id": "a1111111-1111-1111-1111-111111111111", "email": "john.doe@example.com"}'::jsonb),
('f2222222-2222-2222-2222-222222222222', 'INSERT', 'customers', 'migration_admin', CURRENT_TIMESTAMP, NULL, '{"customer_id": "b2222222-2222-2222-2222-222222222222", "email": "jane.smith@example.com"}'::jsonb);

-- Run analytical updates (Complex Expressions)
UPDATE products
SET stock_quantity = stock_quantity - 10,
    last_restocked_at = CURRENT_TIMESTAMP
WHERE category IN ('Books', 'Electronics') AND stock_quantity >= 10;

UPDATE customers
SET loyalty_points = loyalty_points + FLOOR(100 * (1.0 / (risk_score + 0.1)))
WHERE is_active = TRUE;

-- Create Complex Analytical View
CREATE VIEW customer_spending_summary AS
WITH order_totals AS (
    SELECT
        o.customer_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.quantity * oi.unit_price_at_purchase * (1.0 - oi.discount_at_purchase)) AS net_spent,
        SUM(oi.quantity * oi.unit_price_at_purchase * (1.0 - oi.discount_at_purchase) * o.tax_rate) AS total_tax,
        SUM(o.shipping_cost) AS total_shipping,
        MIN(o.order_date) AS first_order_date,
        MAX(o.order_date) AS last_order_date
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
),
customer_demographics AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        c.email,
        c.country,
        c.age,
        CASE
            WHEN c.age IS NULL THEN 'Unknown'
            WHEN c.age < 18 THEN 'Underage'
            WHEN c.age >= 18 AND c.age < 30 THEN 'Young Adult'
            WHEN c.age >= 30 AND c.age < 50 THEN 'Adult'
            ELSE 'Senior'
        END AS age_demographic,
        c.loyalty_points
    FROM customers c
)
SELECT
    cd.customer_id,
    (cd.first_name || ' ' || cd.last_name) AS full_name,
    cd.email,
    cd.country,
    cd.age,
    cd.age_demographic,
    COALESCE(ot.total_orders, 0) AS total_orders_placed,
    COALESCE(ot.net_spent, 0.00) AS total_net_spent,
    COALESCE(ot.total_tax, 0.00) AS total_tax_paid,
    COALESCE(ot.total_shipping, 0.00) AS total_shipping_paid,
    (COALESCE(ot.net_spent, 0.00) + COALESCE(ot.total_tax, 0.00) + COALESCE(ot.total_shipping, 0.00)) AS total_gross_spent,
    CASE
        WHEN COALESCE(ot.total_orders, 0) = 0 THEN 0.00
        ELSE (COALESCE(ot.net_spent, 0.00) / ot.total_orders)
    END AS average_order_value,
    ot.first_order_date,
    ot.last_order_date,
    cd.loyalty_points,
    CASE
        WHEN cd.loyalty_points > 1000 THEN 'Platinum'
        WHEN cd.loyalty_points > 500 THEN 'Gold'
        WHEN cd.loyalty_points > 100 THEN 'Silver'
        ELSE 'Bronze'
    END AS loyalty_tier
FROM customer_demographics cd
LEFT JOIN order_totals ot ON cd.customer_id = ot.customer_id;

-- Security Settings and System Permissions Configuration
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM public;

-- Config for migration_admin (Full schema control)
GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE customer_spending_summary TO migration_admin;

-- Config for migration_readonly (Read-only access)
GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE customer_spending_summary TO migration_readonly;

-- Config for migration_analyst (Restricted access plus auditing rights)
GRANT SELECT ON TABLE customers TO migration_analyst;
GRANT SELECT ON TABLE products TO migration_analyst;
GRANT SELECT ON TABLE customer_spending_summary TO migration_analyst;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_analyst;