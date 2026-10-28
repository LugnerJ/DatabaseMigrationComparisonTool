DROP TABLE IF EXISTS notification_deliveries;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS subscriptions;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_operator;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(64) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    billing_email VARCHAR(320),
    contact_phone VARCHAR(64),
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(128) NOT NULL DEFAULT 'UTC',
    status VARCHAR(32) NOT NULL DEFAULT 'active',
    metadata TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,
    updated_by BIGINT
);

CREATE TABLE application_users (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    external_identifier VARCHAR(255),
    email VARCHAR(320) NOT NULL,
    normalized_email VARCHAR(320) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    display_name VARCHAR(255),
    user_status VARCHAR(32) NOT NULL DEFAULT 'active',
    locale_code VARCHAR(16) NOT NULL DEFAULT 'en-US',
    last_login_at TIMESTAMPTZ,
    password_changed_at TIMESTAMPTZ,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    locked_until TIMESTAMPTZ,
    preferences TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, normalized_email),
    UNIQUE (organization_id, external_identifier)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    product_code VARCHAR(80) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    product_type VARCHAR(64) NOT NULL DEFAULT 'subscription',
    billing_interval VARCHAR(32) NOT NULL DEFAULT 'monthly',
    unit_amount NUMERIC(19, 4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    tax_category VARCHAR(64),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, product_code)
);

CREATE TABLE subscriptions (
    subscription_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    user_id BIGINT NOT NULL REFERENCES application_users (user_id),
    product_id BIGINT NOT NULL REFERENCES products (product_id),
    subscription_number VARCHAR(80) NOT NULL UNIQUE,
    subscription_status VARCHAR(32) NOT NULL DEFAULT 'trialing',
    started_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at TIMESTAMPTZ,
    current_period_start TIMESTAMPTZ NOT NULL,
    current_period_end TIMESTAMPTZ NOT NULL,
    canceled_at TIMESTAMPTZ,
    cancellation_reason TEXT,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(19, 4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    external_reference VARCHAR(255),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_reference)
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    subscription_id BIGINT REFERENCES subscriptions (subscription_id),
    invoice_number VARCHAR(80) NOT NULL UNIQUE,
    invoice_status VARCHAR(32) NOT NULL DEFAULT 'draft',
    issued_at TIMESTAMPTZ,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    subtotal_amount NUMERIC(19, 4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(19, 4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(19, 4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(19, 4) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(19, 4) NOT NULL DEFAULT 0,
    amount_due NUMERIC(19, 4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    billing_email VARCHAR(320),
    billing_address TEXT,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    invoice_id BIGINT NOT NULL REFERENCES invoices (invoice_id),
    transaction_reference VARCHAR(255) NOT NULL UNIQUE,
    provider_name VARCHAR(80) NOT NULL,
    provider_transaction_id VARCHAR(255),
    transaction_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    payment_method_type VARCHAR(64) NOT NULL,
    amount NUMERIC(19, 4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_code VARCHAR(128),
    failure_message TEXT,
    provider_response TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (provider_name, provider_transaction_id)
);

CREATE TABLE notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (organization_id),
    user_id BIGINT NOT NULL REFERENCES application_users (user_id),
    notification_type VARCHAR(80) NOT NULL,
    subject VARCHAR(255) NOT NULL,
    body TEXT NOT NULL,
    priority VARCHAR(32) NOT NULL DEFAULT 'normal',
    notification_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at TIMESTAMPTZ,
    read_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ,
    deduplication_key VARCHAR(255),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE notification_deliveries (
    delivery_id BIGSERIAL PRIMARY KEY,
    notification_id BIGINT NOT NULL REFERENCES notifications (notification_id),
    delivery_channel VARCHAR(32) NOT NULL,
    delivery_status VARCHAR(32) NOT NULL DEFAULT 'queued',
    destination VARCHAR(320) NOT NULL,
    provider_message_id VARCHAR(255),
    attempted_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    failure_code VARCHAR(128),
    failure_message TEXT,
    attempt_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (notification_id, delivery_channel)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES organizations (organization_id),
    actor_user_id BIGINT REFERENCES application_users (user_id),
    event_type VARCHAR(128) NOT NULL,
    entity_type VARCHAR(128) NOT NULL,
    entity_identifier VARCHAR(255),
    request_identifier VARCHAR(255),
    source_ip TEXT,
    user_agent TEXT,
    event_summary TEXT NOT NULL,
    event_payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    retention_until TIMESTAMPTZ
);

CREATE INDEX organizations_status_idx
    ON organizations (status);

CREATE INDEX application_users_organization_status_idx
    ON application_users (organization_id, user_status);

CREATE INDEX application_users_email_idx
    ON application_users (normalized_email);

CREATE INDEX products_active_idx
    ON products (organization_id, is_active, product_type);

CREATE INDEX subscriptions_user_status_idx
    ON subscriptions (user_id, subscription_status);

CREATE INDEX subscriptions_period_idx
    ON subscriptions (current_period_end, subscription_status);

CREATE INDEX invoices_organization_status_idx
    ON invoices (organization_id, invoice_status, due_at);

CREATE INDEX payment_transactions_invoice_idx
    ON payment_transactions (invoice_id, transaction_status);

CREATE INDEX notifications_pending_idx
    ON notifications (notification_status, scheduled_at);

CREATE INDEX notification_deliveries_status_idx
    ON notification_deliveries (delivery_status, attempted_at);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_identifier, occurred_at);

GRANT USAGE ON SCHEMA public TO migration_operator;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON organizations,
       application_users,
       products,
       subscriptions,
       invoices,
       payment_transactions,
       notifications,
       notification_deliveries,
       audit_events
    TO application_writer;

GRANT SELECT
    ON organizations,
       application_users,
       products,
       subscriptions,
       invoices,
       payment_transactions,
       notifications,
       notification_deliveries,
       audit_events
    TO reporting_reader;

GRANT ALL PRIVILEGES
    ON organizations,
       application_users,
       products,
       subscriptions,
       invoices,
       payment_transactions,
       notifications,
       notification_deliveries,
       audit_events
    TO migration_operator;

GRANT USAGE, SELECT, UPDATE
    ON SEQUENCE organizations_organization_id_seq,
       application_users_user_id_seq,
       products_product_id_seq,
       subscriptions_subscription_id_seq,
       invoices_invoice_id_seq,
       payment_transactions_payment_transaction_id_seq,
       notifications_notification_id_seq,
       notification_deliveries_delivery_id_seq,
       audit_events_audit_event_id_seq
    TO application_writer;

GRANT USAGE, SELECT, UPDATE
    ON SEQUENCE organizations_organization_id_seq,
       application_users_user_id_seq,
       products_product_id_seq,
       subscriptions_subscription_id_seq,
       invoices_invoice_id_seq,
       payment_transactions_payment_transaction_id_seq,
       notifications_notification_id_seq,
       notification_deliveries_delivery_id_seq,
       audit_events_audit_event_id_seq
    TO migration_operator;

REVOKE ALL
    ON organizations,
       application_users,
       products,
       subscriptions,
       invoices,
       payment_transactions,
       notifications,
       notification_deliveries,
       audit_events
    FROM PUBLIC;

REVOKE ALL
    ON SEQUENCE organizations_organization_id_seq,
       application_users_user_id_seq,
       products_product_id_seq,
       subscriptions_subscription_id_seq,
       invoices_invoice_id_seq,
       payment_transactions_payment_transaction_id_seq,
       notifications_notification_id_seq,
       notification_deliveries_delivery_id_seq,
       audit_events_audit_event_id_seq
    FROM PUBLIC;