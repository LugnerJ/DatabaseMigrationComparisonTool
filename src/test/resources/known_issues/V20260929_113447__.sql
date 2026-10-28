DROP TABLE IF EXISTS migration_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS reporter_user;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE,
    risk_score NUMERIC(5, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    category VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_price_positive CHECK (price >= 0),
    CONSTRAINT chk_cost_price CHECK (cost_price >= 0)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_fee NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_quantity CHECK (quantity > 0)
);

CREATE TABLE transactions (
    transaction_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    payment_gateway VARCHAR(100) NOT NULL,
    transaction_status VARCHAR(50) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    gateway_reference VARCHAR(255),
    error_message TEXT,
    processed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id UUID NOT NULL,
    old_data JSON,
    new_data JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_history (
    migration_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    migration_name VARCHAR(255) NOT NULL,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    execution_time_ms NUMERIC(10, 2),
    status VARCHAR(50) DEFAULT 'SUCCESS',
    details TEXT
);

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, risk_score)
VALUES
('John', 'Doe', 'john.doe@example.com', '+15550101', '1985-05-15', (SELECT CASE WHEN 1=1 THEN 12.50 ELSE 0.0 END)),
('Jane', 'Smith', 'jane.smith@example.com', '+15550102', '1990-08-22', 45.10),
('Alice', 'Johnson', 'alice.j@example.com', NULL, '1978-12-01', 5.25),
('Bob', 'Brown', 'bob.b@example.com', '+15550104', '1995-03-10', 88.00);

INSERT INTO products (sku, name, description, price, cost_price, stock_quantity, category)
VALUES
('PROD-001', 'SuperWidget', 'A super widget that performs operations flawlessly', 99.99, 45.00, 150, 'Electronics'),
('PROD-002', 'MegaGigaGadget', 'The latest generation gadget with AI elements', 299.99, 150.00, 45, 'Electronics'),
('PROD-003', 'EcoBottle 1L', 'Environmentally friendly reusable bottle', 19.99, 5.50, 500, 'Home & Living'),
('PROD-004', 'Ergonomic Chair', 'Office chair optimized for long sessions', 450.00, 210.00, 15, 'Furniture');

WITH sample_customers AS (
    SELECT customer_id FROM customers WHERE email = 'john.doe@example.com' LIMIT 1
),
sample_products AS (
    SELECT product_id, price FROM products WHERE sku IN ('PROD-001', 'PROD-003')
)
INSERT INTO orders (customer_id, order_status, total_amount, tax_amount, shipping_fee, discount_amount, estimated_delivery, shipping_address, billing_address)
SELECT
    c.customer_id,
    'Completed',
    (SUM(p.price * 2) * 1.1) - 5.00,
    (SUM(p.price * 2) * 0.1),
    5.00,
    5.00,
    CURRENT_TIMESTAMP + INTERVAL '3 days',
    '123 Main St, Springfield',
    '123 Main St, Springfield'
FROM sample_customers c
CROSS JOIN sample_products p
GROUP BY c.customer_id;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, line_total)
SELECT
    o.order_id,
    p.product_id,
    2 AS quantity,
    p.price AS unit_price,
    0.00 AS discount,
    (p.price * 2) AS line_total
FROM orders o
CROSS JOIN products p
WHERE p.sku IN ('PROD-001', 'PROD-003');

INSERT INTO transactions (order_id, payment_gateway, transaction_status, amount, gateway_reference, error_message)
SELECT
    o.order_id,
    'Stripe',
    CASE
        WHEN c.risk_score > 80.00 THEN 'Declined'
        ELSE 'Success'
    END,
    o.total_amount,
    MD5(o.order_id::text || CURRENT_TIMESTAMP::text),
    CASE
        WHEN c.risk_score > 80.00 THEN 'Transaction blocked due to high user risk score of ' || c.risk_score::text
        ELSE NULL
    END
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;
REVOKE ALL ON TABLE migration_history FROM PUBLIC;

GRANT SELECT ON TABLE customers TO reporter_user;
GRANT SELECT ON TABLE products TO reporter_user;
GRANT SELECT ON TABLE orders TO reporter_user;
GRANT SELECT ON TABLE order_items TO reporter_user;

GRANT SELECT ON TABLE customers TO analyst_user;
GRANT SELECT ON TABLE products TO analyst_user;
GRANT SELECT ON TABLE orders TO analyst_user;
GRANT SELECT ON TABLE order_items TO analyst_user;
GRANT SELECT ON TABLE transactions TO analyst_user;
GRANT SELECT ON TABLE audit_logs TO analyst_user;
GRANT INSERT ON TABLE audit_logs TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE transactions TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_history TO manager_user;

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN internal_tags VARCHAR(100)[];
ALTER TABLE transactions ADD COLUMN ip_address VARCHAR(45);

INSERT INTO migration_history (migration_name, execution_time_ms, details)
VALUES (
    'v1_complex_ecom_migration',
    (SELECT (random() * 120 + 30)::NUMERIC(10,2)),
    (SELECT 'Migration executed successfully by user ' || CURRENT_USER || ' on ' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS') || ' containing schemas for dynamic customer calculations.')
);