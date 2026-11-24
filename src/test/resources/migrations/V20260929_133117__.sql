DROP VIEW IF EXISTS customer_spending_report;
DROP VIEW IF EXISTS order_financial_summary;

DROP TABLE IF EXISTS shipment_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_read_only;
DROP USER IF EXISTS app_read_write;

CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata VARCHAR(1000) DEFAULT '{"source": "organic", "segment": "general", "signup_campaign": "winter_sale_2024"}'
);

ALTER TABLE customers ADD COLUMN validation_signature VARCHAR(512);
ALTER TABLE customers ADD COLUMN account_age_status VARCHAR(100);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) DEFAULT 0.00,
    stock_quantity INT NOT NULL DEFAULT 0,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    dimensions_cm VARCHAR(50) DEFAULT '0x0x0',
    is_taxable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products ADD COLUMN profit_margin_target NUMERIC(12, 4);
ALTER TABLE products ADD COLUMN sku_category_code VARCHAR(50);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_zip VARCHAR(20),
    shipping_address_country VARCHAR(100),
    tracking_number VARCHAR(100),
    notes TEXT,
    estimated_delivery_date TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP + INTERVAL '7 days')
);

ALTER TABLE orders ADD COLUMN billing_summary VARCHAR(1000);
ALTER TABLE orders ADD COLUMN pricing_discrepancy_flag BOOLEAN;
ALTER TABLE orders ADD COLUMN order_aging_bucket VARCHAR(100);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percent NUMERIC(5, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE order_items ADD COLUMN calculated_tax NUMERIC(12, 4);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    service_level VARCHAR(50),
    tracking_code VARCHAR(150),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'Label Created',
    label_cost NUMERIC(10, 2),
    insurance_cost NUMERIC(10, 2),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE shipments ADD COLUMN shipping_efficiency VARCHAR(255);

CREATE TABLE shipment_logs (
    log_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    status VARCHAR(50) NOT NULL,
    location VARCHAR(255),
    description TEXT,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    recorded_by VARCHAR(100)
);

ALTER TABLE shipment_logs ADD COLUMN system_alert_level VARCHAR(50);

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, metadata)
VALUES
('Alice', 'Smith', 'alice.smith@example.com', '+1555019922', '1985-04-12', '{"source": "marketing_ads", "segment": "tech", "preferences": {"newsletter": true, "sms": false}}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '+1555019933', '1990-11-23', '{"source": "referral", "segment": "home_improvement", "preferences": {"newsletter": false, "sms": true}}'),
('Charlie', 'Brown', 'charlie.brown@example.com', NULL, '1978-07-04', '{"source": "organic_search", "segment": "books", "preferences": {"newsletter": true, "sms": true}}'),
('Diana', 'Prince', 'diana.prince@example.com', '+1555019955', '1982-03-18', '{"source": "social_media", "segment": "apparel", "preferences": {"newsletter": true, "sms": false}}'),
('Evan', 'Wright', 'evan.wright@example.com', '+1555019966', '1995-12-01', '{"source": "direct", "segment": "electronics", "preferences": {"newsletter": false, "sms": false}}');

INSERT INTO products (sku, name, description, price, cost_price, stock_quantity, weight_kg, dimensions_cm)
VALUES
('PROD-EL-001', 'SuperSonic Wireless Headphones', 'Noise-cancelling over-ear wireless headphones with 40-hour battery life.', 299.99, 120.00, 150, 0.350, '20x15x8'),
('PROD-EL-002', 'UltraHD Smart Projector 4K', 'Home theater portable smart projector with built-in streaming apps and speakers.', 899.99, 450.00, 45, 2.500, '30x25x12'),
('PROD-HM-101', 'Ergonomic Mesh Office Chair', 'High-back desk chair with lumbar support, adjustable armrests, and synchro-tilt.', 249.50, 110.00, 80, 15.200, '65x65x120'),
('PROD-HM-102', 'Bamboo Standing Desk Converter', 'Dual-tier sit-to-stand table converter made of sustainable organic bamboo.', 179.00, 75.00, 110, 12.000, '80x50x45'),
('PROD-BK-201', 'Mastering SQL and Performance Tuning', 'Comprehensive guide to advanced relational database architecture and query writing.', 59.99, 15.00, 500, 0.850, '24x18x4'),
('PROD-AP-301', 'All-Weather Waterproof Parka', 'Insulated breathable outer shell jacket with removable hood and utility pockets.', 149.00, 55.00, 200, 1.100, '40x30x5');

INSERT INTO orders (customer_id, order_number, status, total_amount, tax_amount, shipping_amount, discount_amount, order_date, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country)
VALUES
(
    (SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com'),
    'ORD-2024-00001',
    'Shipped',
    299.99,
    24.75,
    15.00,
    30.00,
    CURRENT_TIMESTAMP - INTERVAL '15 days',
    '123 Digital Way', 'Tech City', 'CA', '94016', 'USA'
),
(
    (SELECT customer_id FROM customers WHERE email = 'bob.johnson@example.com'),
    'ORD-2024-00002',
    'Delivered',
    1149.49,
    94.83,
    0.00,
    100.00,
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    '456 Lumber Lane', 'Builder Town', 'TX', '75001', 'USA'
),
(
    (SELECT customer_id FROM customers WHERE email = 'charlie.brown@example.com'),
    'ORD-2024-00003',
    'Processing',
    59.99,
    4.95,
    5.99,
    0.00,
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    '789 Peanuts Circle', 'Comic Strip', 'MN', '55101', 'USA'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percent, total_price)
VALUES
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2024-00001'),
    (SELECT product_id FROM products WHERE sku = 'PROD-EL-001'),
    1,
    299.99,
    10.00,
    269.99
),
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2024-00002'),
    (SELECT product_id FROM products WHERE sku = 'PROD-EL-002'),
    1,
    899.99,
    5.00,
    854.99
),
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2024-00002'),
    (SELECT product_id FROM products WHERE sku = 'PROD-HM-101'),
    1,
    249.50,
    0.00,
    249.50
),
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2024-00003'),
    (SELECT product_id FROM products WHERE sku = 'PROD-BK-201'),
    1,
    59.99,
    0.00,
    59.99
);

