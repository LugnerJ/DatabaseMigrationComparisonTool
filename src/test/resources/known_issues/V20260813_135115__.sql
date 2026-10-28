BEGIN;

DROP VIEW IF EXISTS app_core.v_customer_account_summary;
DROP VIEW IF EXISTS app_core.v_order_revenue;
DROP FUNCTION IF EXISTS app_core.calculate_order_total(bigint);
DROP FUNCTION IF EXISTS app_core.calculate_customer_balance(bigint);
DROP TABLE IF EXISTS app_core.audit_event;
DROP TABLE IF EXISTS app_core.payment_transaction;
DROP TABLE IF EXISTS app_core.order_item;
DROP TABLE IF EXISTS app_core.sales_order;
DROP TABLE IF EXISTS app_core.product_catalog;
DROP TABLE IF EXISTS app_core.customer_account;
DROP TABLE IF EXISTS app_core.customer_profile;
DROP TABLE IF EXISTS app_core.application_setting;

CREATE SCHEMA IF NOT EXISTS app_core;

CREATE TABLE app_core.application_setting (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text,
    setting_group varchar(80) NOT NULL,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE app_core.customer_profile (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    given_name varchar(120) NOT NULL,
    family_name varchar(120) NOT NULL,
    display_name varchar(260) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE app_core.customer_account (
    account_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES app_core.customer_profile(customer_id),
    account_number varchar(64) NOT NULL UNIQUE,
    account_status varchar(32) NOT NULL DEFAULT 'open',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    current_balance numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    opened_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamptz,
    account_notes text,
    account_metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE app_core.product_catalog (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(120) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0.00000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    available_from timestamptz,
    discontinued_at timestamptz,
    product_attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    search_terms text[] NOT NULL DEFAULT ARRAY[]::text[]
);

CREATE TABLE app_core.sales_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES app_core.customer_profile(customer_id),
    account_id bigint REFERENCES app_core.customer_account(account_id),
    order_number varchar(72) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    billing_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    shipping_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    order_notes text
);

CREATE TABLE app_core.order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES app_core.sales_order(order_id),
    product_id bigint NOT NULL REFERENCES app_core.product_catalog(product_id),
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1.0000,
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0.00000,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL DEFAULT 0.00,
    item_description text,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    UNIQUE (order_id, line_number)
);

CREATE TABLE app_core.payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES app_core.sales_order(order_id),
    account_id bigint REFERENCES app_core.customer_account(account_id),
    transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(40) NOT NULL,
    transaction_status varchar(32) NOT NULL DEFAULT 'initiated',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    initiated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamptz,
    failure_reason text
);

CREATE TABLE app_core.audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_name varchar(120) NOT NULL,
    actor_identifier varchar(180),
    request_identifier varchar(180),
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    source_ip_text varchar(64),
    correlation_tags text[] NOT NULL DEFAULT ARRAY[]::text[]
);

CREATE INDEX customer_profile_status_idx
    ON app_core.customer_profile (customer_status, registered_at);

CREATE INDEX customer_account_customer_idx
    ON app_core.customer_account (customer_id, account_status);

CREATE INDEX product_catalog_category_idx
    ON app_core.product_catalog (product_category, is_active);

CREATE INDEX product_catalog_search_terms_idx
    ON app_core.product_catalog USING gin (search_terms);

CREATE INDEX sales_order_customer_status_idx
    ON app_core.sales_order (customer_id, order_status, placed_at);

CREATE INDEX sales_order_account_idx
    ON app_core.sales_order (account_id, placed_at);

CREATE INDEX order_item_product_idx
    ON app_core.order_item (product_id, order_id);

CREATE INDEX payment_transaction_order_idx
    ON app_core.payment_transaction (order_id, transaction_status);

CREATE INDEX audit_event_entity_idx
    ON app_core.audit_event (entity_type, entity_id, event_timestamp);

CREATE OR REPLACE FUNCTION app_core.calculate_order_total(input_order_id bigint)
RETURNS numeric(18,2)
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(
        ROUND(
            SUM(
                COALESCE(oi.quantity, 0::numeric)
                * COALESCE(oi.unit_price, 0::numeric)
                - COALESCE(oi.discount_amount, 0::numeric)
                + ROUND(
                    (
                        COALESCE(oi.quantity, 0::numeric)
                        * COALESCE(oi.unit_price, 0::numeric)
                        - COALESCE(oi.discount_amount, 0::numeric)
                    )
                    * COALESCE(oi.tax_rate, 0::numeric),
                    2
                )
            ),
            2
        ),
        0.00
    )
    FROM app_core.order_item AS oi
    WHERE oi.order_id = input_order_id;
$function$;

