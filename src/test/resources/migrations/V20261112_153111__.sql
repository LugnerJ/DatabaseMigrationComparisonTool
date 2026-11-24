DROP VIEW IF EXISTS customer_order_summary;
DROP INDEX IF EXISTS idx_audit_table_record;
DROP INDEX IF EXISTS idx_products_category;
DROP INDEX IF EXISTS idx_order_items_product;
DROP INDEX IF EXISTS idx_orders_customer_placed;
DROP INDEX IF EXISTS idx_customers_metadata;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TYPE IF EXISTS order_status;
DROP TYPE IF EXISTS customer_tier;
DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_service_user;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
CREATE TYPE customer_tier AS ENUM ('bronze', 'silver', 'gold', 'platinum');
CREATE TYPE order_status AS ENUM ('pending', 'paid', 'shipped', 'delivered', 'cancelled');
CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    email varchar(255) NOT NULL UNIQUE,
    full_name varchar(200) NOT NULL,
    tier customer_tier NOT NULL DEFAULT 'bronze',
    loyalty_points integer NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customers_email_format CHECK (email LIKE '%@%.%')
);
CREATE TABLE categories (
    category_id bigserial PRIMARY KEY,
    parent_id bigint REFERENCES categories (category_id) ON DELETE CASCADE,
    name varchar(120) NOT NULL,
    slug varchar(140) NOT NULL UNIQUE,
    CONSTRAINT categories_not_self_parent CHECK (parent_id IS NULL OR parent_id <> category_id)
);
CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES categories (category_id) ON DELETE CASCADE,
    sku varchar(64) NOT NULL UNIQUE,
    name varchar(200) NOT NULL,
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers (customer_id) ON DELETE CASCADE,
    status order_status NOT NULL DEFAULT 'pending',
    total_amount numeric(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    placed_at timestamptz NOT NULL DEFAULT now(),
    shipped_at timestamptz,
    CONSTRAINT orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products (product_id),
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total numeric(14,2) NOT NULL,
    CONSTRAINT order_items_line_total_valid CHECK (line_total = quantity * unit_price),
    CONSTRAINT order_items_unique_product UNIQUE (order_id, product_id)
);
CREATE TABLE audit_log (
    audit_id bigserial PRIMARY KEY,
    table_name varchar(63) NOT NULL,
    record_id bigint NOT NULL,
    action varchar(10) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by varchar(63) NOT NULL DEFAULT current_user,
    changed_at timestamptz NOT NULL DEFAULT now(),
    payload jsonb NOT NULL DEFAULT '{}'::jsonb
);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_products_category ON products (category_id) WHERE is_active = true;
CREATE INDEX idx_audit_table_record ON audit_log (table_name, record_id, changed_at DESC);
CREATE INDEX idx_customers_metadata ON customers USING GIN (metadata);
COMMENT ON TABLE customers IS 'Registered customers with loyalty tier and free-form metadata';
COMMENT ON TABLE categories IS 'Hierarchical product categories';
COMMENT ON TABLE products IS 'Sellable products with stock levels';
COMMENT ON TABLE orders IS 'Customer orders and their lifecycle status';
COMMENT ON TABLE order_items IS 'Line items belonging to an order';
COMMENT ON TABLE audit_log IS 'Generic change log for auditing data modifications';
CREATE VIEW customer_order_summary AS
SELECT c.customer_id,
       c.email,
       c.tier,
       COUNT(o.order_id) AS order_count,
       COALESCE(SUM(o.total_amount), 0) AS lifetime_value,
       MAX(o.placed_at) AS last_order_at
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.email, c.tier;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_service_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readwrite;
CREATE ROLE app_reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly;
GRANT SELECT ON customers, categories, products, orders, order_items, audit_log, customer_order_summary TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, categories, products, orders, order_items TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;
GRANT SELECT ON customer_order_summary TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;