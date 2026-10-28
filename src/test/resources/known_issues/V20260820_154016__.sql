DROP VIEW IF EXISTS migration_lab.account_activity_summary;
DROP VIEW IF EXISTS migration_lab.customer_order_summary;
DROP VIEW IF EXISTS migration_lab.product_inventory_status;
DROP FUNCTION IF EXISTS migration_lab.calculate_order_total(bigint);
DROP FUNCTION IF EXISTS migration_lab.normalize_customer_email(text);
DROP TABLE IF EXISTS migration_lab.audit_events;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.inventory_movements;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.customers;
DROP SCHEMA IF EXISTS migration_lab;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_owner;
CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
CREATE SCHEMA migration_lab
    AUTHORIZATION migration_owner;
REVOKE ALL ON SCHEMA migration_lab FROM PUBLIC;
GRANT USAGE ON SCHEMA migration_lab TO migration_readonly;
GRANT USAGE, CREATE ON SCHEMA migration_lab TO migration_writer;
GRANT ALL PRIVILEGES ON SCHEMA migration_lab TO migration_owner;
CREATE TABLE migration_lab.customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    full_name varchar(200) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    normalized_email varchar(320) NOT NULL,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect'))
);
CREATE TABLE migration_lab.products (
    product_id bigserial PRIMARY KEY,
    sku varchar(70) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    reorder_level integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_reorder_level_valid
        CHECK (reorder_level >= 0)
);
CREATE TABLE migration_lab.orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(50) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    shipping_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    billing_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'cancelled', 'completed')),
    CONSTRAINT orders_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT orders_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT orders_total_valid
        CHECK (total_amount >= 0)
);
CREATE TABLE migration_lab.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL DEFAULT 0,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_lab.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (line_discount >= 0),
    CONSTRAINT order_items_total_valid
        CHECK (line_total >= 0),
    CONSTRAINT order_items_unique_product
        UNIQUE (order_id, product_id)
);
CREATE TABLE migration_lab.inventory_movements (
    inventory_movement_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL,
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(100),
    movement_reason text,
    movement_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by varchar(150) NOT NULL DEFAULT CURRENT_USER,
    CONSTRAINT inventory_movements_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_lab.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT inventory_movement_type_valid
        CHECK (movement_type IN ('receipt', 'sale', 'return', 'adjustment', 'reservation', 'release')),
    CONSTRAINT inventory_movement_quantity_valid
        CHECK (quantity <> 0)
);
CREATE TABLE migration_lab.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(150) NOT NULL,
    event_name varchar(120) NOT NULL,
    actor_name varchar(150) NOT NULL DEFAULT CURRENT_USER,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    correlation_identifier varchar(120),
    CONSTRAINT audit_event_entity_valid
        CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_event_name_valid
        CHECK (length(trim(event_name)) > 0)
);
CREATE INDEX customers_status_idx
    ON migration_lab.customers (status, registered_at DESC);
CREATE INDEX customers_profile_data_idx
    ON migration_lab.customers USING gin (profile_data);
CREATE INDEX products_category_active_idx
    ON migration_lab.products (category_name, active, product_name);
CREATE INDEX products_attributes_idx
    ON migration_lab.products USING gin (attributes);
CREATE INDEX orders_customer_date_idx
    ON migration_lab.orders (customer_id, placed_at DESC);
CREATE INDEX orders_status_date_idx
    ON migration_lab.orders (order_status, placed_at DESC);
CREATE INDEX order_items_product_idx
    ON migration_lab.order_items (product_id, order_id);
CREATE INDEX inventory_movements_product_date_idx
    ON migration_lab.inventory_movements (product_id, occurred_at DESC);
CREATE INDEX audit_events_entity_date_idx
    ON migration_lab.audit_events (entity_name, entity_identifier, occurred_at DESC);
CREATE OR REPLACE FUNCTION migration_lab.normalize_customer_email(input_email text)
RETURNS text
LANGUAGE sql
IMMUTABLE
RETURNS NULL ON NULL INPUT
AS $function$
    SELECT lower(
        regexp_replace(
            btrim(input_email),
            '[[:space:]]+',
            '',
            'g'
        )
    )
$function$;
CREATE OR REPLACE FUNCTION migration_lab.calculate_order_total(input_order_id bigint)
RETURNS numeric
LANGUAGE sql
STABLE
AS $function$
    SELECT round(
        COALESCE(SUM(oi.quantity * oi.unit_price - oi.line_discount), 0)
        + COALESCE(o.tax_amount, 0)
        - COALESCE(o.discount_amount, 0),
        2
    )
    FROM migration_lab.orders AS o
    LEFT JOIN migration_lab.order_items AS oi
        ON oi.order_id = o.order_id
    WHERE o.order_id = input_order_id
    GROUP BY o.order_id, o.tax_amount, o.discount_amount
