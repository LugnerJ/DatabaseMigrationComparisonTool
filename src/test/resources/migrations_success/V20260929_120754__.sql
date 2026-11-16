DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    postal_code VARCHAR(20) NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    total_spent NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    customer_tier VARCHAR(20) NOT NULL DEFAULT 'BRONZE',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email),
    CONSTRAINT chk_email_format CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_country_code_length CHECK (CHAR_LENGTH(country_code) = 2 OR CHAR_LENGTH(country_code) = 3),
    CONSTRAINT chk_customer_tier CHECK (customer_tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM')),
    CONSTRAINT chk_total_spent_positive CHECK (total_spent >= 0)
);

CREATE TABLE products (
    product_id UUID NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    base_price NUMERIC(12, 4) NOT NULL,
    tax_rate NUMERIC(5, 4) NOT NULL DEFAULT 0.0500,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    restock_threshold INT NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    weight_kg NUMERIC(8, 3) NOT NULL DEFAULT 0.100,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT chk_base_price CHECK (base_price > 0.0000),
    CONSTRAINT chk_tax_rate CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000),
    CONSTRAINT chk_quantity_stock CHECK (quantity_in_stock >= 0),
    CONSTRAINT chk_restock_threshold CHECK (restock_threshold >= 0),
    CONSTRAINT chk_weight CHECK (weight_kg > 0.000)
);

CREATE TABLE orders (
    order_id UUID NOT NULL,
    customer_id UUID NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'UNPAID',
    currency VARCHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    grand_total NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    order_placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_completed_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT chk_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'PARTIALLY_SHIPPED', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED')),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('UNPAID', 'PARTIALLY_PAID', 'PAID', 'REFUNDED')),
    CONSTRAINT chk_currency_length CHECK (CHAR_LENGTH(currency) = 3),
    CONSTRAINT chk_subtotal CHECK (subtotal_amount >= 0),
    CONSTRAINT chk_tax CHECK (tax_amount >= 0),
    CONSTRAINT chk_discount CHECK (discount_amount >= 0),
    CONSTRAINT chk_grand_total CHECK (grand_total >= 0),
    CONSTRAINT chk_totals_math CHECK (grand_total = (subtotal_amount + tax_amount - discount_amount))
);

CREATE TABLE order_items (
    order_item_id UUID NOT NULL,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity_ordered INT NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    item_tax_rate NUMERIC(5, 4) NOT NULL,
    item_discount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    item_subtotal NUMERIC(14, 4) NOT NULL,
    item_tax_total NUMERIC(14, 4) NOT NULL,
    item_grand_total NUMERIC(14, 4) NOT NULL,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT chk_qty_ordered CHECK (quantity_ordered > 0),
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0.0000),
    CONSTRAINT chk_item_tax CHECK (item_tax_rate >= 0.0000 AND item_tax_rate <= 1.0000),
    CONSTRAINT chk_item_discount CHECK (item_discount >= 0.0000),
    CONSTRAINT chk_subtotal_calc CHECK (item_subtotal = (unit_price * quantity_ordered)),
    CONSTRAINT chk_tax_calc CHECK (item_tax_total = ROUND(item_subtotal * item_tax_rate, 4)),
    CONSTRAINT chk_item_grand_calc CHECK (item_grand_total = (item_subtotal + item_tax_total - item_discount))
);

CREATE TABLE shipments (
    shipment_id UUID NOT NULL,
    order_id UUID NOT NULL,
    shipper_name VARCHAR(150) NOT NULL,
    tracking_code VARCHAR(100) NOT NULL,
    shipment_status VARCHAR(50) NOT NULL DEFAULT 'PREPARATION',
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_cost NUMERIC(10, 4) NOT NULL DEFAULT 0.0000,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_shipments PRIMARY KEY (shipment_id),
    CONSTRAINT fk_shipments_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT chk_shipment_status CHECK (shipment_status IN ('PREPARATION', 'IN_TRANSIT', 'OUT_FOR_DELIVERY', 'DELIVERED', 'DELAYED', 'RETURNED')),
    CONSTRAINT chk_shipment_cost CHECK (shipment_cost >= 0.0000)
);

CREATE TABLE shipment_events (
    event_id UUID NOT NULL,
    shipment_id UUID NOT NULL,
    event_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_location VARCHAR(255) NOT NULL,
    event_description TEXT NOT NULL,
    latitude NUMERIC(9, 6),
    longitude NUMERIC(9, 6),
    CONSTRAINT pk_shipment_events PRIMARY KEY (event_id),
    CONSTRAINT fk_events_shipment FOREIGN KEY (shipment_id) REFERENCES shipments (shipment_id),
    CONSTRAINT chk_lat CHECK (latitude IS NULL OR (latitude >= -90.000000 AND latitude <= 90.000000)),
    CONSTRAINT chk_lng CHECK (longitude IS NULL OR (longitude >= -180.000000 AND longitude <= 180.000000))
);

