DROP VIEW IF EXISTS view_order_financial_summaries;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    is_staff BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_kg NUMERIC(6, 2),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES app_users(user_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    promo_code VARCHAR(50),
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_zip VARCHAR(20),
    shipping_address_country VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT UNIQUE REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipping_status VARCHAR(50) NOT NULL,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(150),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN brand VARCHAR(150);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;

CREATE INDEX idx_app_users_email ON app_users(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_shipping_details_order_id ON shipping_details(order_id);
CREATE INDEX idx_shipping_details_status ON shipping_details(shipping_status);

CREATE VIEW view_order_financial_summaries AS
SELECT
    o.order_id,
    o.user_id,
    u.username,
    u.email,
    o.order_date,
    o.status,
    o.total_amount,
    o.tax_amount,
    o.shipping_amount,
    (SELECT SUM(oi.quantity) FROM order_items oi WHERE oi.order_id = o.order_id) AS total_items_count,
    (SELECT SUM(oi.quantity * oi.unit_price) FROM order_items oi WHERE oi.order_id = o.order_id) AS gross_items_value,
    (SELECT SUM(oi.discount_amount) FROM order_items oi WHERE oi.order_id = o.order_id) AS total_discounts_applied,
    COALESCE(
        (SELECT SUM((oi.unit_price - oi.discount_amount) * oi.quantity) FROM order_items oi WHERE oi.order_id = o.order_id) + o.tax_amount + o.shipping_amount,
        0.00
    ) AS calculated_grand_total,
    CASE
        WHEN o.total_amount > 500.00 THEN 'HIGH_VALUE'
        WHEN o.total_amount BETWEEN 100.00 AND 500.00 THEN 'MEDIUM_VALUE'
        ELSE 'LOW_VALUE'
    END AS order_value_tier
FROM orders o
JOIN app_users u ON o.user_id = u.user_id;

INSERT INTO app_users (username, email, password_hash, first_name, last_name, phone_number, is_staff, middle_name) VALUES
('john_doe', 'john.doe@example.com', 'argon2id$v=19$m=65536,t=3,p=4$somehashvalue1', 'John', 'Doe', '+15550100200', FALSE, 'Edward'),
('jane_smith', 'jane.smith@example.com', 'argon2id$v=19$m=65536,t=3,p=4$somehashvalue2', 'Jane', 'Smith', '+15550100201', FALSE, 'Marie'),
('admin_user', 'admin@example.com', 'argon2id$v=19$m=65536,t=3,p=4$somehashvalue3', 'Admin', 'User', '+15550100202', TRUE, NULL);

INSERT INTO products (sku, product_name, description, price, discount_price, stock_quantity, weight_kg, brand, warranty_months) VALUES
('PROD-001', 'High Performance Laptop', 'A laptop equipped with modern 8-core CPU and dedicated graphics card.', 1299.99, 1199.99, 50, 2.10, 'TechCorp', 24),
('PROD-002', 'Wireless Noise-Cancelling Headphones', 'Premium over-ear headphones with active noise cancellation and 30-hour battery life.', 299.99, NULL, 150, 0.35, 'AudioPhile', 12),
('PROD-003', 'Ergonomic Office Chair', 'Breathable mesh back office chair with adjustable lumbar support and armrests.', 249.50, 199.00, 30, 15.40, 'ComfortSeat', 36),
('PROD-004', '4K Ultra HD Monitor 27"', 'Stunning 27-inch IPS display supporting up to 144Hz refresh rate.', 450.00, NULL, 40, 6.20, 'ScreenGlow', 12);

INSERT INTO orders (user_id, status, total_amount, tax_amount, shipping_amount, promo_code, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country) VALUES
(1, 'COMPLETED', 1423.98, 99.99, 24.00, 'WELCOME10', '123 Pine Road', 'Seattle', 'WA', '98101', 'USA'),
(2, 'SHIPPED', 249.50, 19.50, 30.00, NULL, '456 Oak Avenue', 'San Francisco', 'CA', '94102', 'USA'),
(1, 'PENDING', 299.99, 25.00, 15.00, NULL, '123 Pine Road', 'Seattle', 'WA', '98101', 'USA');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 1, 1299.99, 100.00),
(1, 2, 1, 299.99, 0.00),
(2, 3, 1, 249.50, 50.50),
(3, 2, 1, 299.99, 0.00);

INSERT INTO shipping_details (order_id, carrier, tracking_number, shipping_status, estimated_delivery, actual_delivery, shipping_cost) VALUES
(1, 'FedEx', '123456789012', 'DELIVERED', CURRENT_TIMESTAMP + INTERVAL '3 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 18.50),
(2, 'UPS', '987654321098', 'IN_TRANSIT', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 22.00);

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values, changed_by, changed_at)
SELECT
    'orders' AS table_name,
    'INSERT' AS operation,
    o.order_id AS record_id,
    NULL AS old_values,
    'user_id=' || COALESCE(o.user_id::text, 'NULL') ||
    '|status=' || COALESCE(o.status, 'NULL') ||
    '|total_amount=' || COALESCE(o.total_amount::text, '0.00') ||
    '|tax=' || COALESCE(o.tax_amount::text, '0.00') ||
    '|shipping=' || COALESCE(o.shipping_amount::text, '0.00') AS new_values,
    'SYSTEM_INITIALIZATION' AS changed_by,
    o.order_date AS changed_at
FROM orders o;

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values, changed_by, changed_at)
SELECT
    'app_users' AS table_name,
    'INSERT' AS operation,
    u.user_id AS record_id,
    NULL AS old_values,
    'username=' || COALESCE(u.username, 'NULL') ||
    '|email=' || COALESCE(u.email, 'NULL') ||
    '|is_staff=' || COALESCE(u.is_staff::text, 'false') AS new_values,
    'SYSTEM_INITIALIZATION' AS changed_by,
    u.created_at AS changed_at
FROM app_users u;

REVOKE ALL ON TABLE app_users FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipping_details FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;
REVOKE ALL ON view_order_financial_summaries FROM PUBLIC;

GRANT SELECT ON TABLE app_users TO app_read_user;
GRANT SELECT ON TABLE products TO app_read_user;
GRANT SELECT ON TABLE orders TO app_read_user;
GRANT SELECT ON TABLE order_items TO app_read_user;
GRANT SELECT ON TABLE shipping_details TO app_read_user;
GRANT SELECT ON view_order_financial_summaries TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO app_write_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_write_user;
GRANT SELECT ON view_order_financial_summaries TO app_write_user;

GRANT USAGE, SELECT ON SEQUENCE app_users_user_id_seq TO app_write_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_write_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_write_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_write_user;
GRANT USAGE, SELECT ON SEQUENCE shipping_details_shipping_id_seq TO app_write_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_write_user;