$function$;
CREATE VIEW migration_lab.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.full_name,
    c.email_address,
    c.status,
    COUNT(o.order_id)::bigint AS order_count,
    COUNT(o.order_id) FILTER (WHERE o.order_status = 'completed')::bigint AS completed_order_count,
    COALESCE(SUM(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0)::numeric(14,2) AS gross_order_value,
    MAX(o.placed_at) AS latest_order_at,
    CASE
        WHEN COUNT(o.order_id) = 0 THEN 'new'
        WHEN COUNT(o.order_id) FILTER (WHERE o.order_status = 'completed') >= 10 THEN 'loyal'
        WHEN COALESCE(SUM(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0) >= 1000 THEN 'high_value'
        ELSE 'standard'
    END AS customer_segment
FROM migration_lab.customers AS c
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.full_name,
    c.email_address,
    c.status;
CREATE VIEW migration_lab.product_inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.unit_price,
    p.reorder_level,
    COALESCE(SUM(
        CASE
            WHEN im.movement_type IN ('receipt', 'return', 'release') THEN im.quantity
            WHEN im.movement_type IN ('sale', 'reservation') THEN -im.quantity
            WHEN im.movement_type = 'adjustment' THEN im.quantity
            ELSE 0
        END
    ), 0)::bigint AS available_quantity,
    CASE
        WHEN COALESCE(SUM(
            CASE
                WHEN im.movement_type IN ('receipt', 'return', 'release', 'adjustment') THEN im.quantity
                WHEN im.movement_type IN ('sale', 'reservation') THEN -im.quantity
                ELSE 0
            END
        ), 0) <= p.reorder_level THEN 'reorder'
        WHEN COALESCE(SUM(
            CASE
                WHEN im.movement_type IN ('receipt', 'return', 'release', 'adjustment') THEN im.quantity
                WHEN im.movement_type IN ('sale', 'reservation') THEN -im.quantity
                ELSE 0
            END
        ), 0) = 0 THEN 'out_of_stock'
        ELSE 'available'
    END AS inventory_status
FROM migration_lab.products AS p
LEFT JOIN migration_lab.inventory_movements AS im
    ON im.product_id = p.product_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.unit_price,
    p.reorder_level;
CREATE VIEW migration_lab.account_activity_summary AS
SELECT
    c.customer_id,
    c.full_name,
    c.email_address,
    COUNT(DISTINCT o.order_id)::bigint AS distinct_orders,
    COUNT(DISTINCT ae.audit_event_id)::bigint AS audit_event_count,
    COALESCE(MAX(o.placed_at), MAX(ae.occurred_at), c.registered_at) AS last_activity_at,
    jsonb_build_object(
        'customer_status', c.status,
        'marketing_consent', c.marketing_consent,
        'profile', c.profile_data
    ) AS customer_context
FROM migration_lab.customers AS c
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN migration_lab.audit_events AS ae
    ON ae.entity_name = 'customer'
    AND ae.entity_identifier = c.customer_id::text
GROUP BY
    c.customer_id,
    c.full_name,
    c.email_address,
    c.status,
    c.marketing_consent,
    c.profile_data,
    c.registered_at;
GRANT SELECT ON ALL TABLES IN SCHEMA migration_lab TO migration_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA migration_lab TO migration_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_owner;
GRANT SELECT ON migration_lab.customer_order_summary TO migration_readonly;
GRANT SELECT ON migration_lab.product_inventory_status TO migration_readonly;
GRANT SELECT ON migration_lab.account_activity_summary TO migration_readonly;
GRANT SELECT ON migration_lab.customer_order_summary TO migration_writer;
GRANT SELECT ON migration_lab.product_inventory_status TO migration_writer;
GRANT SELECT ON migration_lab.account_activity_summary TO migration_writer;
GRANT EXECUTE ON FUNCTION migration_lab.normalize_customer_email(text) TO migration_readonly;
GRANT EXECUTE ON FUNCTION migration_lab.normalize_customer_email(text) TO migration_writer;
GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(bigint) TO migration_readonly;
GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(bigint) TO migration_writer;
GRANT migration_readonly TO migration_writer;
GRANT migration_writer TO migration_owner;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.audit_events FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.customers FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.products FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.orders FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.order_items FROM migration_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON migration_lab.inventory_movements FROM migration_readonly;
REVOKE ALL ON FUNCTION migration_lab.calculate_order_total(bigint) FROM PUBLIC;
REVOKE ALL ON FUNCTION migration_lab.normalize_customer_email(text) FROM PUBLIC;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA migration_lab TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_owner;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA migration_lab TO migration_owner;