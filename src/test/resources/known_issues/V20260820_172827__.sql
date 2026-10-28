DROP VIEW IF EXISTS audit_event CASCADE;
DROP VIEW IF EXISTS order_summary CASCADE;
DROP VIEW IF EXISTS customer_profile CASCADE;
DROP TABLE IF EXISTS audit_event RESTRICT;
DROP TABLE IF EXISTS order_item RESTRICT;
DROP TABLE IF EXISTS customer_order RESTRICT;
DROP TABLE IF EXISTS product_catalog RESTRICT;
DROP TABLE IF EXISTS customer_account RESTRICT;
DROP TABLE IF EXISTS application_setting RESTRICT;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS
    CONNECTION LIMIT 10;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    CONNECTION LIMIT 25;

CREATE TABLE application_setting (
    setting_key varchar(150) PRIMARY KEY,
    setting_value text NOT NULL,
    value_type varchar(30) NOT NULL DEFAULT 'text',
    description text NOT NULL DEFAULT '',
    is_secret boolean NOT NULL DEFAULT false,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_key_format
        CHECK (
            setting_key = lower(setting_key)
            AND setting_key ~ '^[a-z][a-z0-9_.-]{2,149}$'
        ),
    CONSTRAINT application_setting_type_valid
        CHECK (
            value_type IN ('text', 'integer', 'decimal', 'boolean', 'timestamp')
        ),
    CONSTRAINT application_setting_description_length
        CHECK (char_length(description) <= 4000),
    CONSTRAINT application_setting_secret_consistency
        CHECK (NOT is_secret OR char_length(setting_value) > 0)
);

CREATE TABLE customer_account (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    phone_number varchar(40),
    account_status varchar(20) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    risk_score numeric(7,4) NOT NULL DEFAULT 0,
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0,
    metadata text NOT NULL DEFAULT '',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customer_account_reference_format
        CHECK (
            external_reference ~ '^[A-Z0-9][A-Z0-9_-]{5,79}$'
        ),
    CONSTRAINT customer_account_email_format
        CHECK (
            position('@' IN email_address) > 1
            AND position('.' IN substring(email_address FROM position('@' IN email_address) + 1)) > 1
        ),
    CONSTRAINT customer_account_display_name_length
        CHECK (char_length(btrim(display_name)) BETWEEN 2 AND 200),
    CONSTRAINT customer_account_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed', 'pending')),
    CONSTRAINT customer_account_risk_range
        CHECK (risk_score >= 0 AND risk_score <= 100),
    CONSTRAINT customer_account_value_range
        CHECK (lifetime_value >= 0),
    CONSTRAINT customer_account_last_seen_valid
        CHECK (last_seen_at IS NULL OR last_seen_at >= registered_at)
);

CREATE TABLE product_catalog (
    product_id bigint PRIMARY KEY,
    sku varchar(60) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text NOT NULL DEFAULT '',
    category_code varchar(50) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    available_quantity bigint NOT NULL DEFAULT 0,
    reorder_threshold bigint NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    effective_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamptz,
    CONSTRAINT product_catalog_sku_format
        CHECK (sku = upper(sku) AND sku ~ '^[A-Z0-9][A-Z0-9_-]{2,59}$'),
    CONSTRAINT product_catalog_name_length
        CHECK (char_length(btrim(product_name)) BETWEEN 2 AND 240),
    CONSTRAINT product_catalog_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_catalog_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_catalog_quantity_valid
        CHECK (available_quantity >= 0 AND reorder_threshold >= 0),
    CONSTRAINT product_catalog_effective_window
        CHECK (effective_until IS NULL OR effective_until > effective_from)
);

