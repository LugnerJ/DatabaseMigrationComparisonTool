CREATE OR REPLACE FUNCTION drop_role_if_exists(role_name text) RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = role_name) THEN
        BEGIN
            EXECUTE format('REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
        BEGIN
            EXECUTE format('REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
        BEGIN
            EXECUTE format('REVOKE ALL PRIVILEGES ON SCHEMA public FROM %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
        BEGIN
            EXECUTE format('DROP USER %I', role_name);
        EXCEPTION WHEN OTHERS THEN
        END;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT drop_role_if_exists('app_reader');
SELECT drop_role_if_exists('app_writer');
SELECT drop_role_if_exists('app_admin');

DROP FUNCTION IF EXISTS drop_role_if_exists(text);

DROP VIEW IF EXISTS order_details_view;
DROP VIEW IF EXISTS customer_revenue_summary_view;

DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    dimensions_json JSONB DEFAULT '{}'::jsonb,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending',
    payment_status VARCHAR(50) DEFAULT 'Unpaid',
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_fee NUMERIC(12, 2) DEFAULT 0.00,
    total_discount NUMERIC(12, 2) DEFAULT 0.00,
    grand_total NUMERIC(12, 2) NOT NULL,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_ordered INTEGER NOT NULL,
    unit_price_at_sale NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery DATE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) DEFAULT 'Label Created',
    shipping_label_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id BIGINT,
    old_data JSONB,
    new_data JSONB,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN supplier_id BIGINT;
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(50) DEFAULT 'Unfulfilled';

CREATE VIEW order_details_view AS
SELECT 
    o.order_id,
    o.order_date,
    c.customer_id,
    (c.first_name || ' ' || COALESCE(c.middle_name, '') || ' ' || c.last_name) AS customer_full_name,
    c.email AS customer_email,
    o.order_status,
    o.payment_status,
    oi.order_item_id,
    p.product_id,
    p.product_name,
    p.sku,
    oi.quantity_ordered,
    oi.unit_price_at_sale,
    oi.discount_applied,
    oi.line_total,
    ((oi.quantity_ordered * oi.unit_price_at_sale) - oi.discount_applied) AS calculated_line_total,
    (o.shipping_address_street || ', ' || o.shipping_address_city || ', ' || COALESCE(o.shipping_address_state, '') || ' ' || o.shipping_address_postal_code || ', ' || o.shipping_address_country) AS full_shipping_address,
    s.carrier_name,
    s.tracking_number,
    s.shipment_status,
    CASE 
        WHEN o.order_status = 'Pending' THEN 'Action Required: Process Order'
        WHEN o.order_status = 'Shipped' THEN 'In Transit'
        WHEN o.order_status = 'Delivered' THEN 'Completed'
        ELSE 'Status Unknown'
    END AS operations_flag
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN shipments s ON o.order_id = s.order_id;

CREATE VIEW customer_revenue_summary_view AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.grand_total), 0.00) AS total_lifetime_spend,
    COALESCE(AVG(o.grand_total), 0.00) AS average_order_value,
    COALESCE(MAX(o.grand_total), 0.00) AS largest_single_purchase,
    CASE 
        WHEN COALESCE(SUM(o.grand_total), 0.00) >= 1000.00 THEN 'Platinum VIP'
        WHEN COALESCE(SUM(o.grand_total), 0.00) >= 500.00 AND COALESCE(SUM(o.grand_total), 0.00) < 1000.00 THEN 'Gold Tier'
        WHEN COALESCE(SUM(o.grand_total), 0.00) >= 100.00 AND COALESCE(SUM(o.grand_total), 0.00) < 500.00 THEN 'Silver Tier'
        ELSE 'Standard Tier'
    END AS customer_segment,
    MAX(o.order_date) AS most_recent_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, is_active, preferences, middle_name) VALUES
('Alexander', 'Hamilton', 'alexander.hamilton@treasury.gov', '555-1789', '1755-01-11', 150, TRUE, '{"newsletter": true, "preferred_category": "History"}'::jsonb, 'Ten-Dollar-Founding-Father'),
('Elizabeth', 'Schuyler', 'eliza.hamilton@orphanage.org', '555-1804', '1757-08-09', 500, TRUE, '{"newsletter": true, "preferred_category": "Philanthropy"}'::jsonb, 'Betsey'),
('Aaron', 'Burr', 'aaron.burr@senate.gov', '555-1800', '1756-02-06', 10, FALSE, '{"newsletter": false, "preferred_category": "Politics"}'::jsonb, 'Vice-President'),
('Thomas', 'Jefferson', 'thomas.jefferson@monticello.org', '555-1776', '1743-04-13', 250, TRUE, '{"newsletter": true, "preferred_category": "Agriculture"}'::jsonb, 'Declaration'),
('Marquis', 'Lafayette', 'lafayette@revolution.fr', '555-1781', '1757-09-06', 1000, TRUE, '{"newsletter": true, "preferred_category": "Military"}'::jsonb, 'Gilbert');

