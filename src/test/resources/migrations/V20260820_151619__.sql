DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_setting (
    setting_id BIGSERIAL PRIMARY KEY,
    setting_key VARCHAR(160) NOT NULL UNIQUE,
    setting_value TEXT NOT NULL,
    description TEXT,
    is_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_key_nonempty
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_setting_value_nonempty
        CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    status VARCHAR(32) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    profile_score NUMERIC(8, 3) NOT NULL DEFAULT 0.000,
    metadata TEXT,
    CONSTRAINT customer_first_name_nonempty
        CHECK (length(btrim(first_name)) > 0),
    CONSTRAINT customer_last_name_nonempty
        CHECK (length(btrim(last_name)) > 0),
    CONSTRAINT customer_email_nonempty
        CHECK (length(btrim(email)) > 0),
    CONSTRAINT customer_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customer_profile_score_valid
        CHECK (profile_score >= 0.000 AND profile_score <= 100.000)
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    attributes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_name_nonempty
        CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT product_price_nonnegative
        CHECK (unit_price >= 0.00),
    CONSTRAINT product_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_currency_uppercase
        CHECK (currency_code = upper(currency_code))
);

CREATE TABLE customer_order (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(32) NOT NULL DEFAULT 'created',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    internal_note TEXT,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT customer_order_status_valid
        CHECK (order_status IN ('created', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_order_subtotal_nonnegative
        CHECK (subtotal_amount >= 0.00),
    CONSTRAINT customer_order_discount_nonnegative
        CHECK (discount_amount >= 0.00),
    CONSTRAINT customer_order_tax_nonnegative
        CHECK (tax_amount >= 0.00),
    CONSTRAINT customer_order_shipping_nonnegative
        CHECK (shipping_amount >= 0.00),
    CONSTRAINT customer_order_total_nonnegative
        CHECK (total_amount >= 0.00),
    CONSTRAINT customer_order_currency_uppercase
        CHECK (currency_code = upper(currency_code))
);

CREATE TABLE order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    sku_snapshot VARCHAR(80) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product(product_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative
        CHECK (unit_price >= 0.00),
    CONSTRAINT order_item_discount_nonnegative
        CHECK (discount_amount >= 0.00),
    CONSTRAINT order_item_tax_nonnegative
        CHECK (tax_amount >= 0.00),
    CONSTRAINT order_item_line_total_nonnegative
        CHECK (line_total >= 0.00),
    CONSTRAINT order_item_snapshot_nonempty
        CHECK (length(btrim(product_name_snapshot)) > 0)
);

CREATE TABLE payment (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    payment_reference VARCHAR(120) NOT NULL UNIQUE,
    provider_name VARCHAR(80) NOT NULL,
    payment_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response TEXT,
    attempted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    settled_at TIMESTAMPTZ,
    failure_reason TEXT,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id)
        ON DELETE CASCADE,
    CONSTRAINT payment_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_amount_positive
        CHECK (amount > 0.00),
    CONSTRAINT payment_currency_uppercase
        CHECK (currency_code = upper(currency_code)),
    CONSTRAINT payment_provider_nonempty
        CHECK (length(btrim(provider_name)) > 0)
);

CREATE TABLE notification (
    notification_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    notification_type VARCHAR(48) NOT NULL,
    delivery_channel VARCHAR(32) NOT NULL,
    delivery_status VARCHAR(32) NOT NULL DEFAULT 'queued',
    subject VARCHAR(240),
    message_body TEXT NOT NULL,
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at TIMESTAMPTZ,
    retry_count INTEGER NOT NULL DEFAULT 0,
    last_error TEXT,
    CONSTRAINT notification_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
        ON DELETE CASCADE,
    CONSTRAINT notification_channel_valid
        CHECK (delivery_channel IN ('email', 'sms', 'push', 'internal')),
    CONSTRAINT notification_status_valid
        CHECK (delivery_status IN ('queued', 'processing', 'sent', 'failed', 'cancelled')),
    CONSTRAINT notification_retry_nonnegative
        CHECK (retry_count >= 0),
    CONSTRAINT notification_message_nonempty
        CHECK (length(btrim(message_body)) > 0)
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_role VARCHAR(128) NOT NULL DEFAULT CURRENT_USER,
    event_name VARCHAR(160) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id VARCHAR(120),
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier VARCHAR(160),
    source_address VARCHAR(160),
    event_payload TEXT,
    CONSTRAINT audit_event_name_nonempty
        CHECK (length(btrim(event_name)) > 0),
    CONSTRAINT audit_event_entity_type_nonempty
        CHECK (length(btrim(entity_type)) > 0)
);

CREATE INDEX customer_status_registered_at_idx
    ON customer (status, registered_at DESC);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email));

CREATE INDEX product_available_name_idx
    ON product (is_available, product_name);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_id, order_status, placed_at DESC);

CREATE INDEX customer_order_placed_at_idx
    ON customer_order (placed_at DESC);

CREATE INDEX order_item_order_product_idx
    ON order_item (order_id, product_id);

CREATE INDEX payment_order_status_idx
    ON payment (order_id, payment_status);

CREATE INDEX notification_customer_status_idx
    ON notification (customer_id, delivery_status, scheduled_at);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_id, event_timestamp DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT SELECT ON application_setting TO app_reader;
GRANT SELECT ON customer TO app_reader;
GRANT SELECT ON product TO app_reader;
GRANT SELECT ON customer_order TO app_reader;
GRANT SELECT ON order_item TO app_reader;
GRANT SELECT ON payment TO app_reader;
GRANT SELECT ON notification TO app_reader;
GRANT SELECT ON audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON application_setting TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON notification TO app_writer;
GRANT SELECT, INSERT ON audit_event TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE application_setting_setting_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_order_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_item_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_payment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE notification_notification_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_writer;

GRANT app_reader TO app_writer;
GRANT ALL PRIVILEGES ON application_setting TO app_owner;
GRANT ALL PRIVILEGES ON customer TO app_owner;
GRANT ALL PRIVILEGES ON product TO app_owner;
GRANT ALL PRIVILEGES ON customer_order TO app_owner;
GRANT ALL PRIVILEGES ON order_item TO app_owner;
GRANT ALL PRIVILEGES ON payment TO app_owner;
GRANT ALL PRIVILEGES ON notification TO app_owner;
GRANT ALL PRIVILEGES ON audit_event TO app_owner;