CREATE TABLE customer_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer_account(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    order_number varchar(50) NOT NULL UNIQUE,
    order_status varchar(25) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text NOT NULL DEFAULT '',
    CONSTRAINT customer_order_number_format
        CHECK (order_number ~ '^ORD-[0-9]{8,20}$'),
    CONSTRAINT customer_order_status_valid
        CHECK (order_status IN ('draft', 'placed', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT customer_order_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_total_calculation
        CHECK (
            total_amount = round(subtotal_amount + tax_amount - discount_amount, 2)
            AND discount_amount <= subtotal_amount + tax_amount
        ),
    CONSTRAINT customer_order_timeline_valid
        CHECK (
            (fulfilled_at IS NULL OR placed_at IS NOT NULL AND fulfilled_at >= placed_at)
            AND (cancelled_at IS NULL OR placed_at IS NULL OR cancelled_at >= placed_at)
        )
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES customer_order(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    product_id bigint NOT NULL
        REFERENCES product_catalog(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    item_description varchar(500) NOT NULL DEFAULT '',
    CONSTRAINT order_item_order_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_item_line_number_valid
        CHECK (line_number BETWEEN 1 AND 100000),
    CONSTRAINT order_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_item_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid
        CHECK (discount_amount >= 0 AND discount_amount <= quantity * unit_price),
    CONSTRAINT order_item_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_calculation
        CHECK (
            line_total = round(quantity * unit_price - discount_amount + tax_amount, 2)
            AND line_total >= 0
        ),
    CONSTRAINT order_item_description_length
        CHECK (char_length(item_description) <= 500)
);

CREATE TABLE audit_event (
    audit_id bigint PRIMARY KEY,
    event_identifier uuid NOT NULL UNIQUE,
    actor_role varchar(128) NOT NULL,
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(200) NOT NULL,
    action_name varchar(40) NOT NULL,
    event_payload text NOT NULL DEFAULT '',
    request_identifier varchar(120),
    client_address inet,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    retention_until date,
    CONSTRAINT audit_event_action_valid
        CHECK (action_name IN ('create', 'read', 'update', 'delete', 'login', 'export')),
    CONSTRAINT audit_event_entity_valid
        CHECK (entity_name ~ '^[a-z_][a-z0-9_]{0,127}$'),
    CONSTRAINT audit_event_identifier_valid
        CHECK (char_length(btrim(entity_identifier)) BETWEEN 1 AND 200),
    CONSTRAINT audit_event_payload_size
        CHECK (char_length(event_payload) <= 200000),
    CONSTRAINT audit_event_retention_valid
        CHECK (retention_until IS NULL OR retention_until >= occurred_at::date)
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, registered_at DESC);

CREATE INDEX customer_account_last_seen_idx
    ON customer_account (last_seen_at DESC)
    WHERE last_seen_at IS NOT NULL;

CREATE INDEX product_catalog_category_active_idx
    ON product_catalog (category_code, is_active, product_name);

CREATE INDEX customer_order_customer_time_idx
    ON customer_order (customer_id, placed_at DESC NULLS LAST);

CREATE INDEX customer_order_status_time_idx
    ON customer_order (order_status, placed_at DESC NULLS LAST);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_identifier, occurred_at DESC);

CREATE INDEX audit_event_actor_action_idx
    ON audit_event (actor_role, action_name, occurred_at DESC);

REVOKE ALL PRIVILEGES ON TABLE application_setting FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_account FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_catalog FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_order FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;

GRANT SELECT ON TABLE customer_account TO reporting_reader;
GRANT SELECT ON TABLE product_catalog TO reporting_reader;
GRANT SELECT ON TABLE customer_order TO reporting_reader;
GRANT SELECT ON TABLE order_item TO reporting_reader;
GRANT SELECT ON TABLE audit_event TO reporting_reader;

GRANT SELECT ON TABLE application_setting TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_account TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_catalog TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_order TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO application_writer;
GRANT SELECT, INSERT ON TABLE audit_event TO application_writer;

GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO application_writer;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON TABLE application_setting FROM reporting_reader;
REVOKE DELETE ON TABLE customer_account FROM application_writer;
REVOKE DELETE ON TABLE product_catalog FROM application_writer;
REVOKE DELETE ON TABLE customer_order FROM application_writer;
REVOKE DELETE ON TABLE order_item FROM application_writer;

COMMENT ON TABLE customer_account IS 'Canonical customer identity and account lifecycle records';
COMMENT ON TABLE product_catalog IS 'Sellable products and their current inventory state';
COMMENT ON TABLE customer_order IS 'Customer order headers with monetary reconciliation fields';
COMMENT ON TABLE order_item IS 'Individual product lines belonging to customer orders';
COMMENT ON TABLE audit_event IS 'Immutable application activity records';
COMMENT ON COLUMN customer_order.total_amount IS 'Rounded subtotal plus tax minus discount';
COMMENT ON COLUMN audit_event.event_payload IS 'Serialized event details retained for operational analysis';