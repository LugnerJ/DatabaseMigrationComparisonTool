DROP VIEW IF EXISTS analytics.customer_order_summary;
DROP VIEW IF EXISTS analytics.account_activity_summary;
DROP TABLE IF EXISTS analytics.audit_events;
DROP TABLE IF EXISTS analytics.order_items;
DROP TABLE IF EXISTS analytics.orders;
DROP TABLE IF EXISTS analytics.products;
DROP TABLE IF EXISTS analytics.customers;
DROP TABLE IF EXISTS analytics.accounts;
DROP TABLE IF EXISTS analytics.organizations;
DROP ROLE IF EXISTS analytics_readonly;
DROP ROLE IF EXISTS analytics_writer;
DROP ROLE IF EXISTS analytics_owner;
CREATE ROLE analytics_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;
CREATE ROLE analytics_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;
CREATE ROLE analytics_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;
CREATE SCHEMA IF NOT EXISTS analytics;
GRANT USAGE ON SCHEMA analytics TO analytics_writer;
GRANT USAGE ON SCHEMA analytics TO analytics_readonly;
GRANT CREATE ON SCHEMA analytics TO analytics_writer;
CREATE TABLE analytics.organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(64) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    industry varchar(120),
    country_code char(2),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE analytics.accounts (
    account_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES analytics.organizations (organization_id),
    account_code varchar(80) NOT NULL,
    account_name varchar(200) NOT NULL,
    account_type varchar(40) NOT NULL,
    billing_email varchar(320),
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    current_balance numeric(18,2) NOT NULL DEFAULT 0,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    opened_on date NOT NULL DEFAULT current_date,
    closed_on date,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (organization_id, account_code)
);
CREATE TABLE analytics.customers (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES analytics.organizations (organization_id),
    account_id bigint
        REFERENCES analytics.accounts (account_id),
    external_customer_key varchar(120) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    preferred_language varchar(20) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_seen_at timestamptz,
    UNIQUE (organization_id, external_customer_key),
    UNIQUE (organization_id, email_address)
);
CREATE TABLE analytics.products (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES analytics.organizations (organization_id),
    product_sku varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(100),
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (organization_id, product_sku)
);
CREATE TABLE analytics.orders (
    order_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES analytics.organizations (organization_id),
    customer_id bigint NOT NULL
        REFERENCES analytics.customers (customer_id),
    order_number varchar(80) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz NOT NULL DEFAULT now(),
    shipped_at timestamptz,
    delivered_at timestamptz,
    cancelled_at timestamptz,
    UNIQUE (organization_id, order_number)
);
CREATE TABLE analytics.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES analytics.orders (order_id),
    product_id bigint NOT NULL
        REFERENCES analytics.products (product_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    item_status varchar(30) NOT NULL DEFAULT 'open',
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (order_id, line_number)
);
CREATE TABLE analytics.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES analytics.organizations (organization_id),
    account_id bigint
        REFERENCES analytics.accounts (account_id),
    customer_id bigint
        REFERENCES analytics.customers (customer_id),
    event_category varchar(80) NOT NULL,
    event_action varchar(120) NOT NULL,
    event_source varchar(120) NOT NULL,
    actor_identifier varchar(200),
    request_identifier varchar(200),
    event_message text,
    event_data text,
    occurred_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX organizations_active_idx
    ON analytics.organizations (is_active, organization_name);
CREATE INDEX accounts_organization_status_idx
    ON analytics.accounts (organization_id, account_status, account_name);
CREATE INDEX customers_organization_status_idx
    ON analytics.customers (organization_id, customer_status, last_name, first_name);
CREATE INDEX customers_email_lookup_idx
    ON analytics.customers (lower(email_address));
CREATE INDEX products_organization_category_idx
    ON analytics.products (organization_id, product_category, is_discontinued);
CREATE INDEX products_available_inventory_idx
    ON analytics.products (organization_id, inventory_quantity, reorder_threshold);
CREATE INDEX orders_customer_date_idx
    ON analytics.orders (customer_id, placed_at DESC);
CREATE INDEX orders_organization_status_date_idx
    ON analytics.orders (organization_id, order_status, placed_at DESC);
CREATE INDEX orders_payment_status_idx
    ON analytics.orders (organization_id, payment_status, placed_at);
CREATE INDEX order_items_product_idx
    ON analytics.order_items (product_id, created_at DESC);
CREATE INDEX audit_events_organization_time_idx
    ON analytics.audit_events (organization_id, occurred_at DESC);
CREATE INDEX audit_events_category_action_idx
    ON analytics.audit_events (event_category, event_action, occurred_at DESC);
CREATE VIEW analytics.customer_order_summary AS
SELECT
    c.customer_id,
    c.organization_id,
    c.external_customer_key,
    c.first_name,
    c.last_name,
    c.email_address,
    c.customer_status,
    count(o.order_id)::bigint AS order_count,
    count(o.order_id) FILTER (
        WHERE o.order_status = 'completed'
    )::bigint AS completed_order_count,
    coalesce(sum(o.total_amount), 0::numeric) AS lifetime_order_value,
    coalesce(avg(o.total_amount), 0::numeric) AS average_order_value,
    max(o.placed_at) AS most_recent_order_at,
    min(o.placed_at) AS first_order_at,
    coalesce(
        sum(
            CASE
                WHEN o.order_status IN ('pending', 'processing', 'confirmed')
                THEN o.total_amount
                ELSE 0::numeric
            END
        ),
        0::numeric
    ) AS open_order_value
FROM analytics.customers AS c
LEFT JOIN analytics.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.organization_id,
    c.external_customer_key,
    c.first_name,
    c.last_name,
    c.email_address,
    c.customer_status;
CREATE VIEW analytics.account_activity_summary AS
SELECT
    a.account_id,
    a.organization_id,
    a.account_code,
    a.account_name,
    a.account_type,
    a.account_status,
    a.credit_limit,
    a.current_balance,
    count(DISTINCT c.customer_id)::bigint AS customer_count,
    count(DISTINCT o.order_id)::bigint AS order_count,
    coalesce(sum(o.total_amount), 0::numeric) AS aggregate_order_value,
    coalesce(
        sum(
            CASE
                WHEN o.payment_status = 'paid'
                THEN o.total_amount
                ELSE 0::numeric
            END
        ),
        0::numeric
    ) AS paid_order_value,
    coalesce(
        sum(
            CASE
                WHEN o.payment_status IN ('unpaid', 'partially_paid')
                THEN o.total_amount
                ELSE 0::numeric
            END
        ),
        0::numeric
    ) AS outstanding_order_value,
    max(o.placed_at) AS latest_order_at
FROM analytics.accounts AS a
LEFT JOIN analytics.customers AS c
    ON c.account_id = a.account_id
LEFT JOIN analytics.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    a.account_id,
    a.organization_id,
    a.account_code,
    a.account_name,
    a.account_type,
    a.account_status,
    a.credit_limit,
    a.current_balance;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO analytics_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA analytics TO analytics_writer;
GRANT SELECT ON analytics.customer_order_summary TO analytics_readonly;
GRANT SELECT ON analytics.account_activity_summary TO analytics_readonly;
GRANT SELECT ON analytics.customer_order_summary TO analytics_writer;
GRANT SELECT ON analytics.account_activity_summary TO analytics_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_writer;
REVOKE ALL ON ALL TABLES IN SCHEMA analytics FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA analytics FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO analytics_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA analytics TO analytics_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_writer;
GRANT analytics_owner TO analytics_writer;
GRANT analytics_owner TO analytics_readonly;