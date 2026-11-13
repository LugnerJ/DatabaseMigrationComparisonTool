DROP VIEW IF EXISTS order_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_log;
DROP ROLE IF EXISTS shop_reader;
DROP ROLE IF EXISTS shop_writer;
CREATE ROLE shop_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE shop_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    id bigserial PRIMARY KEY,
    name varchar(100) NOT NULL UNIQUE,
    parent_id bigint REFERENCES categories (id),
    description text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT chk_categories_not_self_parent CHECK (parent_id IS NULL OR parent_id <> id)
);
CREATE TABLE customers (
    id bigserial PRIMARY KEY,
    email varchar(255) NOT NULL UNIQUE,
    full_name varchar(200) NOT NULL,
    phone varchar(32),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE products (
    id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES categories (id),
    sku varchar(64) NOT NULL UNIQUE,
    name varchar(200) NOT NULL,
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_qty integer NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE tags (
    id bigserial PRIMARY KEY,
    label varchar(50) NOT NULL UNIQUE
);
CREATE TABLE product_tags (
    product_id bigint NOT NULL REFERENCES products (id) ON DELETE CASCADE,
    tag_id bigint NOT NULL REFERENCES tags (id) ON DELETE CASCADE,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (product_id, tag_id)
);
CREATE TABLE orders (
    id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers (id),
    status varchar(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'cancelled')),
    total_amount numeric(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    placed_at timestamptz NOT NULL DEFAULT now(),
    shipped_at timestamptz,
    CONSTRAINT chk_orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE order_items (
    id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products (id),
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total numeric(14,2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id)
);
CREATE TABLE audit_log (
    id bigserial PRIMARY KEY,
    table_name text NOT NULL,
    record_id bigint NOT NULL,
    action varchar(10) NOT NULL,
    changed_at timestamptz NOT NULL DEFAULT now(),
    payload jsonb
);
ALTER TABLE orders ADD COLUMN coupon_code varchar(40);
ALTER TABLE orders ADD COLUMN currency_code char(3) NOT NULL DEFAULT 'EUR';
ALTER TABLE customers ADD COLUMN loyalty_points integer NOT NULL DEFAULT 0;
ALTER TABLE customers ADD CONSTRAINT uq_customers_phone UNIQUE (phone);
ALTER TABLE products ADD COLUMN weight_grams numeric(10,2);
ALTER TABLE products ADD COLUMN discontinued boolean NOT NULL DEFAULT false;
CREATE INDEX idx_categories_parent ON categories (parent_id);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_attributes ON products USING gin (attributes);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_product_tags_tag ON product_tags (tag_id);
CREATE INDEX idx_audit_table_record ON audit_log (table_name, record_id);
INSERT INTO categories (name, description) VALUES ('Electronics', 'Electronic devices and accessories');
INSERT INTO categories (name, parent_id, description) SELECT 'Peripherals', id, 'Input and output devices' FROM categories WHERE name = 'Electronics';
INSERT INTO customers (email, full_name, phone) VALUES ('alice@example.com', 'Alice Mueller', '+49151000001');
INSERT INTO customers (email, full_name, phone) VALUES ('bob@example.com', 'Bob Schneider', '+49151000002');
INSERT INTO products (category_id, sku, name, unit_price, stock_qty, attributes) SELECT id, 'SKU-1001', 'Wireless Mouse', 24.90, 150, '{"color": "black", "connectivity": "bluetooth"}'::jsonb FROM categories WHERE name = 'Peripherals';
INSERT INTO products (category_id, sku, name, unit_price, stock_qty, attributes) SELECT id, 'SKU-1002', 'Mechanical Keyboard', 89.00, 75, '{"color": "white", "layout": "DE"}'::jsonb FROM categories WHERE name = 'Peripherals';
INSERT INTO tags (label) VALUES ('bestseller'), ('wireless'), ('office');
INSERT INTO product_tags (product_id, tag_id) SELECT p.id, t.id FROM products p JOIN tags t ON t.label IN ('bestseller', 'wireless') WHERE p.sku = 'SKU-1001';
INSERT INTO orders (customer_id, status, total_amount, coupon_code) SELECT id, 'paid', 113.90, 'WELCOME10' FROM customers WHERE email = 'alice@example.com';
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) SELECT o.id, p.id, 1, 24.90, 24.90 FROM orders o, products p WHERE p.sku = 'SKU-1001';
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) SELECT o.id, p.id, 1, 89.00, 89.00 FROM orders o, products p WHERE p.sku = 'SKU-1002';
CREATE VIEW order_summary AS SELECT o.id AS order_id, c.email AS customer_email, o.status, o.total_amount, o.currency_code, COUNT(oi.id) AS item_count, COALESCE(SUM(oi.quantity), 0) AS unit_count FROM orders o JOIN customers c ON c.id = o.customer_id LEFT JOIN order_items oi ON oi.order_id = o.id GROUP BY o.id, c.email, o.status, o.total_amount, o.currency_code;
GRANT SELECT ON categories, customers, products, tags, product_tags, orders, order_items, order_summary TO shop_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, customers, products, tags, product_tags, orders, order_items TO shop_writer;
GRANT INSERT, SELECT ON audit_log TO shop_writer;
GRANT SELECT ON audit_log TO shop_reader;
GRANT SELECT ON order_summary TO shop_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO shop_writer;