DROP VIEW IF EXISTS shop.product_catalog_v;
DROP TABLE IF EXISTS shop.audit_log;
DROP TABLE IF EXISTS shop.order_items;
DROP TABLE IF EXISTS shop.orders;
DROP TABLE IF EXISTS shop.products;
DROP TABLE IF EXISTS shop.customers;
DROP TABLE IF EXISTS shop.categories;
DROP SCHEMA IF EXISTS shop;
DROP ROLE IF EXISTS shop_app;
DROP ROLE IF EXISTS shop_readwrite;
DROP ROLE IF EXISTS shop_readonly;
CREATE SCHEMA shop;
CREATE ROLE shop_readonly NOLOGIN;
CREATE ROLE shop_readwrite NOLOGIN;
CREATE ROLE shop_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT shop_readonly TO shop_readwrite;
GRANT shop_readwrite TO shop_app;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
CREATE TABLE shop.categories (
    id bigserial PRIMARY KEY,
    slug text NOT NULL UNIQUE,
    name text NOT NULL,
    parent_id bigint REFERENCES shop.categories (id) ON DELETE RESTRICT,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE shop.customers (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    email text NOT NULL UNIQUE,
    full_name text NOT NULL,
    phone text,
    birth_date date,
    loyalty_points integer NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE shop.products (
    id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    category_id bigint NOT NULL REFERENCES shop.categories (id) ON DELETE RESTRICT,
    name text NOT NULL,
    description text,
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active boolean NOT NULL DEFAULT true,
    tags text[] NOT NULL DEFAULT '{}',
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE shop.orders (
    id bigserial PRIMARY KEY,
    order_number uuid NOT NULL DEFAULT gen_random_uuid() UNIQUE,
    customer_id uuid NOT NULL REFERENCES shop.customers (id) ON DELETE CASCADE,
    status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    total_amount numeric(12,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    placed_at timestamptz NOT NULL DEFAULT now(),
    shipped_at timestamptz,
    CONSTRAINT orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE shop.order_items (
    id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES shop.orders (id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES shop.products (id) ON DELETE RESTRICT,
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total numeric(12,2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT order_items_unique_product UNIQUE (order_id, product_id)
);
CREATE TABLE shop.audit_log (
    id bigserial PRIMARY KEY,
    table_name text NOT NULL,
    record_id text NOT NULL,
    action text NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by text NOT NULL DEFAULT current_user,
    changed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    payload jsonb
);
ALTER TABLE shop.products ADD COLUMN IF NOT EXISTS last_restocked_at timestamptz;
CREATE INDEX IF NOT EXISTS idx_categories_parent ON shop.categories (parent_id);
CREATE INDEX IF NOT EXISTS idx_products_category ON shop.products (category_id);
CREATE INDEX IF NOT EXISTS idx_products_tags ON shop.products USING gin (tags);
CREATE INDEX IF NOT EXISTS idx_customers_preferences ON shop.customers USING gin (preferences);
CREATE INDEX IF NOT EXISTS idx_orders_customer_placed ON shop.orders (customer_id, placed_at DESC);
CREATE INDEX IF NOT EXISTS idx_order_items_product ON shop.order_items (product_id);
CREATE INDEX IF NOT EXISTS idx_audit_log_table_record ON shop.audit_log (table_name, record_id);
INSERT INTO shop.categories (slug, name, parent_id) VALUES ('electronics', 'Electronics', NULL);
INSERT INTO shop.categories (slug, name, parent_id) VALUES ('computers', 'Computers', (SELECT id FROM shop.categories WHERE slug = 'electronics'));
INSERT INTO shop.categories (slug, name, parent_id) VALUES ('books', 'Books', NULL);
INSERT INTO shop.customers (id, email, full_name, phone, birth_date, loyalty_points, preferences) VALUES ('6f1c2a4e-9b3d-4c8e-8a1f-2d3e4f5a6b7c', 'alice.example@mail.test', 'Alice Example', '+49-30-1234567', '1990-05-14', 120, '{"newsletter": true, "language": "de"}'::jsonb);
INSERT INTO shop.customers (id, email, full_name, phone, birth_date, loyalty_points, preferences) VALUES ('a3b9d7e2-1c4f-4e6a-9d8b-7f0e5c2a1b3d', 'bob.example@mail.test', 'Bob Example', NULL, NULL, 0, '{"newsletter": false}'::jsonb);
INSERT INTO shop.products (sku, category_id, name, description, unit_price, stock_quantity, is_active, tags, last_restocked_at) VALUES ('ELEC-LAPTOP-14', (SELECT id FROM shop.categories WHERE slug = 'computers'), 'Laptop 14 inch', 'Lightweight laptop with 14 inch display and 16 GB memory', 899.99, 25, true, ARRAY['laptop', 'portable', 'office'], now());
INSERT INTO shop.products (sku, category_id, name, description, unit_price, stock_quantity, is_active, tags, last_restocked_at) VALUES ('ELEC-MOUSE-W', (SELECT id FROM shop.categories WHERE slug = 'electronics'), 'Wireless Mouse', 'Ergonomic wireless mouse with silent clicks', 24.90, 150, true, ARRAY['mouse', 'wireless'], now());
INSERT INTO shop.products (sku, category_id, name, description, unit_price, stock_quantity, is_active, tags, last_restocked_at) VALUES ('BOOK-SQL-01', (SELECT id FROM shop.categories WHERE slug = 'books'), 'Practical SQL Handbook', 'Hands-on guide to relational database design and querying', 39.50, 60, false, ARRAY['sql', 'database', 'guide'], NULL);
INSERT INTO shop.orders (customer_id, status, total_amount, placed_at, shipped_at) VALUES ('6f1c2a4e-9b3d-4c8e-8a1f-2d3e4f5a6b7c', 'shipped', 924.89, now() - interval '3 days', now() - interval '1 day');
INSERT INTO shop.order_items (order_id, product_id, quantity, unit_price, line_total) VALUES ((SELECT id FROM shop.orders ORDER BY id DESC LIMIT 1), (SELECT id FROM shop.products WHERE sku = 'ELEC-LAPTOP-14'), 1, 899.99, 899.99);
INSERT INTO shop.order_items (order_id, product_id, quantity, unit_price, line_total) VALUES ((SELECT id FROM shop.orders ORDER BY id DESC LIMIT 1), (SELECT id FROM shop.products WHERE sku = 'ELEC-MOUSE-W'), 1, 24.90, 24.90);
INSERT INTO shop.audit_log (table_name, record_id, action, changed_by, payload) VALUES ('orders', (SELECT id::text FROM shop.orders ORDER BY id DESC LIMIT 1), 'INSERT', current_user, '{"status": "shipped", "total_amount": 924.89}'::jsonb);
CREATE VIEW shop.product_catalog_v AS
SELECT
    p.id,
    p.sku,
    p.name,
    c.name AS category_name,
    p.unit_price,
    p.stock_quantity,
    p.is_active
FROM shop.products AS p
JOIN shop.categories AS c ON c.id = p.category_id
WHERE p.is_active;
GRANT USAGE ON SCHEMA shop TO shop_readonly;
GRANT USAGE ON SCHEMA shop TO shop_readwrite;
GRANT SELECT ON ALL TABLES IN SCHEMA shop TO shop_readonly;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA shop TO shop_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA shop TO shop_readwrite;
GRANT SELECT ON shop.product_catalog_v TO shop_readonly;