CREATE TABLE audit_logs (
    audit_id UUID NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    row_id UUID NOT NULL,
    action_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100) NOT NULL,
    payload JSONB NOT NULL,
    CONSTRAINT pk_audit_logs PRIMARY KEY (audit_id),
    CONSTRAINT chk_action_type CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE shipments ADD COLUMN internal_routing_notes VARCHAR(500) DEFAULT 'STANDARD_ROUTE';
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, postal_code, country_code, is_active, total_spent, customer_tier)
VALUES
(
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::UUID,
    INITCAP(LOWER('JOHN')),
    INITCAP(LOWER('DOE')),
    LOWER('JOHN.DOE' || '@' || 'ENTERPRISE.COM'),
    '+1-' || '555' || '-' || '0199',
    TRIM(' 90210 '),
    UPPER('USA'),
    TRUE,
    ROUND((1500.7532 * 1.05) - 50.00, 4),
    CASE
        WHEN (1500.7532 * 1.05) - 50.00 > 1000 THEN 'GOLD'
        WHEN (1500.7532 * 1.05) - 50.00 > 500 THEN 'SILVER'
        ELSE 'BRONZE'
    END
),
(
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
    INITCAP(LOWER('jane')),
    INITCAP(LOWER('SMITH')),
    LOWER('JANE.SMITH' || '@' || 'SAAS-STARTUP.CO.UK'),
    '+44-' || '20' || '-' || '7946-0958',
    TRIM(' EC1A 1BB '),
    UPPER('GBR'),
    TRUE,
    ROUND((450.0000 + 120.5000), 4),
    CASE
        WHEN (450.0000 + 120.5000) > 1000 THEN 'GOLD'
        WHEN (450.0000 + 120.5000) > 500 THEN 'SILVER'
        ELSE 'BRONZE'
    END
);

INSERT INTO products (product_id, sku, product_name, description, category, base_price, tax_rate, quantity_in_stock, restock_threshold, is_discontinued, weight_kg)
VALUES
(
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::UUID,
    UPPER('PROD-' || 'COMP' || '-' || '001'),
    'SuperComputer Quantum Pro',
    COALESCE('High performance computing node with liquid cooling', 'N/A'),
    'Hardware',
    ROUND(4999.9900 * 0.90, 4),
    0.0825,
    15 + 5 - 2,
    5,
    FALSE,
    ROUND(12.4500 + 1.2500, 3)
),
(
    'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a'::UUID,
    UPPER('PROD-' || 'SW' || '-' || '102'),
    'CloudSync Enterprise Subscription',
    COALESCE('Annual multi-user license for cloud synchronization software', 'N/A'),
    'Software',
    ROUND(1200.0000, 4),
    0.0000,
    9999,
    100,
    FALSE,
    0.001
);

INSERT INTO orders (order_id, customer_id, order_status, payment_status, subtotal_amount, tax_amount, discount_amount, grand_total, billing_address, shipping_address)
VALUES
(
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b'::UUID,
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::UUID,
    'PROCESSING',
    'PAID',
    4499.9910,
    ROUND(4499.9910 * 0.0825, 4),
    500.0000,
    ROUND(4499.9910 + (4499.9910 * 0.0825) - 500.0000, 4),
    '123 Quantum Way, Silicon Valley, CA 94025, USA',
    '123 Quantum Way, Silicon Valley, CA 94025, USA'
);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity_ordered, unit_price, item_tax_rate, item_discount, item_subtotal, item_tax_total, item_grand_total)
VALUES
(
    'f6a7b8c9-d0e1-2f3a-4b5c-6d7e8f9a0b1c'::UUID,
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b'::UUID,
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::UUID,
    1,
    4499.9910,
    0.0825,
    500.0000,
    4499.9910,
    ROUND(4499.9910 * 0.0825, 4),
    ROUND(4499.9910 + (4499.9910 * 0.0825) - 500.0000, 4)
);

UPDATE customers
SET customer_tier = CASE
    WHEN total_spent >= 1500.00 THEN 'PLATINUM'
    WHEN total_spent >= 1000.00 THEN 'GOLD'
    WHEN total_spent >= 500.00 THEN 'SILVER'
    ELSE 'BRONZE'
END,
updated_at = CURRENT_TIMESTAMP
WHERE customer_id IN (
    SELECT customer_id FROM customers WHERE is_active = TRUE
);

INSERT INTO shipments (shipment_id, order_id, shipper_name, tracking_code, shipment_status, estimated_delivery, shipment_cost, internal_routing_notes)
VALUES
(
    '7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d'::UUID,
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b'::UUID,
    'Global Express Logistics',
    'TRK-' || UPPER('ge') || '-' || '987654321',
    'IN_TRANSIT',
    CURRENT_TIMESTAMP + INTERVAL '3 days',
    ROUND(45.5000 * 1.10, 4),
    'PRIORITY_AIR_FREIGHT'
);

INSERT INTO shipment_events (event_id, shipment_id, event_time, event_location, event_description, latitude, longitude)
VALUES
(
    '8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e'::UUID,
    '7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d'::UUID,
    CURRENT_TIMESTAMP,
    'San Francisco Sorting Facility, CA',
    'Package has departed from the sorting facility and is currently in transit to destination.',
    37.774929,
    -122.419416
);

INSERT INTO audit_logs (audit_id, target_table, action_type, row_id, action_timestamp, performed_by, payload, severity_level)
VALUES
(
    '9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f'::UUID,
    'customers',
    'INSERT',
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::UUID,
    CURRENT_TIMESTAMP,
    'migration_runner',
    '{"event": "migration_seed_customer", "status": "success", "triggered_by": "system_admin"}'::jsonb,
    'HIGH'
);

REVOKE ALL ON TABLE customers FROM app_reader, app_writer;
REVOKE ALL ON TABLE products FROM app_reader, app_writer;
REVOKE ALL ON TABLE orders FROM app_reader, app_writer;
REVOKE ALL ON TABLE order_items FROM app_reader, app_writer;
REVOKE ALL ON TABLE shipments FROM app_reader, app_writer;
REVOKE ALL ON TABLE shipment_events FROM app_reader, app_writer;
REVOKE ALL ON TABLE audit_logs FROM app_reader, app_writer;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE shipment_events TO app_reader;
GRANT SELECT ON TABLE audit_logs TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_events TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_writer;