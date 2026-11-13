DROP VIEW IF EXISTS v_order_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
customer_id BIGSERIAL PRIMARY KEY,
email VARCHAR(255) NOT NULL UNIQUE,
full_name VARCHAR(150) NOT NULL,
phone VARCHAR(30),
is_active BOOLEAN NOT NULL DEFAULT TRUE,
created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
CONSTRAINT chk_customers_email CHECK (email LIKE '%@%')
);
CREATE TABLE addresses (
address_id BIGSERIAL PRIMARY KEY,
customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
address_type VARCHAR(20) NOT NULL DEFAULT 'shipping',
street VARCHAR(200) NOT NULL,
city VARCHAR(100) NOT NULL,
postal_code VARCHAR(20) NOT NULL,
country_code CHAR(2) NOT NULL,
is_default BOOLEAN NOT NULL DEFAULT FALSE,
CONSTRAINT chk_addresses_type CHECK (address_type IN ('shipping', 'billing')),
CONSTRAINT chk_addresses_country CHECK (country_code ~ '^[A-Z]{2}$')
);
CREATE TABLE categories (
category_id BIGSERIAL PRIMARY KEY,
parent_id BIGINT REFERENCES categories(category_id) ON DELETE RESTRICT,
category_name VARCHAR(120) NOT NULL,
slug VARCHAR(140) NOT NULL UNIQUE
);
CREATE TABLE products (
product_id BIGSERIAL PRIMARY KEY,
category_id BIGINT NOT NULL REFERENCES categories(category_id) ON DELETE RESTRICT,
sku VARCHAR(64) NOT NULL UNIQUE,
product_name VARCHAR(200) NOT NULL,
description TEXT,
unit_price NUMERIC(12,2) NOT NULL,
stock_quantity INTEGER NOT NULL DEFAULT 0,
is_published BOOLEAN NOT NULL DEFAULT FALSE,
created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
CONSTRAINT chk_products_price CHECK (unit_price >= 0),
CONSTRAINT chk_products_stock CHECK (stock_quantity >= 0)
);
CREATE TABLE orders (
order_id BIGSERIAL PRIMARY KEY,
customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
shipping_address_id BIGINT REFERENCES addresses(address_id) ON DELETE RESTRICT,
order_status VARCHAR(20) NOT NULL DEFAULT 'pending',
total_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
CONSTRAINT chk_orders_status CHECK (order_status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
CONSTRAINT chk_orders_total CHECK (total_amount >= 0)
);
CREATE TABLE order_items (
order_item_id BIGSERIAL PRIMARY KEY,
order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
quantity INTEGER NOT NULL,
unit_price NUMERIC(12,2) NOT NULL,
line_total NUMERIC(12,2) NOT NULL,
CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id),
CONSTRAINT chk_order_items_qty CHECK (quantity > 0),
CONSTRAINT chk_order_items_line CHECK (line_total = quantity * unit_price)
);
CREATE TABLE audit_log (
audit_id BIGSERIAL PRIMARY KEY,
table_name VARCHAR(63) NOT NULL,
record_key TEXT NOT NULL,
action_type VARCHAR(10) NOT NULL,
performed_by VARCHAR(63) NOT NULL DEFAULT current_user,
performed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
CONSTRAINT chk_audit_action CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_addresses_customer ON addresses(customer_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id, placed_at DESC);
CREATE INDEX idx_orders_open_status ON orders(order_status) WHERE order_status <> 'delivered';
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_table_time ON audit_log(table_name, performed_at DESC);
CREATE VIEW v_order_summary AS
SELECT
o.order_id,
c.full_name,
o.order_status,
o.total_amount,
o.currency_code,
o.placed_at,
COUNT(oi.order_item_id) AS item_count,
COALESCE(SUM(oi.quantity), 0) AS total_units
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.full_name, o.order_status, o.total_amount, o.currency_code, o.placed_at;
GRANT SELECT ON customers, addresses, categories, products, orders, order_items, audit_log TO app_writer;
GRANT INSERT, UPDATE, DELETE ON customers, addresses, categories, products, orders, order_items TO app_writer;
GRANT INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq, addresses_address_id_seq, categories_category_id_seq, products_product_id_seq, orders_order_id_seq, order_items_order_item_id_seq, audit_log_audit_id_seq TO app_writer;
GRANT SELECT ON v_order_summary TO app_reader;
GRANT SELECT ON categories, products TO app_reader;