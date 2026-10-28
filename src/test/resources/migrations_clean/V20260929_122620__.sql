DROP VIEW IF EXISTS financial_reconciliation_report;
DROP VIEW IF EXISTS active_customer_orders_summary;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_app_user;
DROP ROLE IF EXISTS app_read_write;
DROP ROLE IF EXISTS app_read_only;

CREATE ROLE app_read_only;
CREATE ROLE app_read_write;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    street_address VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    price_usd NUMERIC(12, 2) NOT NULL,
    cost_usd NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 2) DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_fee NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    promo_code VARCHAR(50)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    line_total_amount NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory_log (
    id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    reason_code VARCHAR(100),
    performed_by VARCHAR(100),
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    recipient_name VARCHAR(200) NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    shipping_notes TEXT
);

CREATE VIEW active_customer_orders_summary AS
WITH customer_stats AS (
    SELECT
        c.id AS customer_id,
        c.first_name || ' ' || c.last_name AS full_name,
        c.email,
        COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
        COUNT(o.id) AS total_orders_count,
        AVG(o.total_amount) AS average_order_value,
        MAX(o.order_date) AS last_order_date
    FROM customers c
    LEFT JOIN orders o ON c.id = o.customer_id
    WHERE c.is_active = TRUE
    GROUP BY c.id, c.first_name, c.last_name, c.email
),
order_item_summaries AS (
    SELECT
        o.customer_id,
        COUNT(oi.id) AS total_items_ordered,
        SUM(oi.quantity) AS total_quantity_ordered,
        MAX(oi.unit_price) AS most_expensive_item_price,
        SUM(oi.discount_amount) AS total_discounts_received
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    GROUP BY o.customer_id
)
SELECT
    cs.customer_id,
    cs.full_name,
    cs.email,
    cs.total_spent,
    cs.total_orders_count,
    cs.average_order_value,
    cs.last_order_date,
    COALESCE(ois.total_items_ordered, 0) AS total_items_ordered,
    COALESCE(ois.total_quantity_ordered, 0) AS total_quantity_ordered,
    COALESCE(ois.most_expensive_item_price, 0.00) AS most_expensive_item_price,
    COALESCE(ois.total_discounts_received, 0.00) AS total_discounts_received,
    CASE
        WHEN cs.total_spent > 10000.00 THEN 'Platinum'
        WHEN cs.total_spent BETWEEN 5000.00 AND 10000.00 THEN 'Gold'
        WHEN cs.total_spent BETWEEN 1000.00 AND 5000.00 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier,
    (cs.total_spent * 0.05) + (cs.total_orders_count * 10) AS calculated_loyalty_valuation,
    CURRENT_TIMESTAMP AS report_generated_at
FROM customer_stats cs
LEFT JOIN order_item_summaries ois ON cs.customer_id = ois.customer_id;

CREATE VIEW financial_reconciliation_report AS
SELECT
    o.id AS order_id,
    o.order_date,
    o.status AS order_status,
    c.id AS customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    SUM(oi.quantity) AS total_items,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_fee,
    o.total_amount,
    SUM(oi.line_total_amount) AS calculated_items_total,
    (o.subtotal_amount + o.tax_amount + o.shipping_fee) - o.total_amount AS rounding_error,
    CASE
        WHEN ABS((o.subtotal_amount + o.tax_amount + o.shipping_fee) - o.total_amount) < 0.01 THEN 'RECONCILED'
        ELSE 'DISCREPANCY'
    END AS reconciliation_status,
    CASE
        WHEN o.total_amount > 500.00 THEN 'HIGH_VALUE'
        WHEN o.total_amount BETWEEN 100.00 AND 500.00 THEN 'MID_VALUE'
        ELSE 'LOW_VALUE'
    END AS transaction_tier
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, o.order_date, o.status, c.id, c.first_name, c.last_name, o.subtotal_amount, o.tax_amount, o.shipping_fee, o.total_amount;

GRANT SELECT ON customers TO app_read_only;
GRANT SELECT ON products TO app_read_only;
GRANT SELECT ON orders TO app_read_only;
GRANT SELECT ON order_items TO app_read_only;
GRANT SELECT ON inventory_log TO app_read_only;
GRANT SELECT ON shipping_details TO app_read_only;
GRANT SELECT ON active_customer_orders_summary TO app_read_only;
GRANT SELECT ON financial_reconciliation_report TO app_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_log TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipping_details TO app_read_write;
GRANT SELECT ON active_customer_orders_summary TO app_read_write;
GRANT SELECT ON financial_reconciliation_report TO app_read_write;

GRANT app_read_write TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, street_address, city, state_province, postal_code, country, loyalty_points, is_active)
VALUES
('John', 'Doe', 'john.doe@example.com', '+1-555-0199', '123 Main Street', 'Springfield', 'Illinois', '62701', 'USA', (150 * 2) + 50, TRUE),
('Jane', 'Smith', 'jane.smith@example.com', '+1-555-0120', '456 Oak Avenue', 'Metropolis', 'New York', '10001', 'USA', (400 / 2) + 120, TRUE),
('Robert', 'Johnson', 'robert.johnson@example.com', '+1-555-0143', '789 Pine Road', 'Gotham', 'New Jersey', '07001', 'USA', (1200 - 350) + 15, TRUE);

INSERT INTO products (sku, product_name, product_description, price_usd, cost_usd, weight_kg, stock_quantity, reorder_level, is_discontinued)
VALUES
('PROD-001', 'High-Performance Laptop', 'Enterprise grade performance laptop with 32GB RAM.', 1499.99, 950.00, 2.10, 50, 5, FALSE),
('PROD-002', 'Ergonomic Office Chair', 'Breathable mesh chair with 3D adjustable armrests.', 299.99, 140.00, 15.40, 120, 15, FALSE),
('PROD-003', 'Wireless Noise-Cancelling Headphones', 'Active noise cancelling headphones with 40h battery life.', 199.99, 85.00, 0.35, 200, 25, FALSE);