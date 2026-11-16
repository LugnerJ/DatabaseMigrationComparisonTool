DROP VIEW IF EXISTS order_summary_view;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_code VARCHAR(40) NOT NULL UNIQUE,
    category_name VARCHAR(120) NOT NULL,
    parent_category_id BIGINT REFERENCES categories (category_id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_uuid UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(32),
    loyalty_tier VARCHAR(16) NOT NULL DEFAULT 'bronze' CHECK (loyalty_tier IN ('bronze', 'silver', 'gold', 'platinum')),
    credit_balance NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (credit_balance >= 0),
    profile_metadata JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories (category_id) ON DELETE CASCADE,
    sku_code VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_uuid UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers (customer_id) ON DELETE CASCADE,
    order_status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (order_status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    order_total NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (order_total >= 0),
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMPTZ,
    CONSTRAINT chk_orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products (product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    item_total NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (item_total >= 0),
    CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id)
);
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(64) NOT NULL,
    entity_key BIGINT NOT NULL,
    action_type VARCHAR(16) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    performed_by VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    change_payload JSONB,
    performed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE products ADD COLUMN IF NOT EXISTS discontinued_at TIMESTAMPTZ;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code CHAR(3) NOT NULL DEFAULT 'EUR';
ALTER TABLE orders ADD COLUMN IF NOT EXISTS notes TEXT;
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_active_name ON products (is_active, product_name);
CREATE INDEX idx_customers_tier ON customers (loyalty_tier);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_status ON orders (order_status);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_audit_log_entity ON audit_log (entity_name, entity_key);
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON categories, customers, products, orders, order_items, audit_log TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customers, orders, order_items TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT USAGE ON SEQUENCE categories_category_id_seq, customers_customer_id_seq, products_product_id_seq, orders_order_id_seq, order_items_order_item_id_seq, audit_log_audit_id_seq TO app_writer;
CREATE VIEW order_summary_view AS
SELECT
    o.order_id,
    c.full_name AS customer_name,
    o.order_status,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS computed_total,
    o.placed_at
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.full_name, o.order_status, o.placed_at;
GRANT SELECT ON order_summary_view TO app_reader;
INSERT INTO categories (category_code, category_name) VALUES ('ELEC', 'Electronics'), ('BOOK', 'Books'), ('HOME', 'Home and Garden');
INSERT INTO categories (category_code, category_name, parent_category_id) VALUES ('AUDIO', 'Audio Devices', (SELECT category_id FROM categories WHERE category_code = 'ELEC'));
INSERT INTO customers (full_name, email_address, phone_number, loyalty_tier, credit_balance, profile_metadata) VALUES ('Alice Mercer', 'alice.mercer@example.com', '+49-30-1234567', 'gold', 150.00, '{"preferred_channel": "email"}'::JSONB), ('Bruno Keller', 'bruno.keller@example.com', '+49-89-7654321', 'silver', 20.50, '{"preferred_channel": "phone"}'::JSONB);
INSERT INTO products (category_id, sku_code, product_name, unit_price, stock_quantity) VALUES ((SELECT category_id FROM categories WHERE category_code = 'AUDIO'), 'SKU-HP-001', 'Wireless Headphones', 129.99, 40), ((SELECT category_id FROM categories WHERE category_code = 'BOOK'), 'SKU-BK-001', 'Database Design Handbook', 39.90, 120);
INSERT INTO orders (customer_id, order_status, order_total, notes) VALUES ((SELECT customer_id FROM customers WHERE email_address = 'alice.mercer@example.com'), 'paid', 169.89, 'Gift wrapping requested');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, item_total) VALUES ((SELECT order_id FROM orders ORDER BY order_id DESC LIMIT 1), (SELECT product_id FROM products WHERE sku_code = 'SKU-HP-001'), 1, 129.99, 129.99), ((SELECT order_id FROM orders ORDER BY order_id DESC LIMIT 1), (SELECT product_id FROM products WHERE sku_code = 'SKU-BK-001'), 1, 39.90, 39.90);
INSERT INTO audit_log (entity_name, entity_key, action_type, change_payload) VALUES ('customers', (SELECT customer_id FROM customers WHERE email_address = 'alice.mercer@example.com'), 'INSERT', '{"source": "migration"}'::JSONB), ('orders', (SELECT order_id FROM orders ORDER BY order_id DESC LIMIT 1), 'INSERT', '{"source": "migration"}'::JSONB);