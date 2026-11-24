DROP VIEW IF EXISTS inventory.v_order_summary;
DROP TABLE IF EXISTS inventory.order_items;
DROP TABLE IF EXISTS inventory.orders;
DROP TABLE IF EXISTS inventory.products;
DROP TABLE IF EXISTS inventory.categories;
DROP TABLE IF EXISTS inventory.customers;
DROP TABLE IF EXISTS inventory.audit_log;
DROP ROLE IF EXISTS inv_service;
DROP ROLE IF EXISTS inv_writer;
DROP ROLE IF EXISTS inv_reader;
CREATE SCHEMA IF NOT EXISTS inventory;
CREATE TABLE inventory.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    phone TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT customers_email_format_chk CHECK (email LIKE '%@%.%')
);
CREATE TABLE inventory.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES inventory.categories (category_id) ON DELETE CASCADE,
    category_name TEXT NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE inventory.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES inventory.categories (category_id) ON DELETE RESTRICT,
    sku VARCHAR(40) NOT NULL UNIQUE,
    product_name TEXT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_qty INTEGER NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE inventory.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES inventory.customers (customer_id) ON DELETE RESTRICT,
    order_status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (order_status IN ('pending', 'paid', 'shipped', 'cancelled')),
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0)
);
CREATE TABLE inventory.order_items (
    order_id BIGINT NOT NULL REFERENCES inventory.orders (order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES inventory.products (product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);
CREATE TABLE inventory.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    operation VARCHAR(10) NOT NULL,
    row_key TEXT,
    payload JSONB,
    logged_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_categories_parent ON inventory.categories (parent_id);
CREATE INDEX idx_products_category ON inventory.products (category_id);
CREATE INDEX idx_products_attributes ON inventory.products USING GIN (attributes);
CREATE INDEX idx_orders_customer ON inventory.orders (customer_id);
CREATE INDEX idx_orders_placed_at ON inventory.orders (placed_at);
CREATE INDEX idx_order_items_product ON inventory.order_items (product_id);
CREATE INDEX idx_audit_log_table_time ON inventory.audit_log (table_name, logged_at);
INSERT INTO inventory.customers (email, full_name, phone) VALUES
('ada@example.com', 'Ada Lovelace', '+44 20 7946 0001'),
('alan@example.com', 'Alan Turing', '+44 20 7946 0002'),
('grace@example.com', 'Grace Hopper', '+1 555 0100'),
('linus@example.com', 'Linus Torvalds', '+1 555 0101');
INSERT INTO inventory.categories (parent_id, category_name, description) VALUES
(NULL, 'Electronics', 'Electronic devices and accessories'),
(NULL, 'Office', 'Office supplies and stationery');
INSERT INTO inventory.categories (parent_id, category_name, description) VALUES
((SELECT c.category_id FROM inventory.categories c WHERE c.category_name = 'Electronics'), 'Computers', 'Laptops and desktop systems'),
((SELECT c.category_id FROM inventory.categories c WHERE c.category_name = 'Electronics'), 'Audio', 'Headphones and speakers');
INSERT INTO inventory.products (category_id, sku, product_name, unit_price, stock_qty, attributes) VALUES
((SELECT c.category_id FROM inventory.categories c WHERE c.category_name = 'Computers'), 'LAP-1000', 'Pro Laptop 14', 1299.99, 25, '{"color": "silver", "ram_gb": 16}'::jsonb),
((SELECT c.category_id FROM inventory.categories c WHERE c.category_name = 'Audio'), 'AUD-2000', 'Noise Cancelling Headphones', 249.50, 80, '{"wireless": true, "battery_h": 30}'::jsonb),
((SELECT c.category_id FROM inventory.categories c WHERE c.category_name = 'Office'), 'OFF-3000', 'Ergonomic Chair', 399.00, 12, '{"max_load_kg": 130}'::jsonb);
INSERT INTO inventory.orders (customer_id, order_status, placed_at, total_amount) VALUES
((SELECT c.customer_id FROM inventory.customers c WHERE c.email = 'ada@example.com'), 'paid', now() - INTERVAL '3 days', 2599.98),
((SELECT c.customer_id FROM inventory.customers c WHERE c.email = 'alan@example.com'), 'shipped', now() - INTERVAL '1 day', 249.50),
((SELECT c.customer_id FROM inventory.customers c WHERE c.email = 'grace@example.com'), 'pending', now(), 399.00);
INSERT INTO inventory.order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, p.product_id, 2, p.unit_price
FROM inventory.orders o
JOIN inventory.customers c ON c.customer_id = o.customer_id
JOIN inventory.products p ON p.sku = 'LAP-1000'
WHERE c.email = 'ada@example.com';
INSERT INTO inventory.order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, p.product_id, 1, p.unit_price
FROM inventory.orders o
JOIN inventory.customers c ON c.customer_id = o.customer_id
JOIN inventory.products p ON p.sku = 'AUD-2000'
WHERE c.email = 'alan@example.com';
INSERT INTO inventory.order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, p.product_id, 1, p.unit_price
FROM inventory.orders o
JOIN inventory.customers c ON c.customer_id = o.customer_id
JOIN inventory.products p ON p.sku = 'OFF-3000'
WHERE c.email = 'grace@example.com';
INSERT INTO inventory.audit_log (table_name, operation, row_key, payload) VALUES
('inventory.customers', 'INSERT', 'ada@example.com', '{"source": "migration", "seeded": true}'::jsonb),
('inventory.orders', 'INSERT', 'paid', '{"source": "migration", "seeded": true}'::jsonb),
('inventory.products', 'INSERT', 'LAP-1000', '{"source": "migration", "seeded": true}'::jsonb);
CREATE VIEW inventory.v_order_summary AS
SELECT
    o.order_id,
    c.email AS customer_email,
    o.order_status,
    o.placed_at,
    COUNT(oi.product_id) AS line_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0)::NUMERIC(14,2) AS computed_total
FROM inventory.orders o
JOIN inventory.customers c ON c.customer_id = o.customer_id
LEFT JOIN inventory.order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.email, o.order_status, o.placed_at;
CREATE ROLE inv_reader NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE inv_writer NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE inv_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
GRANT inv_reader TO inv_writer;
GRANT inv_writer TO inv_service;
REVOKE ALL ON inventory.customers FROM PUBLIC;
REVOKE ALL ON inventory.categories FROM PUBLIC;
REVOKE ALL ON inventory.products FROM PUBLIC;
REVOKE ALL ON inventory.orders FROM PUBLIC;
REVOKE ALL ON inventory.order_items FROM PUBLIC;
REVOKE ALL ON inventory.audit_log FROM PUBLIC;
REVOKE ALL ON inventory.v_order_summary FROM PUBLIC;
GRANT USAGE ON SCHEMA inventory TO inv_reader;
GRANT USAGE ON SCHEMA inventory TO inv_writer;
GRANT SELECT ON inventory.customers, inventory.categories, inventory.products, inventory.orders, inventory.order_items, inventory.v_order_summary TO inv_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory.customers, inventory.categories, inventory.products, inventory.orders, inventory.order_items TO inv_writer;
GRANT SELECT, INSERT ON inventory.audit_log TO inv_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory.customers_customer_id_seq, inventory.categories_category_id_seq, inventory.products_product_id_seq, inventory.orders_order_id_seq, inventory.audit_log_audit_id_seq TO inv_writer;