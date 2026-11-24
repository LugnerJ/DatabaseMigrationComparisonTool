DROP VIEW IF EXISTS app.customer_activity_summary;
DROP VIEW IF EXISTS app.order_financial_summary;
DROP VIEW IF EXISTS app.product_inventory_summary;

DROP TABLE IF EXISTS app.audit_events;
DROP TABLE IF EXISTS app.payment_transactions;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.customers;
DROP TABLE IF EXISTS app.accounts;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_operator;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE SCHEMA IF NOT EXISTS app;

REVOKE ALL ON SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_operator;
GRANT USAGE ON SCHEMA app TO app_reporting;
GRANT ALL ON SCHEMA app TO app_owner;

CREATE TABLE app.accounts (
    account_id bigint PRIMARY KEY,
    account_code varchar(40) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    billing_email varchar(320),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata text,
    CONSTRAINT accounts_status_allowed
        CHECK (account_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT accounts_currency_length
        CHECK (length(preferred_currency) = 3)
);

CREATE TABLE app.customers (
    customer_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    external_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'prospect',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    notes text,
    CONSTRAINT customers_account_fk
        FOREIGN KEY (account_id)
        REFERENCES app.accounts (account_id),
    CONSTRAINT customers_status_allowed
        CHECK (customer_status IN ('prospect', 'active', 'blocked', 'archived')),
    CONSTRAINT customers_email_nonempty
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customers_name_nonempty
        CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0)
);

CREATE TABLE app.products (
    product_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120),
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    available_quantity numeric(18,4) NOT NULL DEFAULT 0,
    reserved_quantity numeric(18,4) NOT NULL DEFAULT 0,
    product_status varchar(30) NOT NULL DEFAULT 'available',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    discontinued_at timestamptz,
    CONSTRAINT products_account_fk
        FOREIGN KEY (account_id)
        REFERENCES app.accounts (account_id),
    CONSTRAINT products_account_sku_unique
        UNIQUE (account_id, sku),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_quantity_nonnegative
        CHECK (available_quantity >= 0 AND reserved_quantity >= 0),
    CONSTRAINT products_status_allowed
        CHECK (product_status IN ('available', 'restricted', 'discontinued'))
);

CREATE TABLE app.orders (
    order_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,4) NOT NULL DEFAULT 0,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_account_fk
        FOREIGN KEY (account_id)
        REFERENCES app.accounts (account_id),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES app.customers (customer_id),
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (
            total_amount =
            subtotal_amount
            - discount_amount
            + tax_amount
            + shipping_amount
        )
);

CREATE TABLE app.order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_position integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL,
    item_description varchar(500),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES app.orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES app.products (product_id),
    CONSTRAINT order_items_position_unique
        UNIQUE (order_id, item_position),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative
        CHECK (unit_price >= 0 AND discount_amount >= 0 AND tax_amount >= 0),
    CONSTRAINT order_items_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE app.payment_transactions (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'initiated',
    amount numeric(18,4) NOT NULL,
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES app.orders (order_id),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payments_status_allowed
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded'))
);

CREATE TABLE app.audit_events (
    audit_event_id bigint PRIMARY KEY,
    account_id bigint,
    customer_id bigint,
    actor_name varchar(200) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_text varchar(80),
    event_payload text,
    CONSTRAINT audit_account_fk
        FOREIGN KEY (account_id)
        REFERENCES app.accounts (account_id),
    CONSTRAINT audit_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES app.customers (customer_id),
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_entity_type_nonempty
        CHECK (length(btrim(entity_type)) > 0)
);

CREATE INDEX accounts_status_idx
    ON app.accounts (account_status, created_at);

CREATE INDEX customers_account_status_idx
    ON app.customers (account_id, customer_status, registered_at);

CREATE INDEX customers_email_lower_idx
    ON app.customers (lower(email));

CREATE INDEX products_account_category_idx
    ON app.products (account_id, category_name, product_status);

CREATE INDEX products_inventory_idx
    ON app.products (account_id, available_quantity, reserved_quantity);

CREATE INDEX orders_account_status_date_idx
    ON app.orders (account_id, order_status, created_at DESC);

CREATE INDEX orders_customer_date_idx
    ON app.orders (customer_id, created_at DESC);

CREATE INDEX order_items_product_idx
    ON app.order_items (product_id, order_id);

CREATE INDEX payments_order_status_idx
    ON app.payment_transactions (order_id, payment_status, created_at DESC);

CREATE INDEX audit_account_timestamp_idx
    ON app.audit_events (account_id, event_timestamp DESC);

