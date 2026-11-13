DROP VIEW IF EXISTS order_summary_view;
DROP VIEW IF EXISTS active_customers_view;
DROP FUNCTION IF EXISTS order_total_amount(bigint);
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS report_user;
DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 50 IN ROLE app_writer;
CREATE ROLE report_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' VALID UNTIL '2027-12-31' IN ROLE app_reader;
CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_reader;
CREATE TABLE customers (
customer_id bigserial PRIMARY KEY,
email varchar(255) NOT NULL UNIQUE,
full_name varchar(150) NOT NULL,
phone varchar(32),
status varchar(16) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'suspended', 'closed')),
loyalty_points integer NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
created_at timestamptz NOT NULL DEFAULT now(),
updated_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT customers_email_has_at CHECK (position('@' IN email) > 1)
);
CREATE TABLE customer_addresses (
address_id bigserial PRIMARY KEY,
customer_id bigint NOT NULL REFERENCES customers (customer_id) ON DELETE RESTRICT,
label varchar(50) NOT NULL DEFAULT 'home',
street varchar(200) NOT NULL,
city varchar(100) NOT NULL,
postal_code varchar(20) NOT NULL,
country_code char(2) NOT NULL,
is_primary boolean NOT NULL DEFAULT false,
created_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT customer_addresses_unique_label UNIQUE (customer_id, label)
);
CREATE UNIQUE INDEX customer_addresses_one_primary_idx ON customer_addresses (customer_id) WHERE is_primary;
CREATE TABLE product_categories (
category_id serial PRIMARY KEY,
parent_id integer REFERENCES product_categories (category_id) ON DELETE RESTRICT,
name varchar(120) NOT NULL UNIQUE,
slug varchar(120) NOT NULL UNIQUE,
CONSTRAINT product_categories_no_self_parent CHECK (parent_id IS NULL OR parent_id <> category_id)
);
CREATE TABLE products (
product_id bigserial PRIMARY KEY,
category_id integer NOT NULL REFERENCES product_categories (category_id) ON DELETE RESTRICT,
sku varchar(64) NOT NULL UNIQUE,
name varchar(200) NOT NULL,
description text,
unit_price numeric(12, 2) NOT NULL CHECK (unit_price >= 0),
currency char(3) NOT NULL DEFAULT 'EUR',
weight_grams integer CHECK (weight_grams > 0),
is_active boolean NOT NULL DEFAULT true,
created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX products_active_category_idx ON products (category_id) WHERE is_active;
CREATE TABLE product_inventory (
product_id bigint PRIMARY KEY REFERENCES products (product_id) ON DELETE RESTRICT,
quantity_on_hand integer NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
quantity_reserved integer NOT NULL DEFAULT 0 CHECK (quantity_reserved >= 0),
reorder_level integer NOT NULL DEFAULT 10 CHECK (reorder_level >= 0),
last_counted_at timestamptz,
CONSTRAINT product_inventory_reserved_lte_onhand CHECK (quantity_reserved <= quantity_on_hand)
);
CREATE TABLE orders (
order_id bigserial PRIMARY KEY,
customer_id bigint NOT NULL REFERENCES customers (customer_id) ON DELETE RESTRICT,
order_number varchar(32) NOT NULL UNIQUE,
status varchar(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
subtotal numeric(12, 2) NOT NULL DEFAULT 0 CHECK (subtotal >= 0),
tax_amount numeric(12, 2) NOT NULL DEFAULT 0 CHECK (tax_amount >= 0),
total_amount numeric(12, 2) NOT NULL DEFAULT 0,
ordered_at timestamptz NOT NULL DEFAULT now(),
shipped_at timestamptz,
CONSTRAINT orders_ship_after_order CHECK (shipped_at IS NULL OR shipped_at >= ordered_at),
CONSTRAINT orders_total_consistent CHECK (total_amount = subtotal + tax_amount)
);
CREATE INDEX orders_customer_recent_idx ON orders (customer_id, ordered_at DESC);
CREATE TABLE order_items (
order_item_id bigserial PRIMARY KEY,
order_id bigint NOT NULL REFERENCES orders (order_id) ON DELETE RESTRICT,
product_id bigint NOT NULL REFERENCES products (product_id) ON DELETE RESTRICT,
quantity integer NOT NULL CHECK (quantity > 0),
unit_price numeric(12, 2) NOT NULL CHECK (unit_price >= 0),
line_total numeric(12, 2) NOT NULL,
CONSTRAINT order_items_line_total_consistent CHECK (line_total = quantity * unit_price),
CONSTRAINT order_items_unique_product UNIQUE (order_id, product_id)
);
CREATE INDEX order_items_product_idx ON order_items (product_id);
CREATE TABLE audit_log (
audit_id bigserial PRIMARY KEY,
entity_name varchar(64) NOT NULL,
entity_id bigint NOT NULL,
action varchar(16) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
changed_by name NOT NULL DEFAULT current_user,
changed_at timestamptz NOT NULL DEFAULT now(),
payload jsonb
);
CREATE INDEX audit_log_entity_idx ON audit_log (entity_name, entity_id);
INSERT INTO product_categories (parent_id, name, slug) VALUES (NULL, 'Electronics', 'electronics');
INSERT INTO product_categories (parent_id, name, slug) VALUES (NULL, 'Books', 'books');
INSERT INTO product_categories (parent_id, name, slug) VALUES ((SELECT category_id FROM product_categories WHERE slug = 'electronics'), 'Laptops', 'laptops');
INSERT INTO products (category_id, sku, name, description, unit_price, currency, weight_grams) VALUES ((SELECT category_id FROM product_categories WHERE slug = 'laptops'), 'LAP-1000', 'Business Laptop 14', 'Lightweight laptop for business use', 1199.00, 'EUR', 1450);
INSERT INTO products (category_id, sku, name, description, unit_price, currency, weight_grams) VALUES ((SELECT category_id FROM product_categories WHERE slug = 'books'), 'BK-2000', 'Relational Database Design', 'Practical guide to schema design', 49.90, 'EUR', 620);
INSERT INTO product_inventory (product_id, quantity_on_hand, quantity_reserved, reorder_level, last_counted_at) SELECT product_id, 25, 0, 5, now() FROM products;
INSERT INTO customers (email, full_name, phone, status, loyalty_points, metadata) VALUES ('alice.meyer@example.com', 'Alice Meyer', '+4930111222', 'active', 120, '{"segment": "gold", "newsletter": true}'::jsonb);
INSERT INTO customer_addresses (customer_id, label, street, city, postal_code, country_code, is_primary) SELECT customer_id, 'home', 'Unter den Linden 1', 'Berlin', '10117', 'DE', true FROM customers WHERE email = 'alice.meyer@example.com';
INSERT INTO orders (customer_id, order_number, status, subtotal, tax_amount, total_amount) SELECT customer_id, 'ORD-000001', 'paid', 1199.00, 227.81, 1426.81 FROM customers WHERE email = 'alice.meyer@example.com';
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) SELECT o.order_id, p.product_id, 1, 1199.00, 1199.00 FROM orders o, products p WHERE o.order_number = 'ORD-000001' AND p.sku = 'LAP-1000';
CREATE FUNCTION order_total_amount(p_order_id bigint) RETURNS numeric(12, 2) LANGUAGE sql STABLE AS $$ SELECT COALESCE(SUM(oi.line_total), 0)::numeric(12, 2) FROM order_items oi WHERE oi.order_id = p_order_id $$;
CREATE VIEW active_customers_view AS SELECT c.customer_id, c.email, c.full_name, COUNT(o.order_id) AS order_count, COALESCE(SUM(o.total_amount), 0) AS lifetime_value FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id AND o.status <> 'cancelled' WHERE c.status = 'active' GROUP BY c.customer_id, c.email, c.full_name;
CREATE VIEW order_summary_view AS SELECT o.order_id, o.order_number, o.status, o.ordered_at, order_total_amount(o.order_id) AS items_total, o.total_amount FROM orders o;
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
CREATE POLICY customers_writer_all ON customers FOR ALL TO app_writer USING (true) WITH CHECK (true);
CREATE POLICY customers_reader_select ON customers FOR SELECT TO app_reader USING (true);
CREATE POLICY orders_writer_all ON orders FOR ALL TO app_writer USING (true) WITH CHECK (true);
CREATE POLICY orders_reader_select ON orders FOR SELECT TO app_reader USING (true);
REVOKE ALL ON audit_log FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION order_total_amount(bigint) FROM PUBLIC;
GRANT SELECT ON customers, customer_addresses, product_categories, products, product_inventory, orders, order_items, audit_log, active_customers_view, order_summary_view TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, customer_addresses, products, product_inventory, orders, order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq, customer_addresses_address_id_seq, product_categories_category_id_seq, products_product_id_seq, orders_order_id_seq, order_items_order_item_id_seq, audit_log_audit_id_seq TO app_writer;
GRANT EXECUTE ON FUNCTION order_total_amount(bigint) TO app_reader, app_writer;