INSERT INTO shipments (order_id, carrier, service_level, tracking_code, estimated_delivery, actual_delivery, status, label_cost, insurance_cost)
VALUES
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2024-00001'),
    'FedEx',
    'Standard Ground',
    'TRACK-FX-889911',
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    CURRENT_TIMESTAMP - INTERVAL '11 days',
    'Delivered',
    12.50,
    5.00
),
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2024-00002'),
    'UPS',
    'Next Day Air',
    'TRACK-UPS-443322',
    CURRENT_TIMESTAMP - INTERVAL '8 days',
    CURRENT_TIMESTAMP - INTERVAL '8 days',
    'Delivered',
    45.00,
    15.00
);

INSERT INTO shipment_logs (shipment_id, status, location, description, recorded_by)
VALUES
(
    (SELECT shipment_id FROM shipments WHERE tracking_code = 'TRACK-FX-889911'),
    'Label Created',
    'Warehouse South',
    'Shipment details received and label generated by automation script.',
    'System_API'
),
(
    (SELECT shipment_id FROM shipments WHERE tracking_code = 'TRACK-FX-889911'),
    'In Transit',
    'Sorting Hub Dallas',
    'Package arrived at sorting facility and scheduled for dispatch.',
    'Hub_Scanner'
),
(
    (SELECT shipment_id FROM shipments WHERE tracking_code = 'TRACK-FX-889911'),
    'Out for Delivery',
    'Local Post Office',
    'Package loaded onto delivery truck for home distribution.',
    'Driver_Device'
),
(
    (SELECT shipment_id FROM shipments WHERE tracking_code = 'TRACK-FX-889911'),
    'Delivered',
    'Residence Front Door',
    'Successfully hand-delivered or placed in secure parcel box.',
    'Driver_Device'
);

UPDATE customers SET
validation_signature = MD5(
    COALESCE(first_name, '') || '::' ||
    COALESCE(last_name, '') || '::' ||
    COALESCE(email, '') || '::' ||
    COALESCE(phone_number, 'NONE') || '::' ||
    CAST(COALESCE(date_of_birth, '1900-01-01'::DATE) AS VARCHAR)
),
account_age_status = CASE
    WHEN created_at IS NULL THEN 'Unknown'
    WHEN EXTRACT(DAY FROM (CURRENT_TIMESTAMP - created_at)) > 365 THEN 'Legacy Account (Over 1 Year)'
    WHEN EXTRACT(DAY FROM (CURRENT_TIMESTAMP - created_at)) > 180 THEN 'Established Account (Over six months)'
    ELSE 'New Account (Less than six months)'
END;

UPDATE products SET
profit_margin_target = CASE
    WHEN price > 1000 THEN 0.4500
    WHEN price > 500 THEN 0.3500
    WHEN price > 100 THEN 0.2500
    ELSE 0.1500
END,
sku_category_code = UPPER(SUBSTRING(COALESCE(sku, 'UNK-000') FROM 1 FOR 7));

UPDATE orders SET
billing_summary = 'Order Ref: ' || COALESCE(order_number, 'N/A') ||
    ' | Status: ' || COALESCE(status, 'Unknown') ||
    ' | Items Total: $' || CAST(COALESCE(total_amount, 0.00) AS VARCHAR) ||
    ' | Shipping: $' || CAST(COALESCE(shipping_amount, 0.00) AS VARCHAR) ||
    ' | Final: $' || CAST((COALESCE(total_amount, 0.00) + COALESCE(shipping_amount, 0.00) - COALESCE(discount_amount, 0.00)) AS VARCHAR),
