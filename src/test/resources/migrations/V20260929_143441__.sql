CREATE OR REPLACE FUNCTION public.make_empty_user(username text) RETURNS void AS $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = username) THEN
        EXECUTE format('CREATE USER %I WITH PASSWORD %L', username, 'iAmAHighlySecure!Password!1');
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.make_empty_user('app_read_write_user');
SELECT public.make_empty_user('app_readonly_user');

DROP FUNCTION IF EXISTS public.make_empty_user(text);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_read_write_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_read_write_user;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_read_write_user;
DROP USER IF EXISTS app_read_write_user;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_readonly_user;
DROP USER IF EXISTS app_readonly_user;

CREATE USER app_read_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSONB
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    contact_email VARCHAR(255),
    address TEXT,
    country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    supplier_id BIGINT REFERENCES suppliers(supplier_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    warehouse_location VARCHAR(100),
    quantity_available INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    last_restocked TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    ordered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    tracking_number VARCHAR(100) UNIQUE,
    carrier VARCHAR(100),
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) DEFAULT 'PREPARING'
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id BIGINT,
    old_state JSONB,
    new_state JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE inventory ADD COLUMN min_reorder_level INTEGER DEFAULT 10;

INSERT INTO customers (first_name, last_name, email, phone, metadata, loyalty_points) VALUES
('Alexander', 'Hamilton', 'a.hamilton@treasury.gov', '+117761789', '{"type": "government", "tier": "premium"}'::jsonb, 500),
('Thomas', 'Jefferson', 't.jefferson@monticello.org', '+117761801', '{"type": "individual", "tier": "standard"}'::jsonb, 250),
('Benjamin', 'Franklin', 'b.franklin@postoffice.com', '+117761706', '{"type": "diplomat", "tier": "premium"}'::jsonb, 1000),
('George', 'Washington', 'g.washington@mtvernon.co', NULL, '{"type": "military", "tier": "ultimate"}'::jsonb, 1500),
('John', 'Adams', 'j.adams@whitehouse.gov', '+117761797', '{"type": "individual", "tier": "standard"}'::jsonb, 120);

INSERT INTO suppliers (company_name, contact_name, contact_email, address, country, is_active) VALUES
('Global Logistics Corp', 'Arthur Pendelton', 'arthur@globallogistics.com', '100 Shipping Lane, Dover, DE', 'USA', TRUE),
('Pacific Tech Distributors', 'Mei Ling', 'mei.ling@pacifictech.cn', '88 Sakura Boulevard, Shanghai', 'China', TRUE),
('EuroParts GmbH', 'Hans Schmidt', 'h.schmidt@europarts.de', '12 Industrialstrasse, Stuttgart', 'Germany', TRUE),
('Andean Coffee & Goods', 'Sofia Gomez', 'sofia.gomez@andeancoop.co', '45 Carrera 10, Bogota', 'Colombia', TRUE);

INSERT INTO products (supplier_id, sku, name, description, price, weight_kg, is_discontinued) VALUES
(1, 'LOG-BOX-001', 'Heavy Duty Shipping Container', 'Reinforced steel transport container with dual locking mechanism', 299.99, 45.500, FALSE),
(1, 'LOG-PAL-002', 'Industrial Wooden Pallet', 'Standardized heat-treated pine pallet for heavy cargo loads', 45.50, 15.000, FALSE),
(2, 'TEC-CHIP-99', 'Microcontroller Unit V2', 'Next-gen low power consumer electronics processing unit', 12.50, 0.005, FALSE),
(2, 'TEC-WIRE-05', 'Fiber Optic Cable 50m', 'High-speed data transfer cable with protective shielding', 89.90, 1.200, FALSE),
(3, 'EUR-GEAR-42', 'Precision Steel Gearbox', 'High-torque industrial mechanical transmission gear system', 1250.00, 8.750, FALSE),
(4, 'AND-COF-001', 'Premium Arabica Coffee Beans 1kg', 'Organic medium roast single-origin whole bean coffee', 24.99, 1.000, FALSE);

INSERT INTO inventory (product_id, warehouse_location, quantity_available, quantity_reserved, min_reorder_level) VALUES
(1, 'WH-A-ROW1-SEC2', 150, 10, 20),
(2, 'WH-A-ROW1-SEC5', 500, 45, 50),
(3, 'WH-B-ROW3-SEC1', 10000, 1200, 1000),
(4, 'WH-B-ROW4-SEC2', 350, 15, 30),
(5, 'WH-C-ROW2-SEC9', 40, 2, 5),
(6, 'WH-D-ROW1-SEC1', 1200, 150, 100);

