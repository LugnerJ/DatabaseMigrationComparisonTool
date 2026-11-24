DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS active_product_catalog;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS tenant_settings;
DROP TABLE IF EXISTS tenants;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE tenants (
    tenant_id bigint NOT NULL,
    tenant_code varchar(64) NOT NULL,
    tenant_name varchar(200) NOT NULL,
    billing_email varchar(320),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT tenants_pkey PRIMARY KEY (tenant_id),
    CONSTRAINT tenants_code_unique UNIQUE (tenant_code)
);

CREATE TABLE tenant_settings (
    tenant_id bigint NOT NULL,
    setting_key varchar(128) NOT NULL,
    setting_value text,
    setting_type varchar(32) NOT NULL DEFAULT 'text',
    is_sensitive boolean NOT NULL DEFAULT false,
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT tenant_settings_pkey PRIMARY KEY (tenant_id, setting_key),
    CONSTRAINT tenant_settings_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id bigint NOT NULL,
    tenant_id bigint NOT NULL,
    external_reference varchar(160),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(64),
    status varchar(32) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_seen_at timestamptz,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customers_tenant_email_unique UNIQUE (tenant_id, email)
);

CREATE TABLE products (
    product_id bigint NOT NULL,
    tenant_id bigint NOT NULL,
    sku varchar(96) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    category varchar(120),
    unit_price numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    is_available boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT products_tenant_sku_unique UNIQUE (tenant_id, sku)
);

CREATE TABLE orders (
    order_id bigint NOT NULL,
    tenant_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_status varchar(32) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    subtotal numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18, 4) NOT NULL DEFAULT 0,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    total_amount numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    shipping_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT orders_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_tenant_number_unique UNIQUE (tenant_id, order_number)
);

CREATE TABLE order_items (
    order_item_id bigint NOT NULL,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_position integer NOT NULL,
    quantity integer NOT NULL DEFAULT 1,
    unit_price numeric(18, 4) NOT NULL DEFAULT 0,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    line_total numeric(18, 4) NOT NULL DEFAULT 0,
    item_snapshot jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_position_unique UNIQUE (order_id, item_position)
);

CREATE TABLE audit_events (
    event_id bigint NOT NULL,
    tenant_id bigint,
    actor_identifier varchar(320),
    event_type varchar(128) NOT NULL,
    entity_type varchar(128),
    entity_identifier varchar(160),
    request_identifier varchar(160),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT audit_events_pkey PRIMARY KEY (event_id),
    CONSTRAINT audit_events_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE INDEX customers_tenant_status_idx
    ON customers (tenant_id, status);

CREATE INDEX customers_email_lower_idx
    ON customers (lower(email));

CREATE INDEX products_tenant_category_idx
    ON products (tenant_id, category);

CREATE INDEX products_available_price_idx
    ON products (tenant_id, is_available, unit_price);

CREATE INDEX orders_tenant_status_created_idx
    ON orders (tenant_id, order_status, created_at DESC);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX audit_events_tenant_occurred_idx
    ON audit_events (tenant_id, occurred_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON audit_events (entity_type, entity_identifier, occurred_at DESC);

CREATE VIEW active_product_catalog AS
SELECT
    p.tenant_id,
    p.product_id,
    p.sku,
    p.product_name,
    p.description,
    p.category,
    p.unit_price,
    p.currency_code,
    p.inventory_quantity,
    p.attributes,
    CASE
        WHEN p.inventory_quantity > 0 AND p.is_available THEN 'in_stock'
        WHEN p.inventory_quantity = 0 AND p.is_available THEN 'out_of_stock'
        ELSE 'inactive'
    END AS availability_label,
    CASE
        WHEN p.unit_price >= 1000 THEN 'premium'
        WHEN p.unit_price >= 250 THEN 'standard'
        ELSE 'value'
    END AS price_segment,
    p.created_at,
    p.updated_at
FROM products AS p
WHERE p.is_available = true;

CREATE VIEW customer_order_summary AS
SELECT
    c.tenant_id,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    count(o.order_id) AS order_count,
    count(o.order_id) FILTER (
        WHERE o.order_status IN ('paid', 'processing', 'shipped', 'completed')
    ) AS completed_or_active_order_count,
    coalesce(sum(o.total_amount), 0::numeric) AS lifetime_order_value,
    coalesce(avg(o.total_amount), 0::numeric) AS average_order_value,
    max(o.placed_at) AS last_order_at,
    min(o.placed_at) AS first_order_at,
    string_agg(
        DISTINCT o.currency_code::text,
        ', '
        ORDER BY o.currency_code::text
    ) FILTER (
        WHERE o.currency_code IS NOT NULL
    ) AS currencies_used
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
   AND o.tenant_id = c.tenant_id
GROUP BY
    c.tenant_id,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email;

REVOKE ALL PRIVILEGES ON TABLE tenants FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE tenant_settings FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE active_product_catalog FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_order_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT SELECT
    ON TABLE tenants
    TO app_reader;

GRANT SELECT
    ON TABLE tenant_settings
    TO app_reader;

GRANT SELECT
    ON TABLE customers
    TO app_reader;

GRANT SELECT
    ON TABLE products
    TO app_reader;

GRANT SELECT
    ON TABLE orders
    TO app_reader;

GRANT SELECT
    ON TABLE order_items
    TO app_reader;

GRANT SELECT
    ON TABLE audit_events
    TO app_reader;

GRANT SELECT
    ON TABLE active_product_catalog
    TO app_reader;

GRANT SELECT
    ON TABLE customer_order_summary
    TO app_reader;

GRANT SELECT, INSERT, UPDATE
    ON TABLE tenants
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE tenant_settings
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE customers
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE products
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE orders
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE order_items
    TO app_writer;

GRANT SELECT, INSERT
    ON TABLE audit_events
    TO app_writer;

GRANT SELECT
    ON TABLE active_product_catalog
    TO app_writer;

GRANT SELECT
    ON TABLE customer_order_summary
    TO app_writer;

ALTER TABLE tenants
    OWNER TO app_writer;

ALTER TABLE tenant_settings
    OWNER TO app_writer;

ALTER TABLE customers
    OWNER TO app_writer;

ALTER TABLE products
    OWNER TO app_writer;

ALTER TABLE orders
    OWNER TO app_writer;

ALTER TABLE order_items
    OWNER TO app_writer;

ALTER TABLE audit_events
    OWNER TO app_writer;