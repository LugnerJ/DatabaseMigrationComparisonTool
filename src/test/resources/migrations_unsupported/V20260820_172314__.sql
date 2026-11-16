DROP VIEW IF EXISTS analytics.customer_order_summary;
DROP VIEW IF EXISTS analytics.product_inventory_status;
DROP INDEX IF EXISTS analytics.idx_order_items_product_id;
DROP INDEX IF EXISTS analytics.idx_order_items_order_id;
DROP INDEX IF EXISTS analytics.idx_orders_customer_id;
DROP INDEX IF EXISTS analytics.idx_orders_status_created_at;
DROP INDEX IF EXISTS analytics.idx_products_category_id;
DROP INDEX IF EXISTS analytics.idx_customers_email;
DROP TABLE IF EXISTS analytics.order_items;
DROP TABLE IF EXISTS analytics.orders;
DROP TABLE IF EXISTS analytics.products;
DROP TABLE IF EXISTS analytics.categories;
DROP TABLE IF EXISTS analytics.customers;
DROP TABLE IF EXISTS analytics.audit_events;
DROP TABLE IF EXISTS analytics.app_settings;
DROP TABLE IF EXISTS analytics.currencies;
DROP ROLE IF EXISTS analytics_reader;
DROP ROLE IF EXISTS analytics_writer;
DROP ROLE IF EXISTS analytics_owner;
CREATE ROLE analytics_owner NOLOGIN;
CREATE ROLE analytics_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS analytics;
GRANT USAGE ON SCHEMA analytics TO analytics_reader;
GRANT USAGE ON SCHEMA analytics TO analytics_writer;
GRANT CREATE ON SCHEMA analytics TO analytics_writer;
GRANT ALL PRIVILEGES ON SCHEMA analytics TO analytics_owner;
CREATE TABLE analytics.currencies (
    currency_code varchar(3) PRIMARY KEY,
    currency_name text NOT NULL,
    symbol text NOT NULL,
    decimal_places smallint NOT NULL DEFAULT 2,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT currencies_code_format CHECK (currency_code = upper(currency_code)),
    CONSTRAINT currencies_decimal_places_valid CHECK (decimal_places BETWEEN 0 AND 6)
);
CREATE TABLE analytics.app_settings (
    setting_key text PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_by text NOT NULL DEFAULT CURRENT_USER,
    CONSTRAINT app_settings_key_not_blank CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT app_settings_value_not_blank CHECK (length(btrim(setting_value)) > 0)
);
CREATE TABLE analytics.customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    email text NOT NULL UNIQUE,
    display_name text NOT NULL,
    preferred_currency_code varchar(3) NOT NULL DEFAULT 'USD',
    account_status varchar(20) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    profile_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT customers_email_format CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_status_valid CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_credit_limit_valid CHECK (credit_limit >= 0),
    CONSTRAINT customers_currency_fk FOREIGN KEY (preferred_currency_code)
        REFERENCES analytics.currencies(currency_code)
);
CREATE TABLE analytics.categories (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(40) NOT NULL UNIQUE,
    category_name text NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_visible boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_name_not_blank CHECK (length(btrim(category_name)) > 0),
    CONSTRAINT categories_display_order_valid CHECK (display_order >= 0),
    CONSTRAINT categories_parent_fk FOREIGN KEY (parent_category_id)
        REFERENCES analytics.categories(category_id)
);
CREATE TABLE analytics.products (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(60) NOT NULL UNIQUE,
    product_name text NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    product_status varchar(20) NOT NULL DEFAULT 'available',
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_name_not_blank CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT products_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_valid CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_level_valid CHECK (reorder_level >= 0),
    CONSTRAINT products_status_valid CHECK (product_status IN ('available', 'inactive', 'discontinued')),
    CONSTRAINT products_category_fk FOREIGN KEY (category_id)
        REFERENCES analytics.categories(category_id),
    CONSTRAINT products_currency_fk FOREIGN KEY (currency_code)
        REFERENCES analytics.currencies(currency_code)
);
CREATE TABLE analytics.orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(40) NOT NULL UNIQUE,
    order_status varchar(20) NOT NULL DEFAULT 'pending',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    notes text,
    CONSTRAINT orders_status_valid CHECK (order_status IN ('pending', 'paid', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_subtotal_valid CHECK (subtotal >= 0),
    CONSTRAINT orders_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_valid CHECK (shipping_amount >= 0),
    CONSTRAINT orders_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT orders_total_valid CHECK (total_amount >= 0),
    CONSTRAINT orders_customer_fk FOREIGN KEY (customer_id)
        REFERENCES analytics.customers(customer_id),
    CONSTRAINT orders_currency_fk FOREIGN KEY (currency_code)
        REFERENCES analytics.currencies(currency_code)
);
CREATE TABLE analytics.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid CHECK (line_discount >= 0),
    CONSTRAINT order_items_total_valid CHECK (line_total >= 0),
    CONSTRAINT order_items_order_fk FOREIGN KEY (order_id)
        REFERENCES analytics.orders(order_id),
    CONSTRAINT order_items_product_fk FOREIGN KEY (product_id)
        REFERENCES analytics.products(product_id),
    CONSTRAINT order_items_unique_product_per_order UNIQUE (order_id, product_id)
);
CREATE TABLE analytics.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name text NOT NULL DEFAULT CURRENT_USER,
    event_type varchar(40) NOT NULL,
    entity_name varchar(80) NOT NULL,
    entity_id text,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    source_ip text,
    CONSTRAINT audit_events_type_not_blank CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_not_blank CHECK (length(btrim(entity_name)) > 0)
);
CREATE INDEX idx_customers_email
    ON analytics.customers (lower(email));