INSERT INTO orders (customer_id, order_status, total_amount, tax_amount, shipping_amount, shipping_address, billing_address, internal_notes) VALUES
(1, 'COMPLETED', 345.49, 25.50, 20.00, '1600 Pennsylvania Ave, Washington, DC', '1600 Pennsylvania Ave, Washington, DC', 'First presidential delivery'),
(2, 'PENDING', 24.99, 2.00, 5.00, '931 Monticello Loop, Charlottesville, VA', '931 Monticello Loop, Charlottesville, VA', 'Handle with care'),
(3, 'PROCESSING', 1339.90, 100.00, 50.00, '362 Market St, Philadelphia, PA', '362 Market St, Philadelphia, PA', 'Fragile items included'),
(4, 'SHIPPED', 1685.48, 120.00, 65.00, '3200 Mount Vernon Hwy, Mount Vernon, VA', '3200 Mount Vernon Hwy, Mount Vernon, VA', 'Bulk order dispatch');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 1, 299.99, 0.00),
(1, 2, 1, 45.50, 0.00),
(2, 6, 1, 24.99, 0.00),
(3, 4, 1, 89.90, 0.00),
(3, 5, 1, 1250.00, 0.00),
(4, 1, 5, 299.99, 50.00),
(4, 6, 10, 24.99, 14.42);

INSERT INTO shipments (order_id, tracking_number, carrier, estimated_delivery, actual_delivery, shipment_status) VALUES
(1, 'TRK-USPS-887123', 'USPS', CURRENT_TIMESTAMP - INTERVAL '2 DAYS', CURRENT_TIMESTAMP - INTERVAL '1 DAY', 'DELIVERED'),
(3, 'TRK-FEDEX-992122', 'FedEx', CURRENT_TIMESTAMP + INTERVAL '3 DAYS', NULL, 'IN_TRANSIT'),
(4, 'TRK-DHL-001292', 'DHL', CURRENT_TIMESTAMP + INTERVAL '1 DAY', NULL, 'DEPARTED_FACILITY');

WITH calculated_orders AS (
    SELECT
        oi.order_id,
        SUM((oi.quantity * oi.unit_price) - oi.discount_amount) AS calc_subtotal,
        ROUND(SUM((oi.quantity * oi.unit_price) - oi.discount_amount) * 0.0825, 2) AS calc_tax,
        CASE
            WHEN SUM((oi.quantity * oi.unit_price) - oi.discount_amount) > 1000.00 THEN 0.00
            WHEN SUM((oi.quantity * oi.unit_price) - oi.discount_amount) > 500.00 THEN 15.00
            ELSE 25.00
        END AS calc_shipping
    FROM order_items oi
    GROUP BY oi.order_id
)
UPDATE orders o
SET
    total_amount = co.calc_subtotal + co.calc_tax + co.calc_shipping,
    tax_amount = co.calc_tax,
    shipping_amount = co.calc_shipping
FROM calculated_orders co
WHERE o.order_id = co.order_id;

INSERT INTO audit_logs (table_name, operation_type, record_id, old_state, new_state)
SELECT
    'customers' AS table_name,
    'MIGRATION_AUDIT' AS operation_type,
    c.customer_id AS record_id,
    ('{"loyalty_points_before": ' || c.loyalty_points || '}')::jsonb AS old_state,
    ('{' ||
        '"full_name": "' || c.first_name || ' ' || c.last_name || '", ' ||
        '"total_expenditure": ' || COALESCE(SUM(o.total_amount), 0.00) || ', ' ||
        '"orders_submitted": ' || COUNT(o.order_id) || ', ' ||
        '"calculated_tier": "' || (CASE WHEN c.loyalty_points >= 1000 THEN 'PLATINUM' WHEN c.loyalty_points >= 500 THEN 'GOLD' ELSE 'SILVER' END) || '"' ||
     '}')::jsonb AS new_state
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.loyalty_points;

GRANT USAGE ON SCHEMA public TO app_read_write_user;
GRANT USAGE ON SCHEMA public TO app_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_read_write_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_read_write_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly_user;