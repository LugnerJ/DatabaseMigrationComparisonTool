DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS subscription;
DROP TABLE IF EXISTS product_price;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS organization_member;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_auditor NOLOGIN;

CREATE ROLE migration_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT;

CREATE TABLE organization (
    organization_id bigserial PRIMARY KEY,
    organization_key varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    tax_identifier varchar(120),
    industry varchar(120),
    website_url varchar(500),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_key_nonempty
        CHECK (length(btrim(organization_key)) > 0),
    CONSTRAINT organization_legal_name_nonempty
        CHECK (length(btrim(legal_name)) > 0)
);

CREATE TABLE organization_member (
    organization_member_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id) ON DELETE CASCADE,
    external_user_key varchar(160) NOT NULL,
    email_address varchar(320) NOT NULL,
    full_name varchar(240) NOT NULL,
    membership_role varchar(40) NOT NULL DEFAULT 'member',
    invited_at timestamptz,
    joined_at timestamptz,
    suspended_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_member_unique_email
        UNIQUE (organization_id, email_address),
    CONSTRAINT organization_member_unique_external_key
        UNIQUE (organization_id, external_user_key),
    CONSTRAINT organization_member_role_valid
        CHECK (membership_role IN ('owner', 'administrator', 'member', 'billing')),
    CONSTRAINT organization_member_email_nonempty
        CHECK (length(btrim(email_address)) > 3)
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id) ON DELETE CASCADE,
    customer_number varchar(80) NOT NULL,
    company_name varchar(240),
    first_name varchar(120),
    last_name varchar(120),
    email_address varchar(320),
    telephone_number varchar(80),
    status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_number_unique
        UNIQUE (organization_id, customer_number),
    CONSTRAINT customer_status_valid
        CHECK (status IN ('active', 'inactive', 'prospect', 'blocked')),
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_name_present
        CHECK (
            length(btrim(coalesce(company_name, ''))) > 0
            OR length(
                btrim(
                    coalesce(first_name, '') || ' ' ||
                    coalesce(last_name, '')
                )
            ) > 0
        )
);

CREATE TABLE customer_address (
    customer_address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id) ON DELETE CASCADE,
    address_type varchar(30) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(40),
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_address_country_valid
        CHECK (length(country_code) = 2),
    CONSTRAINT customer_address_line_nonempty
        CHECK (length(btrim(address_line_one)) > 0)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id) ON DELETE CASCADE,
    product_code varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    product_type varchar(40) NOT NULL DEFAULT 'service',
    active boolean NOT NULL DEFAULT true,
    taxable boolean NOT NULL DEFAULT true,
    metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_code_unique
        UNIQUE (organization_id, product_code),
    CONSTRAINT product_type_valid
        CHECK (product_type IN ('service', 'subscription', 'license', 'physical')),
    CONSTRAINT product_name_nonempty
        CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE product_price (
    product_price_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL
        REFERENCES product(product_id) ON DELETE CASCADE,
    price_code varchar(80) NOT NULL,
    billing_interval varchar(30) NOT NULL,
    unit_amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    trial_days integer NOT NULL DEFAULT 0,
    effective_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamptz,
    active boolean NOT NULL DEFAULT true,
    CONSTRAINT product_price_code_unique
        UNIQUE (product_id, price_code),
    CONSTRAINT product_price_interval_valid
        CHECK (
            billing_interval IN (
                'one_time',
                'daily',
                'weekly',
                'monthly',
                'quarterly',
                'annual'
            )
        ),
    CONSTRAINT product_price_amount_nonnegative
        CHECK (unit_amount >= 0),
    CONSTRAINT product_price_trial_nonnegative
        CHECK (trial_days >= 0),
    CONSTRAINT product_price_date_range_valid
        CHECK (
            effective_until IS NULL
            OR effective_until > effective_from
        )
);

CREATE TABLE subscription (
    subscription_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id) ON DELETE RESTRICT,
    product_price_id bigint NOT NULL
        REFERENCES product_price(product_price_id) ON DELETE RESTRICT,
    subscription_number varchar(100) NOT NULL UNIQUE,
    status varchar(30) NOT NULL DEFAULT 'trialing',
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    started_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at timestamptz,
    current_period_start timestamptz NOT NULL,
    current_period_end timestamptz NOT NULL,
    canceled_at timestamptz,
    cancellation_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscription_status_valid
        CHECK (status IN ('trialing', 'active', 'paused', 'canceled', 'expired')),
    CONSTRAINT subscription_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT subscription_period_valid
        CHECK (current_period_end > current_period_start),
    CONSTRAINT subscription_cancel_date_valid
        CHECK (status <> 'canceled' OR canceled_at IS NOT NULL)
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id) ON DELETE RESTRICT,
    subscription_id bigint
        REFERENCES subscription(subscription_id) ON DELETE RESTRICT,
    invoice_number varchar(100) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_status_valid
        CHECK (
            invoice_status IN (
                'draft',
                'open',
                'paid',
                'void',
                'uncollectible'
            )
        ),
    CONSTRAINT invoice_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
            AND amount_paid >= 0
        ),
    CONSTRAINT invoice_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount - discount_amount)
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL
        REFERENCES invoice(invoice_id) ON DELETE CASCADE,
    product_id bigint
        REFERENCES product(product_id) ON DELETE RESTRICT,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    line_amount numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_amount_nonnegative
        CHECK (unit_amount >= 0),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_amount_nonnegative
        CHECK (line_amount >= 0),
    CONSTRAINT invoice_line_description_nonempty
        CHECK (length(btrim(description)) > 0)
);