INSERT INTO products (sku, product_name, product_description, unit_price, compare_at_price, quantity_in_stock, reorder_level, is_discontinued, dimensions_json, weight_kg, supplier_id) VALUES
('BOOK-HAMILTON-001', 'Alexander Hamilton Biography', 'The comprehensive biography by Ron Chernow that inspired the hit musical.', 24.99, 35.00, 120, 15, FALSE, '{"length_cm": 24, "width_cm": 16, "height_cm": 5}'::jsonb, 1.200, 101),
('QUILL-FEATHER-02', 'Premium Goose Feather Quill', 'Hand-crafted writing quill made from genuine goose feathers, perfect for drafting constitutions.', 15.50, 19.99, 45, 10, FALSE, '{"length_cm": 30, "width_cm": 2, "height_cm": 2}'::jsonb, 0.050, 102),
('INK-BOTTLE-03', 'Traditional Iron Gall Ink', 'Deep black archival quality ink resistant to water and light.', 12.00, NULL, 60, 20, FALSE, '{"length_cm": 6, "width_cm": 6, "height_cm": 8}'::jsonb, 0.250, 102),
('PAPER-PARCHMENT-04', 'Aged Parchment Paper Pack', 'Pack of 50 sheets of high-quality, simulated aged parchment paper for elegant correspondence.', 18.75, 22.50, 80, 15, FALSE, '{"length_cm": 29.7, "width_cm": 21, "height_cm": 1}'::jsonb, 0.400, 103),
('POCKET-WATCH-05', 'Vintage Brass Pocket Watch', 'Mechanical wind-up pocket watch with complex visible gear mechanism and chain.', 85.00, 120.00, 15, 5, FALSE, '{"length_cm": 5, "width_cm": 5, "height_cm": 1.5}'::jsonb, 0.150, 104);

INSERT INTO orders (customer_id, order_date, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country, order_status, payment_status, tax_amount, shipping_fee, total_discount, grand_total, notes) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '10 days', '57 Wall Street', 'New York', 'NY', '10005', 'USA', 'Delivered', 'Paid', 3.24, 5.00, 0.00, 48.23, 'Please deliver to the treasury office directly.'),
(2, CURRENT_TIMESTAMP - INTERVAL '5 days', '32 Union Square', 'New York', 'NY', '10003', 'USA', 'Shipped', 'Paid', 8.50, 7.50, 5.00, 115.99, 'Leave at front desk if not home.'),
(4, CURRENT_TIMESTAMP - INTERVAL '2 days', '931 Thomas Jefferson Parkway', 'Charlottesville', 'VA', '22902', 'USA', 'Pending', 'Unpaid', 0.00, 15.00, 0.00, 198.75, 'Deliver to Monticello main house.');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_sale, discount_applied, line_total, fulfillment_status) VALUES
(1, 1, 1, 24.99, 0.00, 24.99, 'Fulfilled'),
(1, 3, 1, 12.00, 0.00, 12.00, 'Fulfilled'),
(2, 2, 2, 15.50, 0.00, 31.00, 'Fulfilled'),
(2, 5, 1, 85.00, 5.00, 80.00, 'Fulfilled'),
(3, 4, 10, 18.75, 0.00, 187.50, 'Unfulfilled');

INSERT INTO shipments (order_id, carrier_name, tracking_number, estimated_delivery, actual_delivery, shipment_status, shipping_label_url) VALUES
(1, 'Federal Post', 'FP-987654321-US', CURRENT_DATE - INTERVAL '8 days', CURRENT_TIMESTAMP - INTERVAL '8 days', 'Delivered', 'https://shipping-provider.example/labels/lbl_987654.pdf'),
(2, 'Swift Express', 'SE-112233445-US', CURRENT_DATE + INTERVAL '2 days', NULL, 'In Transit', 'https://shipping-provider.example/labels/lbl_112233.pdf');

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;