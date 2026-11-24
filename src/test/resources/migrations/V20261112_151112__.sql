DROP VIEW IF EXISTS customer_order_summary;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS report_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly_group;
DROP ROLE IF EXISTS app_readwrite_group;
CREATE ROLE app_readonly_group NOLOGIN;
CREATE ROLE app_readwrite_group NOLOGIN;
CREATE ROLE report_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 10 IN ROLE app_readonly_group;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 20 IN ROLE app_readwrite_group;
CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    phone VARCHAR(32),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT customers_email_format CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_name_not_blank CHECK (length(btrim(full_name)) > 0)
);
CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES categories (id),
    name VARCHAR(120) NOT NULL,
    slug VARCHAR(140) NOT NULL UNIQUE,
    description TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT categories_name_unique_per_parent UNIQUE (parent_id, name),
    CONSTRAINT categories_not_self_parent CHECK (parent_id IS NULL OR parent_id <> id)
);
CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories (id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    tags TEXT[] NOT NULL DEFAULT '{}',
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT products_price_non_negative CHECK (unit_price >= 0),
    CONSTRAINT products_stock_non_negative CHECK (stock_quantity >= 0)
);
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (id),
    order_number VARCHAR(40) NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    currency CHAR(3) NOT NULL DEFAULT 'EUR',
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    shipped_at TIMESTAMPTZ,
    CONSTRAINT orders_status_valid CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT orders_total_consistent CHECK (total_amount = subtotal + tax_amount),
    CONSTRAINT orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products (id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL,
    CONSTRAINT order_items_unique_product UNIQUE (order_id, product_id),
    CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_items_line_total_consistent CHECK (line_total = quantity * unit_price)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_id BIGINT NOT NULL,
    action VARCHAR(10) NOT NULL,
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    actor VARCHAR(63) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT audit_log_action_valid CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_categories_parent ON categories (parent_id);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_tags ON products USING GIN (tags);
CREATE INDEX idx_products_attributes ON products USING GIN (attributes jsonb_path_ops);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_open_status ON orders (status) WHERE status <> 'delivered';
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_audit_log_table_record ON audit_log (table_name, record_id);
COMMENT ON TABLE customers IS 'Registered customers of the shop';
COMMENT ON TABLE categories IS 'Hierarchical product categories';
COMMENT ON TABLE products IS 'Sellable products with stock and attributes';
COMMENT ON TABLE orders IS 'Customer orders with monetary totals';
COMMENT ON TABLE order_items IS 'Line items belonging to an order';
COMMENT ON TABLE audit_log IS 'Generic change log for auditing';
ALTER TABLE customers ADD COLUMN loyalty_tier VARCHAR(20) NOT NULL DEFAULT 'bronze';
ALTER TABLE products ADD COLUMN weight_grams INTEGER;
ALTER TABLE orders ADD COLUMN payment_reference VARCHAR(80);
INSERT INTO categories (id, parent_id, name, slug, description, sort_order) VALUES
    (1, NULL, 'Electronics', 'electronics', 'Consumer electronics', 1),
    (2, 1, 'Laptops', 'laptops', 'Portable computers', 1),
    (3, NULL, 'Books', 'books', 'Printed and digital books', 2),
    (4, 1, 'Accessories', 'accessories', 'Peripherals and adapters', 2);
INSERT INTO products (id, category_id, sku, name, description, unit_price, stock_quantity, tags, attributes, weight_grams) VALUES
    (1, 2, 'LAP-100', 'Ultrabook 14', 'Lightweight 14 inch laptop', 899.00, 15, '{portable,work}', '{"ram_gb": 16}', 1300),
    (2, 4, 'ACC-200', 'USB-C Hub 7in1', 'Seven port USB-C hub', 49.99, 120, '{accessory}', '{"ports": 7}', 120),
    (3, 3, 'BK-300', 'Database Internals', 'Deep dive into storage engines', 54.50, 40, '{tech,database}', '{"pages": 376}', 650);
INSERT INTO customers (id, email, full_name, phone, is_active, loyalty_tier) VALUES
    (1, 'anna.schmidt@example.com', 'Anna Schmidt', '+49 30 1234567', TRUE, 'gold'),
    (2, 'ben.weber@example.com', 'Ben Weber', NULL, TRUE, 'bronze');
INSERT INTO orders (id, customer_id, order_number, status, currency, subtotal, tax_amount, total_amount, placed_at, shipped_at, payment_reference) VALUES
    (1, 1, 'ORD-2026-0001', 'paid', 'EUR', 99.98, 19.00, 118.98, '2026-10-01 10:00:00+00', NULL, 'PAY-88421'),
    (2, 2, 'ORD-2026-0002', 'shipped', 'EUR', 54.50, 10.36, 64.86, '2026-10-05 09:30:00+00', '2026-10-06 08:00:00+00', 'PAY-88457');
INSERT INTO order_items (id, order_id, product_id, quantity, unit_price, line_total) VALUES
    (1, 1, 2, 2, 49.99, 99.98),
    (2, 2, 3, 1, 54.50, 54.50);
INSERT INTO audit_log (id, table_name, record_id, action, payload) VALUES
    (1, 'orders', 1, 'INSERT', '{"status": "pending"}'),
    (2, 'orders', 1, 'UPDATE', '{"status": "paid"}'),
    (3, 'orders', 2, 'UPDATE', '{"status": "shipped"}');
SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories));
SELECT setval('products_id_seq', (SELECT MAX(id) FROM products));
SELECT setval('customers_id_seq', (SELECT MAX(id) FROM customers));
SELECT setval('orders_id_seq', (SELECT MAX(id) FROM orders));
SELECT setval('order_items_id_seq', (SELECT MAX(id) FROM order_items));
SELECT setval('audit_log_id_seq', (SELECT MAX(id) FROM audit_log));
CREATE VIEW customer_order_summary AS
SELECT c.id AS customer_id,
       c.email,
       c.loyalty_tier,
       COUNT(o.id) AS order_count,
       COALESCE(SUM(o.total_amount), 0) AS lifetime_value,
       MAX(o.placed_at) AS last_order_at
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.email, c.loyalty_tier;
GRANT SELECT ON customers, categories, products, orders, order_items, audit_log, customer_order_summary TO app_readonly_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, categories, products, orders, order_items TO app_readwrite_group;
GRANT SELECT, INSERT ON audit_log TO app_readwrite_group;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq, categories_id_seq, products_id_seq, orders_id_seq, order_items_id_seq, audit_log_id_seq TO app_readwrite_group;