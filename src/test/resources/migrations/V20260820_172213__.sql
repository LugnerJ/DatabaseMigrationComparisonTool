DROP VIEW IF EXISTS app.v_customer_order_summary;
DROP VIEW IF EXISTS app.v_product_inventory;
DROP TABLE IF EXISTS app.v_customer_order_summary;
DROP TABLE IF EXISTS app.v_product_inventory;
DROP TABLE IF EXISTS app.audit_events;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.customers;
DROP TABLE IF EXISTS app.accounts;
DROP TABLE IF EXISTS app.regions;
DROP TABLE IF EXISTS app.organizations;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE SCHEMA IF NOT EXISTS app;

REVOKE ALL ON SCHEMA app FROM PUBLIC;

GRANT USAGE ON SCHEMA app TO app_readonly;
GRANT USAGE, CREATE ON SCHEMA app TO app_writer;
GRANT USAGE, CREATE ON SCHEMA app TO app_owner;

CREATE TABLE app.organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    status varchar(20) NOT NULL DEFAULT 'active',
    country_code char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_name_unique UNIQUE (organization_name),
    CONSTRAINT organizations_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT organizations_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE app.regions (
    region_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    region_code varchar(30) NOT NULL,
    region_name varchar(150) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT regions_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT regions_organization_code_unique
        UNIQUE (organization_id, region_code),
    CONSTRAINT regions_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE app.accounts (
    account_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    region_id bigint,
    external_reference varchar(100),
    account_name varchar(200) NOT NULL,
    account_type varchar(30) NOT NULL DEFAULT 'customer',
    email varchar(320),
    phone varchar(40),
    account_status varchar(20) NOT NULL DEFAULT 'pending',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT accounts_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT accounts_region_fk
        FOREIGN KEY (region_id)
        REFERENCES app.regions (region_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT accounts_type_valid
        CHECK (account_type IN ('customer', 'partner', 'internal')),
    CONSTRAINT accounts_status_valid
        CHECK (account_status IN ('pending', 'active', 'blocked', 'closed')),
    CONSTRAINT accounts_credit_limit_valid
        CHECK (credit_limit >= 0),
    CONSTRAINT accounts_email_format_valid
        CHECK (
            email IS NULL
            OR email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'
        ),
    CONSTRAINT accounts_external_reference_unique
        UNIQUE (organization_id, external_reference)
);

CREATE TABLE app.customers (
    customer_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_number varchar(50) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    birth_date date,
    preferred_language varchar(10) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    risk_score numeric(7,3) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT customers_account_fk
        FOREIGN KEY (account_id)
        REFERENCES app.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customers_number_unique UNIQUE (customer_number),
    CONSTRAINT customers_risk_score_valid
        CHECK (risk_score >= 0 AND risk_score <= 100),
    CONSTRAINT customers_birth_date_valid
        CHECK (birth_date IS NULL OR birth_date <= CURRENT_DATE)
);

CREATE TABLE app.products (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    description text,
    category varchar(100) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    stock_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_stock_valid
        CHECK (stock_quantity >= 0),
    CONSTRAINT products_reorder_level_valid
        CHECK (reorder_level >= 0)
);

CREATE TABLE app.orders (
    order_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'draft',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_total numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    shipping_total numeric(18,2) NOT NULL DEFAULT 0,
    grand_total numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT orders_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES app.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_number_unique UNIQUE (order_number),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('draft', 'submitted', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_currency_valid
        CHECK (order_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_subtotal_valid
        CHECK (subtotal >= 0),
    CONSTRAINT orders_discount_valid
        CHECK (discount_total >= 0 AND discount_total <= subtotal),
    CONSTRAINT orders_tax_valid
        CHECK (tax_total >= 0),
    CONSTRAINT orders_shipping_valid
        CHECK (shipping_total >= 0),
    CONSTRAINT orders_grand_total_valid
        CHECK (
            grand_total = subtotal - discount_total + tax_total + shipping_total
        ),
    CONSTRAINT orders_fulfillment_sequence_valid
        CHECK (
            fulfilled_at IS NULL
            OR (
                placed_at IS NOT NULL
                AND fulfilled_at >= placed_at
            )
        ),
    CONSTRAINT orders_cancellation_sequence_valid
        CHECK (
            cancelled_at IS NULL
            OR cancelled_at >= created_at
        )
);

CREATE TABLE app.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES app.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES app.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_line_number_valid
        CHECK (line_number > 0),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_valid
        CHECK (
            line_total = quantity * unit_price - discount_amount + tax_amount
        )
);

CREATE TABLE app.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint,
    account_id bigint,
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    actor_name varchar(200) NOT NULL,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    event_timestamp timestamptz NOT NULL DEFAULT clock_timestamp(),
    request_identifier uuid,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES app.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_account_fk
        FOREIGN KEY (account_id)
        REFERENCES app.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_type_valid
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_entity_valid
        CHECK (length(trim(entity_type)) > 0)
);

CREATE INDEX accounts_organization_status_idx
    ON app.accounts (organization_id, account_status);

CREATE INDEX accounts_email_lower_idx
    ON app.accounts (lower(email));

CREATE INDEX customers_account_idx
    ON app.customers (account_id);

CREATE INDEX products_category_active_idx
    ON app.products (category, active);

CREATE INDEX products_low_stock_idx
    ON app.products (organization_id, stock_quantity, reorder_level)
    WHERE active = true;

CREATE INDEX orders_customer_created_idx
    ON app.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON app.orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON app.order_items (product_id);

CREATE INDEX audit_events_entity_idx
    ON app.audit_events (entity_type, entity_id, event_timestamp DESC);

CREATE VIEW app.v_product_inventory AS
SELECT
    p.product_id,
    p.organization_id,
    p.sku,
    p.product_name,
    p.category,
    p.unit_price,
    p.stock_quantity,
    p.reorder_level,
    p.active,
    CASE
        WHEN p.active = false THEN 'inactive'
        WHEN p.stock_quantity = 0 THEN 'out_of_stock'
        WHEN p.stock_quantity <= p.reorder_level THEN 'reorder_required'
        ELSE 'available'
    END AS inventory_status,
    p.stock_quantity * p.unit_price AS inventory_value,
    p.created_at,
    p.updated_at
FROM app.products AS p;

CREATE VIEW app.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    a.account_name,
    a.organization_id,
    count(o.order_id) AS order_count,
    count(o.order_id) FILTER (
        WHERE o.order_status = 'fulfilled'
    ) AS fulfilled_order_count,
    coalesce(
        sum(o.grand_total) FILTER (
            WHERE o.order_status <> 'cancelled'
        ),
        0
    )::numeric(18,2) AS lifetime_value,
    max(o.created_at) AS last_order_at,
    CASE
        WHEN count(o.order_id) = 0 THEN 'new'
        WHEN max(o.created_at) < clock_timestamp() - interval '365 days'
            THEN 'dormant'
        WHEN coalesce(
            sum(o.grand_total) FILTER (
                WHERE o.order_status <> 'cancelled'
            ),
            0
        ) >= 10000 THEN 'vip'
        ELSE 'active'
    END AS customer_segment
FROM app.customers AS c
JOIN app.accounts AS a
    ON a.account_id = c.account_id
LEFT JOIN app.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    a.account_name,
    a.organization_id;

REVOKE ALL ON ALL TABLES IN SCHEMA app FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app FROM PUBLIC;

GRANT SELECT ON app.organizations TO app_readonly;
GRANT SELECT ON app.regions TO app_readonly;
GRANT SELECT ON app.accounts TO app_readonly;
GRANT SELECT ON app.customers TO app_readonly;
GRANT SELECT ON app.products TO app_readonly;
GRANT SELECT ON app.orders TO app_readonly;
GRANT SELECT ON app.order_items TO app_readonly;
GRANT SELECT ON app.audit_events TO app_readonly;
GRANT SELECT ON app.v_product_inventory TO app_readonly;
GRANT SELECT ON app.v_customer_order_summary TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON app.organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.regions TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.order_items TO app_writer;
GRANT SELECT, INSERT ON app.audit_events TO app_writer;
GRANT SELECT ON app.v_product_inventory TO app_writer;
GRANT SELECT ON app.v_customer_order_summary TO app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;

COMMENT ON SCHEMA app IS 'Application data model and controlled reporting objects';
COMMENT ON TABLE app.organizations IS 'Top-level tenant and legal organization records';
COMMENT ON TABLE app.regions IS 'Geographic and operational organization regions';
COMMENT ON TABLE app.accounts IS 'Commercial and operational account records';
COMMENT ON TABLE app.customers IS 'Customer profiles associated with accounts';
COMMENT ON TABLE app.products IS 'Sellable products and inventory attributes';
COMMENT ON TABLE app.orders IS 'Customer order headers and financial totals';
COMMENT ON TABLE app.order_items IS 'Individual product lines belonging to orders';
COMMENT ON TABLE app.audit_events IS 'Append-only application audit records';