DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_service_user;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_admin_role;

DROP TABLE IF EXISTS app_audit_events;
DROP TABLE IF EXISTS app_notifications;
DROP TABLE IF EXISTS app_payment_transactions;
DROP TABLE IF EXISTS app_order_items;
DROP TABLE IF EXISTS app_orders;
DROP TABLE IF EXISTS app_products;
DROP TABLE IF EXISTS app_categories;
DROP TABLE IF EXISTS app_addresses;
DROP TABLE IF EXISTS app_customers;
DROP TABLE IF EXISTS app_organizations;

CREATE ROLE app_admin_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_readonly_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_service_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_reporting_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(64) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    industry VARCHAR(120),
    tax_identifier VARCHAR(100),
    billing_email VARCHAR(320),
    contact_phone VARCHAR(40),
    website_url TEXT,
    employee_count INTEGER,
    annual_revenue NUMERIC(18,2),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_organizations_employee_count_check CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT app_organizations_revenue_check CHECK (annual_revenue IS NULL OR annual_revenue >= 0)
);

CREATE TABLE app_customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_organizations (organization_id),
    external_customer_key VARCHAR(120) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    middle_name VARCHAR(120),
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    normalized_email VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    preferred_locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    risk_score NUMERIC(8,3),
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_customers_status_check CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT app_customers_risk_score_check CHECK (risk_score IS NULL OR (risk_score >= 0 AND risk_score <= 100))
);

CREATE TABLE app_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app_customers (customer_id),
    address_type VARCHAR(30) NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    delivery_instructions TEXT,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_addresses_type_check CHECK (address_type IN ('billing', 'shipping', 'other'))
);

CREATE TABLE app_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES app_categories (category_id),
    category_code VARCHAR(80) NOT NULL UNIQUE,
    category_name VARCHAR(180) NOT NULL,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_categories_display_order_check CHECK (display_order >= 0)
);

CREATE TABLE app_products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_organizations (organization_id),
    category_id BIGINT REFERENCES app_categories (category_id),
    product_sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    available_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    weight_grams NUMERIC(12,3),
    product_status VARCHAR(30) NOT NULL DEFAULT 'active',
    attributes JSONB,
    launched_on DATE,
    discontinued_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_products_price_check CHECK (unit_price >= 0),
    CONSTRAINT app_products_quantity_check CHECK (available_quantity >= 0),
    CONSTRAINT app_products_reorder_check CHECK (reorder_threshold >= 0),
    CONSTRAINT app_products_weight_check CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT app_products_status_check CHECK (product_status IN ('draft', 'active', 'archived', 'discontinued'))
);

CREATE TABLE app_orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_organizations (organization_id),
    customer_id BIGINT NOT NULL REFERENCES app_customers (customer_id),
    shipping_address_id BIGINT REFERENCES app_addresses (address_id),
    billing_address_id BIGINT REFERENCES app_addresses (address_id),
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    customer_note TEXT,
    internal_note TEXT,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_orders_status_check CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT app_orders_payment_status_check CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT app_orders_fulfillment_status_check CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT app_orders_amounts_check CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    )
);

CREATE TABLE app_order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_orders (order_id),
    product_id BIGINT NOT NULL REFERENCES app_products (product_id),
    product_sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL,
    fulfillment_status VARCHAR(30) NOT NULL DEFAULT 'unfulfilled',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT app_order_items_unit_price_check CHECK (unit_price >= 0),
    CONSTRAINT app_order_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT app_order_items_tax_check CHECK (tax_amount >= 0),
    CONSTRAINT app_order_items_total_check CHECK (line_total >= 0),
    CONSTRAINT app_order_items_status_check CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned'))
);

CREATE TABLE app_payment_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_orders (order_id),
    transaction_reference VARCHAR(160) NOT NULL UNIQUE,
    provider_name VARCHAR(80) NOT NULL,
    provider_transaction_id VARCHAR(180),
    transaction_type VARCHAR(30) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_code VARCHAR(80),
    failure_message TEXT,
    provider_response JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_payment_transactions_type_check CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT app_payment_transactions_status_check CHECK (transaction_status IN ('pending', 'succeeded', 'failed', 'cancelled')),
    CONSTRAINT app_payment_transactions_amount_check CHECK (amount >= 0)
);