CREATE OR REPLACE FUNCTION app_core.calculate_customer_balance(input_customer_id bigint)
RETURNS numeric(18,2)
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(
        (
            SELECT SUM(COALESCE(so.total_amount, 0.00))
            FROM app_core.sales_order AS so
            WHERE so.customer_id = input_customer_id
              AND so.order_status IN ('pending', 'confirmed', 'fulfilled')
        ),
        0.00
    )
    -
    COALESCE(
        (
            SELECT SUM(COALESCE(pt.amount, 0.00))
            FROM app_core.payment_transaction AS pt
            INNER JOIN app_core.sales_order AS so
                ON so.order_id = pt.order_id
            WHERE so.customer_id = input_customer_id
              AND pt.transaction_status = 'completed'
        ),
        0.00
    );
$function$;

CREATE VIEW app_core.v_order_revenue AS
SELECT
    so.order_id,
    so.order_number,
    so.customer_id,
    cp.display_name AS customer_display_name,
    so.order_status,
    so.order_currency,
    so.subtotal_amount,
    so.tax_amount,
    so.discount_amount,
    so.shipping_amount,
    so.total_amount,
    COALESCE(SUM(oi.quantity), 0::numeric) AS total_units,
    COUNT(oi.order_item_id) AS item_count,
    so.placed_at,
    so.fulfilled_at
FROM app_core.sales_order AS so
INNER JOIN app_core.customer_profile AS cp
    ON cp.customer_id = so.customer_id
LEFT JOIN app_core.order_item AS oi
    ON oi.order_id = so.order_id
GROUP BY
    so.order_id,
    so.order_number,
    so.customer_id,
    cp.display_name,
    so.order_status,
    so.order_currency,
    so.subtotal_amount,
    so.tax_amount,
    so.discount_amount,
    so.shipping_amount,
    so.total_amount,
    so.placed_at,
    so.fulfilled_at;

CREATE VIEW app_core.v_customer_account_summary AS
SELECT
    cp.customer_id,
    cp.external_reference,
    cp.display_name,
    cp.email_address,
    cp.customer_status,
    COUNT(DISTINCT ca.account_id) AS account_count,
    COALESCE(SUM(ca.current_balance), 0.00) AS aggregate_balance,
    COALESCE(SUM(ca.credit_limit), 0.00) AS aggregate_credit_limit,
    COUNT(DISTINCT so.order_id) AS order_count,
    COALESCE(SUM(so.total_amount), 0.00) AS aggregate_order_value,
    MAX(so.placed_at) AS latest_order_at
FROM app_core.customer_profile AS cp
LEFT JOIN app_core.customer_account AS ca
    ON ca.customer_id = cp.customer_id
LEFT JOIN app_core.sales_order AS so
    ON so.customer_id = cp.customer_id
GROUP BY
    cp.customer_id,
    cp.external_reference,
    cp.display_name,
    cp.email_address,
    cp.customer_status;

COMMIT;

BEGIN;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_api;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_api
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA app_core TO app_api;
GRANT USAGE ON SCHEMA app_core TO app_reporting;

GRANT SELECT, INSERT, UPDATE ON
    app_core.customer_profile,
    app_core.customer_account,
    app_core.sales_order,
    app_core.order_item,
    app_core.payment_transaction,
    app_core.audit_event
TO app_api;

GRANT SELECT ON
    app_core.application_setting,
    app_core.product_catalog,
    app_core.v_order_revenue,
    app_core.v_customer_account_summary
TO app_api;

GRANT SELECT ON
    app_core.customer_profile,
    app_core.customer_account,
    app_core.product_catalog,
    app_core.sales_order,
    app_core.order_item,
    app_core.payment_transaction,
    app_core.audit_event,
    app_core.application_setting,
    app_core.v_order_revenue,
    app_core.v_customer_account_summary
TO app_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_api;
GRANT EXECUTE ON FUNCTION app_core.calculate_order_total(bigint) TO app_api;
GRANT EXECUTE ON FUNCTION app_core.calculate_customer_balance(bigint) TO app_api;
GRANT EXECUTE ON FUNCTION app_core.calculate_order_total(bigint) TO app_reporting;
GRANT EXECUTE ON FUNCTION app_core.calculate_customer_balance(bigint) TO app_reporting;

REVOKE ALL ON app_core.application_setting FROM app_api;
GRANT SELECT (setting_key, setting_value, setting_group, is_sensitive, created_at, updated_at, metadata)
ON app_core.application_setting
TO app_api;

GRANT app_api TO app_owner;
GRANT app_reporting TO app_owner;

COMMIT;

BEGIN;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.application_setting
TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.customer_profile
TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.customer_account
TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.product_catalog
TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.sales_order
TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.order_item
TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.payment_transaction
TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
ON app_core.audit_event
TO app_owner;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_owner;
GRANT ALL PRIVILEGES ON app_core.v_order_revenue TO app_owner;
GRANT ALL PRIVILEGES ON app_core.v_customer_account_summary TO app_owner;
GRANT ALL PRIVILEGES ON FUNCTION app_core.calculate_order_total(bigint) TO app_owner;
GRANT ALL PRIVILEGES ON FUNCTION app_core.calculate_customer_balance(bigint) TO app_owner;

COMMIT;