pricing_discrepancy_flag = CASE
    WHEN total_amount < 0.00 THEN TRUE
    WHEN tax_amount < 0.00 THEN TRUE
    WHEN shipping_amount < 0.00 THEN TRUE
    WHEN discount_amount < 0.00 THEN TRUE
    WHEN (total_amount + tax_amount + shipping_amount) < discount_amount THEN TRUE
    ELSE FALSE
END,
order_aging_bucket = CASE
    WHEN status = 'Delivered' THEN 'Completed'
    WHEN EXTRACT(DAY FROM (CURRENT_TIMESTAMP - order_date)) > 30 THEN 'Over 30 Days Outstanding'
    WHEN EXTRACT(DAY FROM (CURRENT_TIMESTAMP - order_date)) > 15 THEN '16 to 30 Days Outstanding'
    WHEN EXTRACT(DAY FROM (CURRENT_TIMESTAMP - order_date)) > 7 THEN '8 to 15 Days Outstanding'
    ELSE 'Recent Order'
END;

UPDATE order_items SET
calculated_tax = (quantity * unit_price * (1.00 - (discount_percent / 100.00))) * 0.0825;

UPDATE shipments SET
shipping_efficiency = CASE
    WHEN actual_delivery IS NULL THEN 'Pending Delivery'
    WHEN actual_delivery <= estimated_delivery THEN 'On Time or Early'
    WHEN actual_delivery > estimated_delivery + INTERVAL '2 days' THEN 'Severely Delayed'
    ELSE 'Slightly Delayed'
END;

UPDATE shipment_logs SET
system_alert_level = CASE
    WHEN status LIKE '%Exception%' OR status LIKE '%Delay%' OR status LIKE '%Lost%' THEN 'CRITICAL'
    WHEN status LIKE '%Return%' OR status LIKE '%Failed%' THEN 'WARNING'
    ELSE 'INFO'
END;

CREATE VIEW order_financial_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.order_date,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_fullname,
    c.email AS customer_email,
    COUNT(oi.order_item_id) AS total_distinct_items,
    SUM(oi.quantity) AS total_units_ordered,
    SUM(oi.total_price) AS gross_item_revenue,
    o.shipping_amount,
    o.tax_amount,
    o.discount_amount,
    (SUM(oi.total_price) + o.shipping_amount + o.tax_amount - o.discount_amount) AS net_order_amount,
    CASE
        WHEN (SUM(oi.total_price) + o.shipping_amount + o.tax_amount - o.discount_amount) > 1000 THEN 'High Value'
        WHEN (SUM(oi.total_price) + o.shipping_amount + o.tax_amount - o.discount_amount) > 200 THEN 'Medium Value'
        ELSE 'Standard Value'
    END AS value_tier
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_number, o.order_date, c.customer_id, c.first_name, c.last_name, c.email, o.shipping_amount, o.tax_amount, o.discount_amount;

CREATE VIEW customer_spending_report AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(ofs.net_order_amount), 0.00) AS total_lifetime_spend,
    COALESCE(AVG(ofs.net_order_amount), 0.00) AS average_order_value,
    COALESCE(MAX(ofs.net_order_amount), 0.00) AS maximum_single_spend,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS most_recent_order_date,
    EXTRACT(DAY FROM (MAX(o.order_date) - MIN(o.order_date))) AS active_span_days,
    CASE
        WHEN COUNT(DISTINCT o.order_id) >= 10 AND COALESCE(SUM(ofs.net_order_amount), 0.00) >= 5000 THEN 'VIP Platinum'
        WHEN COUNT(DISTINCT o.order_id) >= 5 AND COALESCE(SUM(ofs.net_order_amount), 0.00) >= 1500 THEN 'VIP Gold'
        WHEN COUNT(DISTINCT o.order_id) >= 2 THEN 'Repeat Customer'
        WHEN COUNT(DISTINCT o.order_id) = 1 THEN 'One-time Buyer'
        ELSE 'Lead'
    END AS customer_segment
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_financial_summary ofs ON o.order_id = ofs.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

GRANT SELECT ON customers TO app_read_only;
GRANT SELECT ON products TO app_read_only;
GRANT SELECT ON orders TO app_read_only;
GRANT SELECT ON order_items TO app_read_only;
GRANT SELECT ON shipments TO app_read_only;
GRANT SELECT ON shipment_logs TO app_read_only;
GRANT SELECT ON order_financial_summary TO app_read_only;
GRANT SELECT ON customer_spending_report TO app_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_logs TO app_read_write;
GRANT SELECT ON order_financial_summary TO app_read_write;
GRANT SELECT ON customer_spending_report TO app_read_write;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipments_shipment_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipment_logs_log_id_seq TO app_read_write;