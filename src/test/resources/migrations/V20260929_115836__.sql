DROP VIEW IF EXISTS customer_sales_summary;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP SEQUENCE IF EXISTS audit_trail_seq;
DROP SEQUENCE IF EXISTS inventory_logs_seq;
DROP SEQUENCE IF EXISTS order_items_seq;
DROP SEQUENCE IF EXISTS orders_seq;
DROP SEQUENCE IF EXISTS customers_seq;
DROP ROLE IF EXISTS analytics_user;
DROP ROLE IF EXISTS reporting_user;

CREATE SEQUENCE customers_seq START WITH 1000 INCREMENT BY 1;
CREATE SEQUENCE orders_seq START WITH 5000 INCREMENT BY 1;
CREATE SEQUENCE order_items_seq START WITH 10000 INCREMENT BY 1;
CREATE SEQUENCE inventory_logs_seq START WITH 50000 INCREMENT BY 1;
CREATE SEQUENCE audit_trail_seq START WITH 900000 INCREMENT BY 1;

CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY DEFAULT nextval('customers_seq'),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    risk_score NUMERIC(10, 4) DEFAULT (
        (EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)::BIGINT % 1000)::NUMERIC / 1000.0
    ),
    preferred_locale VARCHAR(10) DEFAULT (
        CASE 
            WHEN RANDOM() > 0.5 THEN 'en-US' 
            ELSE 'de-DE' 
        END
    ),
    membership_tier VARCHAR(20) DEFAULT (
        CASE 
            WHEN (EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)::BIGINT % 3) = 0 THEN 'BRONZE'
            WHEN (EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)::BIGINT % 3) = 1 THEN 'SILVER'
            ELSE 'GOLD'
        END
    ),
    account_balance NUMERIC(15, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY DEFAULT nextval('orders_seq'),
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(15, 4) DEFAULT 0.0000,
    tax_amount NUMERIC(15, 4) DEFAULT (
        0.0825 * (1.0 + (RANDOM() * 0.05))
    ),
    discount_code VARCHAR(50) DEFAULT NULL,
    discount_amount NUMERIC(15, 4) DEFAULT 0.0000,
    estimated_delivery TIMESTAMP WITH TIME ZONE DEFAULT (
        CURRENT_TIMESTAMP + INTERVAL '5 days'
    )
);

CREATE TABLE order_items (
    order_item_id BIGINT PRIMARY KEY DEFAULT nextval('order_items_seq'),
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(15, 4) NOT NULL,
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000,
    total_price NUMERIC(15, 4) DEFAULT 0.0000,
    tax_category VARCHAR(20) DEFAULT (
        CASE 
            WHEN RANDOM() > 0.8 THEN 'EXEMPT' 
            ELSE 'STANDARD' 
        END
    ),
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED',
    notes TEXT
);

CREATE TABLE inventory_logs (
    log_id BIGINT PRIMARY KEY DEFAULT nextval('inventory_logs_seq'),
    product_id BIGINT NOT NULL,
    quantity_changed INTEGER NOT NULL,
    change_type VARCHAR(50) DEFAULT 'RESTOCK',
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reason TEXT DEFAULT (
        'SYSTEM AUTO-UPDATE AT ' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS')
    ),
    operator_name VARCHAR(100) DEFAULT 'SYSTEM_DAEMON',
    warehouse_code VARCHAR(10) DEFAULT (
        'WH-' || SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)
    )
);

CREATE TABLE audit_trail (
    audit_id BIGINT PRIMARY KEY DEFAULT nextval('audit_trail_seq'),
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON,
    client_query TEXT DEFAULT 'N/A',
    application_name VARCHAR(255) DEFAULT (
        COALESCE(NULLIF(CURRENT_SETTING('application_name', true), ''), 'unknown_app')
    )
);

ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE;