CREATE TABLE app_notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app_organizations (organization_id),
    customer_id BIGINT REFERENCES app_customers (customer_id),
    order_id BIGINT REFERENCES app_orders (order_id),
    notification_type VARCHAR(50) NOT NULL,
    delivery_channel VARCHAR(30) NOT NULL,
    recipient_address VARCHAR(320) NOT NULL,
    subject_line VARCHAR(255),
    message_body TEXT NOT NULL,
    delivery_status VARCHAR(30) NOT NULL DEFAULT 'queued',
    retry_count INTEGER NOT NULL DEFAULT 0,
    scheduled_at TIMESTAMPTZ,
    sent_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_notifications_channel_check CHECK (delivery_channel IN ('email', 'sms', 'push', 'webhook')),
    CONSTRAINT app_notifications_status_check CHECK (delivery_status IN ('queued', 'processing', 'sent', 'failed', 'cancelled')),
    CONSTRAINT app_notifications_retry_check CHECK (retry_count >= 0)
);

CREATE TABLE app_audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app_organizations (organization_id),
    actor_user_name VARCHAR(128),
    event_type VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(180),
    event_summary TEXT NOT NULL,
    request_identifier VARCHAR(180),
    source_ip_address INET,
    event_payload JSONB,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX app_customers_organization_idx
    ON app_customers (organization_id);

CREATE UNIQUE INDEX app_customers_organization_email_idx
    ON app_customers (organization_id, normalized_email);

CREATE INDEX app_addresses_customer_idx
    ON app_addresses (customer_id, address_type);

CREATE INDEX app_categories_parent_idx
    ON app_categories (parent_category_id);

CREATE INDEX app_products_organization_status_idx
    ON app_products (organization_id, product_status);

CREATE UNIQUE INDEX app_products_organization_sku_idx
    ON app_products (organization_id, product_sku);

CREATE INDEX app_products_category_idx
    ON app_products (category_id);

CREATE INDEX app_orders_customer_created_idx
    ON app_orders (customer_id, created_at DESC);

CREATE INDEX app_orders_organization_status_idx
    ON app_orders (organization_id, order_status, created_at DESC);

CREATE INDEX app_order_items_order_idx
    ON app_order_items (order_id);

CREATE INDEX app_order_items_product_idx
    ON app_order_items (product_id);

CREATE INDEX app_payment_transactions_order_idx
    ON app_payment_transactions (order_id, created_at DESC);

CREATE INDEX app_payment_transactions_provider_idx
    ON app_payment_transactions (provider_name, provider_transaction_id);

CREATE INDEX app_notifications_delivery_idx
    ON app_notifications (delivery_status, scheduled_at);

CREATE INDEX app_notifications_customer_idx
    ON app_notifications (customer_id, created_at DESC);

CREATE INDEX app_audit_events_organization_time_idx
    ON app_audit_events (organization_id, occurred_at DESC);

CREATE INDEX app_audit_events_entity_idx
    ON app_audit_events (entity_type, entity_identifier, occurred_at DESC);

REVOKE ALL ON TABLE app_organizations FROM PUBLIC;
REVOKE ALL ON TABLE app_customers FROM PUBLIC;
REVOKE ALL ON TABLE app_addresses FROM PUBLIC;
REVOKE ALL ON TABLE app_categories FROM PUBLIC;
REVOKE ALL ON TABLE app_products FROM PUBLIC;
REVOKE ALL ON TABLE app_orders FROM PUBLIC;
REVOKE ALL ON TABLE app_order_items FROM PUBLIC;
REVOKE ALL ON TABLE app_payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE app_notifications FROM PUBLIC;
REVOKE ALL ON TABLE app_audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_writer_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_service_user;
GRANT USAGE ON SCHEMA public TO app_reporting_user;

GRANT ALL PRIVILEGES ON TABLE app_organizations TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_customers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_addresses TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_categories TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_products TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_orders TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_order_items TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_payment_transactions TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_notifications TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE app_audit_events TO app_admin_role;

GRANT SELECT, INSERT, UPDATE ON TABLE app_organizations TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_customers TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_addresses TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_categories TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_products TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_orders TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_order_items TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_payment_transactions TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_notifications TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON TABLE app_audit_events TO app_writer_role;

GRANT SELECT ON TABLE app_organizations TO app_readonly_role;
GRANT SELECT ON TABLE app_customers TO app_readonly_role;
GRANT SELECT ON TABLE app_addresses TO app_readonly_role;
GRANT SELECT ON TABLE app_categories TO app_readonly_role;
GRANT SELECT ON TABLE app_products TO app_readonly_role;
GRANT SELECT ON TABLE app_orders TO app_readonly_role;
GRANT SELECT ON TABLE app_order_items TO app_readonly_role;
GRANT SELECT ON TABLE app_payment_transactions TO app_readonly_role;
GRANT SELECT ON TABLE app_notifications TO app_readonly_role;
GRANT SELECT ON TABLE app_audit_events TO app_readonly_role;

GRANT app_admin_role TO app_service_user;
GRANT app_writer_role TO app_reporting_user;
GRANT app_readonly_role TO app_reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer_role;