CREATE VIEW app.customer_activity_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    count(DISTINCT o.order_id) AS order_count,
    coalesce(sum(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0) AS lifetime_value,
    max(o.created_at) AS last_order_at,
    max(a.event_timestamp) AS last_audit_event_at,
    CASE
        WHEN count(DISTINCT o.order_id) = 0 THEN 'no_orders'
        WHEN max(o.created_at) >= CURRENT_TIMESTAMP - INTERVAL '30 days' THEN 'recent'
        WHEN max(o.created_at) >= CURRENT_TIMESTAMP - INTERVAL '180 days' THEN 'active'
        ELSE 'inactive'
    END AS activity_segment
FROM app.customers AS c
LEFT JOIN app.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN app.audit_events AS a
    ON a.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status;

CREATE VIEW app.order_financial_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.account_id,
    o.customer_id,
    o.order_status,
    o.created_at,
    o.placed_at,
    count(oi.order_item_id) AS item_count,
    coalesce(sum(oi.quantity), 0) AS total_units,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    coalesce(sum(pt.amount) FILTER (WHERE pt.payment_status = 'captured'), 0) AS captured_amount,
    o.total_amount
        - coalesce(sum(pt.amount) FILTER (WHERE pt.payment_status = 'captured'), 0) AS outstanding_amount,
    CASE
        WHEN o.total_amount = 0 THEN 'zero_value'
        WHEN coalesce(sum(pt.amount) FILTER (WHERE pt.payment_status = 'captured'), 0) >= o.total_amount
            THEN 'paid'
        WHEN coalesce(sum(pt.amount) FILTER (WHERE pt.payment_status = 'captured'), 0) > 0
            THEN 'partially_paid'
        ELSE 'unpaid'
    END AS collection_status
FROM app.orders AS o
LEFT JOIN app.order_items AS oi
    ON oi.order_id = o.order_id
LEFT JOIN app.payment_transactions AS pt
    ON pt.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.account_id,
    o.customer_id,
    o.order_status,
    o.created_at,
    o.placed_at,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount;

CREATE VIEW app.product_inventory_summary AS
SELECT
    p.product_id,
    p.account_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.product_status,
    p.unit_price,
    p.available_quantity,
    p.reserved_quantity,
    p.available_quantity - p.reserved_quantity AS sellable_quantity,
    coalesce(sum(oi.quantity), 0) AS quantity_ordered,
    count(DISTINCT oi.order_id) AS order_count,
    CASE
        WHEN p.product_status = 'discontinued' THEN 'discontinued'
        WHEN p.available_quantity - p.reserved_quantity <= 0 THEN 'out_of_stock'
        WHEN p.available_quantity - p.reserved_quantity <= 10 THEN 'low_stock'
        ELSE 'in_stock'
    END AS inventory_status
FROM app.products AS p
LEFT JOIN app.order_items AS oi
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.account_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.product_status,
    p.unit_price,
    p.available_quantity,
    p.reserved_quantity;

ALTER TABLE app.accounts OWNER TO app_owner;
ALTER TABLE app.customers OWNER TO app_owner;
ALTER TABLE app.products OWNER TO app_owner;
ALTER TABLE app.orders OWNER TO app_owner;
ALTER TABLE app.order_items OWNER TO app_owner;
ALTER TABLE app.payment_transactions OWNER TO app_owner;
ALTER TABLE app.audit_events OWNER TO app_owner;

GRANT SELECT, INSERT, UPDATE ON app.accounts TO app_operator;
GRANT SELECT, INSERT, UPDATE ON app.customers TO app_operator;
GRANT SELECT, INSERT, UPDATE ON app.products TO app_operator;
GRANT SELECT, INSERT, UPDATE ON app.orders TO app_operator;
GRANT SELECT, INSERT, UPDATE ON app.order_items TO app_operator;
GRANT SELECT, INSERT, UPDATE ON app.payment_transactions TO app_operator;
GRANT SELECT, INSERT ON app.audit_events TO app_operator;

GRANT SELECT ON app.accounts TO app_reporting;
GRANT SELECT ON app.customers TO app_reporting;
GRANT SELECT ON app.products TO app_reporting;
GRANT SELECT ON app.orders TO app_reporting;
GRANT SELECT ON app.order_items TO app_reporting;
GRANT SELECT ON app.payment_transactions TO app_reporting;
GRANT SELECT ON app.audit_events TO app_reporting;
GRANT SELECT ON app.customer_activity_summary TO app_reporting;
GRANT SELECT ON app.order_financial_summary TO app_reporting;
GRANT SELECT ON app.product_inventory_summary TO app_reporting;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_owner;
REVOKE INSERT, UPDATE, DELETE ON app.customer_activity_summary FROM PUBLIC;
REVOKE INSERT, UPDATE, DELETE ON app.order_financial_summary FROM PUBLIC;
REVOKE INSERT, UPDATE, DELETE ON app.product_inventory_summary FROM PUBLIC;