CREATE ROLE analytics_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE VIEW customer_sales_summary AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.membership_tier,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.0000) AS gross_spend,
    COALESCE(SUM(o.discount_amount), 0.0000) AS total_discounts,
    (COALESCE(SUM(o.total_amount), 0.0000) - COALESCE(SUM(o.discount_amount), 0.0000)) AS net_spend,
    CASE 
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 0.0000
        ELSE (COALESCE(SUM(o.total_amount), 0.0000) / COUNT(DISTINCT o.order_id))::NUMERIC(15,4)
    END AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.0000) > 1000.0000 THEN 'VIP'
        WHEN COALESCE(SUM(o.total_amount), 0.0000) BETWEEN 500.0000 AND 1000.0000 THEN 'LOYAL'
        ELSE 'REGULAR'
    END AS computed_segment
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.membership_tier;

GRANT SELECT ON customers TO analytics_user;
GRANT SELECT ON orders TO analytics_user;
GRANT SELECT ON order_items TO analytics_user;
GRANT SELECT ON customer_sales_summary TO analytics_user;

GRANT SELECT, INSERT, UPDATE ON orders TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT, INSERT ON inventory_logs TO reporting_user;

INSERT INTO customers (first_name, last_name, email, phone_number, account_balance, membership_tier)
VALUES 
('Alexander', 'Hamilton', 'alexander.hamilton@treasury.gov', '+12125550101', 5000.7500, 'GOLD'),
('Thomas', 'Jefferson', 'thomas.jefferson@monticello.org', '+14345550102', 250.2500, 'SILVER'),
('Benjamin', 'Franklin', 'ben.franklin@poorrichard.org', '+12155550103', 12500.0000, 'GOLD'),
('John', 'Adams', 'john.adams@quincy.org', '+16175550104', 45.5000, 'BRONZE'),
('James', 'Madison', 'james.madison@montpelier.org', '+15405550105', 0.0000, 'SILVER'),
('George', 'Washington', 'george.washington@mtvernon.org', '+17035550106', 95000.0000, 'GOLD');

INSERT INTO orders (customer_id, shipping_address, billing_address, order_status, total_amount, discount_amount)
SELECT 
    customer_id,
    'Estate ' || last_name || ', Region ' || SUBSTRING(email FROM POSITION('@' IN email) + 1),
    'Estate ' || last_name || ', Region ' || SUBSTRING(email FROM POSITION('@' IN email) + 1),
    CASE 
        WHEN customer_id % 3 = 0 THEN 'PENDING'
        WHEN customer_id % 3 = 1 THEN 'SHIPPED'
        ELSE 'DELIVERED'
    END,
    0.0000,
    (customer_id * 3.1415)::NUMERIC(15,4)
FROM customers;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_rate)
SELECT 
    o.order_id,
    100 + (o.order_id * 17) % 50,
    (1 + (o.order_id * 3) % 10)::INTEGER,
    (5.50 * (1 + (o.order_id * 7) % 25))::NUMERIC(15,4),
    (0.01 * ((o.order_id * 2) % 15))::NUMERIC(5,4)
FROM orders o;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_rate)
SELECT 
    o.order_id,
    200 + (o.order_id * 13) % 50,
    (1 + (o.order_id * 2) % 5)::INTEGER,
    (12.75 * (1 + (o.order_id * 5) % 15))::NUMERIC(15,4),
    0.0000
FROM orders o
WHERE o.order_id % 2 = 0;

UPDATE order_items
SET total_price = (quantity::NUMERIC(15,4) * unit_price * (1.0000 - discount_rate))::NUMERIC(15,4);

UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM(oi.total_price), 0.0000)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
) - o.discount_amount;

INSERT INTO audit_trail (table_name, operation_type, record_id, old_values, new_values, client_query)
SELECT 
    'customers',
    'INSERT',
    customer_id,
    NULL,
    ('{"email": "' || email || '", "membership_tier": "' || membership_tier || '"}')::json,
    'MIGRATION_INITIALIZATION_INSERT'
FROM customers;