CREATE INDEX idx_products_category_id
    ON analytics.products (category_id, product_status);
CREATE INDEX idx_orders_customer_id
    ON analytics.orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_status_created_at
    ON analytics.orders (order_status, placed_at DESC);
CREATE INDEX idx_order_items_order_id
    ON analytics.order_items (order_id);
CREATE INDEX idx_order_items_product_id
    ON analytics.order_items (product_id);
CREATE INDEX idx_audit_events_entity
    ON analytics.audit_events (entity_name, entity_id, event_time DESC);
CREATE INDEX idx_products_attributes
    ON analytics.products USING gin (attributes);
CREATE VIEW analytics.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email,
    c.display_name,
    c.account_status,
    count(o.order_id) AS order_count,
    coalesce(sum(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0.00) AS lifetime_value,
    max(o.placed_at) AS latest_order_at
FROM analytics.customers AS c
LEFT JOIN analytics.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.email,
    c.display_name,
    c.account_status;
CREATE VIEW analytics.product_inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    c.category_name,
    p.inventory_quantity,
    p.reorder_level,
    CASE
        WHEN p.product_status <> 'available' THEN 'unavailable'
        WHEN p.inventory_quantity = 0 THEN 'out_of_stock'
        WHEN p.inventory_quantity <= p.reorder_level THEN 'reorder_required'
        ELSE 'in_stock'
    END AS inventory_status,
    p.currency_code,
    p.unit_price
FROM analytics.products AS p
JOIN analytics.categories AS c
    ON c.category_id = p.category_id;
GRANT SELECT ON analytics.currencies TO analytics_reader;
GRANT SELECT ON analytics.app_settings TO analytics_reader;
GRANT SELECT ON analytics.customers TO analytics_reader;
GRANT SELECT ON analytics.categories TO analytics_reader;
GRANT SELECT ON analytics.products TO analytics_reader;
GRANT SELECT ON analytics.orders TO analytics_reader;
GRANT SELECT ON analytics.order_items TO analytics_reader;
GRANT SELECT ON analytics.audit_events TO analytics_reader;
GRANT SELECT ON analytics.customer_order_summary TO analytics_reader;
GRANT SELECT ON analytics.product_inventory_status TO analytics_reader;
GRANT SELECT, INSERT, UPDATE ON analytics.customers TO analytics_writer;
GRANT SELECT, INSERT, UPDATE ON analytics.categories TO analytics_writer;
GRANT SELECT, INSERT, UPDATE ON analytics.products TO analytics_writer;
GRANT SELECT, INSERT, UPDATE ON analytics.orders TO analytics_writer;
GRANT SELECT, INSERT, UPDATE ON analytics.order_items TO analytics_writer;
GRANT SELECT, INSERT ON analytics.audit_events TO analytics_writer;
GRANT SELECT, INSERT, UPDATE ON analytics.app_settings TO analytics_writer;
GRANT SELECT ON analytics.currencies TO analytics_writer;
GRANT SELECT ON analytics.customer_order_summary TO analytics_writer;
GRANT SELECT ON analytics.product_inventory_status TO analytics_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_owner;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO analytics_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA analytics TO analytics_owner;
GRANT analytics_reader TO analytics_writer;
GRANT analytics_writer TO analytics_owner;
REVOKE INSERT, UPDATE, DELETE ON analytics.customer_order_summary FROM PUBLIC;
REVOKE INSERT, UPDATE, DELETE ON analytics.product_inventory_status FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.audit_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.app_settings FROM PUBLIC;
REVOKE ALL PRIVILEGES ON analytics.currencies FROM PUBLIC;
GRANT SELECT ON analytics.customer_order_summary TO analytics_reader;
GRANT SELECT ON analytics.product_inventory_status TO analytics_reader;
GRANT SELECT ON analytics.customer_order_summary TO analytics_writer;
GRANT SELECT ON analytics.product_inventory_status TO analytics_writer;