CREATE TABLE payment (
    payment_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL
        REFERENCES invoice(invoice_id) ON DELETE RESTRICT,
    payment_reference varchar(160) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    processor_name varchar(120),
    processor_transaction_key varchar(240),
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_method_valid
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'cash',
                'credit',
                'other'
            )
        ),
    CONSTRAINT payment_status_valid
        CHECK (
            payment_status IN (
                'pending',
                'succeeded',
                'failed',
                'refunded'
            )
        ),
    CONSTRAINT payment_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_processor_key_unique
        UNIQUE (processor_name, processor_transaction_key)
);

CREATE TABLE notification (
    notification_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES organization(organization_id) ON DELETE CASCADE,
    customer_id bigint
        REFERENCES customer(customer_id) ON DELETE RESTRICT,
    notification_type varchar(50) NOT NULL,
    subject varchar(300) NOT NULL,
    body text NOT NULL,
    priority varchar(20) NOT NULL DEFAULT 'normal',
    scheduled_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at timestamptz,
    canceled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_priority_valid
        CHECK (priority IN ('low', 'normal', 'high', 'urgent')),
    CONSTRAINT notification_subject_nonempty
        CHECK (length(btrim(subject)) > 0),
    CONSTRAINT notification_body_nonempty
        CHECK (length(btrim(body)) > 0)
);

CREATE TABLE notification_delivery (
    notification_delivery_id bigserial PRIMARY KEY,
    notification_id bigint NOT NULL
        REFERENCES notification(notification_id) ON DELETE CASCADE,
    destination varchar(320) NOT NULL,
    channel varchar(30) NOT NULL,
    delivery_status varchar(30) NOT NULL DEFAULT 'queued',
    attempt_count integer NOT NULL DEFAULT 0,
    last_attempt_at timestamptz,
    delivered_at timestamptz,
    error_message text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_delivery_unique
        UNIQUE (notification_id, destination, channel),
    CONSTRAINT notification_delivery_channel_valid
        CHECK (channel IN ('email', 'sms', 'webhook', 'postal')),
    CONSTRAINT notification_delivery_status_valid
        CHECK (
            delivery_status IN (
                'queued',
                'processing',
                'delivered',
                'failed',
                'canceled'
            )
        ),
    CONSTRAINT notification_delivery_attempts_nonnegative
        CHECK (attempt_count >= 0)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES organization(organization_id) ON DELETE RESTRICT,
    actor_external_key varchar(160),
    event_category varchar(80) NOT NULL,
    event_action varchar(120) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_key varchar(240),
    request_identifier varchar(160),
    source_address varchar(200),
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_category_nonempty
        CHECK (length(btrim(event_category)) > 0),
    CONSTRAINT audit_event_action_nonempty
        CHECK (length(btrim(event_action)) > 0),
    CONSTRAINT audit_event_entity_type_nonempty
        CHECK (length(btrim(entity_type)) > 0)
);

CREATE INDEX IF NOT EXISTS organization_member_organization_id_idx
    ON organization_member (organization_id);

CREATE INDEX IF NOT EXISTS customer_organization_status_idx
    ON customer (organization_id, status);

CREATE INDEX IF NOT EXISTS customer_email_address_idx
    ON customer (lower(email_address));

CREATE INDEX IF NOT EXISTS customer_address_customer_type_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX IF NOT EXISTS product_organization_active_idx
    ON product (organization_id, active);

CREATE INDEX IF NOT EXISTS product_price_product_active_idx
    ON product_price (product_id, active);

CREATE INDEX IF NOT EXISTS subscription_customer_status_idx
    ON subscription (customer_id, status);

CREATE INDEX IF NOT EXISTS subscription_period_end_idx
    ON subscription (current_period_end);

CREATE INDEX IF NOT EXISTS invoice_customer_status_idx
    ON invoice (customer_id, invoice_status);

CREATE INDEX IF NOT EXISTS invoice_due_at_idx
    ON invoice (due_at);

CREATE INDEX IF NOT EXISTS invoice_line_invoice_id_idx
    ON invoice_line (invoice_id);

CREATE INDEX IF NOT EXISTS payment_invoice_status_idx
    ON payment (invoice_id, payment_status);

CREATE INDEX IF NOT EXISTS notification_scheduled_at_idx
    ON notification (scheduled_at, priority);

CREATE INDEX IF NOT EXISTS notification_delivery_status_idx
    ON notification_delivery (delivery_status, last_attempt_at);

CREATE INDEX IF NOT EXISTS audit_event_organization_occurred_idx
    ON audit_event (organization_id, occurred_at);

REVOKE ALL ON organization FROM PUBLIC;
REVOKE ALL ON organization_member FROM PUBLIC;
REVOKE ALL ON customer FROM PUBLIC;
REVOKE ALL ON customer_address FROM PUBLIC;
REVOKE ALL ON product FROM PUBLIC;
REVOKE ALL ON product_price FROM PUBLIC;
REVOKE ALL ON subscription FROM PUBLIC;
REVOKE ALL ON invoice FROM PUBLIC;
REVOKE ALL ON invoice_line FROM PUBLIC;
REVOKE ALL ON payment FROM PUBLIC;
REVOKE ALL ON notification FROM PUBLIC;
REVOKE ALL ON notification_delivery FROM PUBLIC;
REVOKE ALL ON audit_event FROM PUBLIC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT app_writer TO application_writer;
GRANT app_reader TO reporting_reader;
GRANT app_auditor TO reporting_reader;
GRANT app_owner TO migration_admin;

REVOKE app_writer FROM reporting_reader;
REVOKE app_owner FROM application_writer;