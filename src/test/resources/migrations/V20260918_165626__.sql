DROP INDEX IF EXISTS audit_event_organization_time_idx;
DROP INDEX IF EXISTS audit_event_entity_time_idx;
DROP INDEX IF EXISTS notification_delivery_pending_idx;
DROP INDEX IF EXISTS notification_recipient_status_idx;
DROP INDEX IF EXISTS invoice_line_product_idx;
DROP INDEX IF EXISTS invoice_organization_issued_idx;
DROP INDEX IF EXISTS invoice_customer_status_due_idx;
DROP INDEX IF EXISTS product_organization_category_idx;
DROP INDEX IF EXISTS customer_address_customer_type_idx;
DROP INDEX IF EXISTS customer_organization_active_idx;
DROP INDEX IF EXISTS application_user_organization_status_idx;
DROP INDEX IF EXISTS organization_active_name_idx;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_user;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user_role;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_user_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE organization (
    organization_id bigserial PRIMARY KEY,
    organization_code character varying(40) NOT NULL UNIQUE,
    legal_name character varying(200) NOT NULL,
    display_name character varying(160) NOT NULL,
    tax_identifier character varying(80),
    is_active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by character varying(120) NOT NULL DEFAULT CURRENT_USER,
    updated_by character varying(120) NOT NULL DEFAULT CURRENT_USER
);

CREATE TABLE application_user (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    external_identifier character varying(160) NOT NULL,
    email_address character varying(320) NOT NULL,
    given_name character varying(120) NOT NULL,
    family_name character varying(120) NOT NULL,
    phone_number character varying(40),
    user_status character varying(30) NOT NULL DEFAULT 'active',
    preferred_locale character varying(20) NOT NULL DEFAULT 'en-US',
    last_login_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_user_external_identifier_key
        UNIQUE (organization_id, external_identifier),
    CONSTRAINT application_user_email_key
        UNIQUE (organization_id, email_address)
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    customer_number character varying(50) NOT NULL,
    customer_type character varying(30) NOT NULL DEFAULT 'individual',
    legal_name character varying(240) NOT NULL,
    email_address character varying(320),
    telephone_number character varying(40),
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    current_balance numeric(18,2) NOT NULL DEFAULT 0.00,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_by_user_id bigint REFERENCES application_user (user_id),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_number_key
        UNIQUE (organization_id, customer_number),
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_balance_reasonable
        CHECK (current_balance >= -credit_limit)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    address_type character varying(30) NOT NULL DEFAULT 'billing',
    address_line_one character varying(200) NOT NULL,
    address_line_two character varying(200),
    city character varying(120) NOT NULL,
    region_code character varying(40),
    postal_code character varying(30) NOT NULL,
    country_code character varying(2) NOT NULL DEFAULT 'US',
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    sku character varying(80) NOT NULL,
    product_name character varying(240) NOT NULL,
    description text,
    product_category character varying(100),
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0.0000,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0.0000,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_key
        UNIQUE (organization_id, sku),
    CONSTRAINT product_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT product_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    invoice_number character varying(60) NOT NULL,
    invoice_status character varying(30) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    currency_code character varying(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_by_user_id bigint REFERENCES application_user (user_id),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_number_key
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
            AND paid_amount >= 0
        ),
    CONSTRAINT invoice_total_consistent
        CHECK (
            total_amount = subtotal_amount + tax_amount - discount_amount
        ),
    CONSTRAINT invoice_dates_consistent
        CHECK (
            due_on IS NULL
            OR issued_on IS NULL
            OR due_on >= issued_on
        )
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice (invoice_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    line_number integer NOT NULL,
    description character varying(240) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_number_key
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_rate_valid
        CHECK (discount_rate >= 0 AND discount_rate <= 1),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT invoice_line_amounts_nonnegative
        CHECK (
            line_subtotal >= 0
            AND line_tax >= 0
            AND line_total >= 0
        )
);

CREATE TABLE notification (
    notification_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    recipient_user_id bigint REFERENCES application_user (user_id),
    notification_type character varying(60) NOT NULL,
    subject character varying(240) NOT NULL,
    message_body text NOT NULL,
    priority character varying(20) NOT NULL DEFAULT 'normal',
    notification_status character varying(30) NOT NULL DEFAULT 'queued',
    available_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_expiration_valid
        CHECK (
            expires_at IS NULL
            OR expires_at >= available_at
        )
);

CREATE TABLE notification_delivery (
    delivery_id bigserial PRIMARY KEY,
    notification_id bigint NOT NULL REFERENCES notification (notification_id),
    delivery_channel character varying(30) NOT NULL,
    destination character varying(320) NOT NULL,
    delivery_status character varying(30) NOT NULL DEFAULT 'pending',
    attempt_count integer NOT NULL DEFAULT 0,
    last_attempt_at timestamp with time zone,
    delivered_at timestamp with time zone,
    failure_reason text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_delivery_attempts_nonnegative
        CHECK (attempt_count >= 0),
    CONSTRAINT notification_delivery_success_consistent
        CHECK (
            delivery_status <> 'delivered'
            OR delivered_at IS NOT NULL
        )
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organization (organization_id),
    actor_user_id bigint REFERENCES application_user (user_id),
    entity_type character varying(100) NOT NULL,
    entity_identifier character varying(160) NOT NULL,
    event_action character varying(80) NOT NULL,
    event_timestamp timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_application character varying(120) NOT NULL DEFAULT CURRENT_USER,
    request_identifier character varying(160),
    before_state json,
    after_state json,
    event_details text
);

CREATE INDEX organization_active_name_idx
    ON organization (is_active, display_name);

CREATE INDEX application_user_organization_status_idx
    ON application_user (organization_id, user_status, family_name, given_name);

CREATE INDEX customer_organization_active_idx
    ON customer (organization_id, is_active, legal_name);

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type, is_primary);

CREATE INDEX product_organization_category_idx
    ON product (organization_id, product_category, is_active);

CREATE INDEX invoice_customer_status_due_idx
    ON invoice (customer_id, invoice_status, due_on);

CREATE INDEX invoice_organization_issued_idx
    ON invoice (organization_id, issued_on, invoice_status);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id, invoice_id);

CREATE INDEX notification_recipient_status_idx
    ON notification (recipient_user_id, notification_status, available_at);

CREATE INDEX notification_delivery_pending_idx
    ON notification_delivery (delivery_status, last_attempt_at);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_type, entity_identifier, event_timestamp);

CREATE INDEX audit_event_organization_time_idx
    ON audit_event (organization_id, event_timestamp);

GRANT USAGE ON SCHEMA public TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON organization
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON application_user
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON customer
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON customer_address
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON product
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON invoice
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON invoice_line
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON notification
    TO application_user_role;

GRANT SELECT, INSERT, UPDATE
    ON notification_delivery
    TO application_user_role;

GRANT INSERT, SELECT
    ON audit_event
    TO application_user_role;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_user_role;

GRANT application_user_role
    TO reporting_user;

GRANT SELECT
    ON organization
    TO reporting_user;

GRANT SELECT
    ON application_user
    TO reporting_user;

GRANT SELECT
    ON customer
    TO reporting_user;

GRANT SELECT
    ON customer_address
    TO reporting_user;

GRANT SELECT
    ON product
    TO reporting_user;

GRANT SELECT
    ON invoice
    TO reporting_user;

GRANT SELECT
    ON invoice_line
    TO reporting_user;

GRANT SELECT
    ON notification
    TO reporting_user;

GRANT SELECT
    ON notification_delivery
    TO reporting_user;

GRANT SELECT
    ON audit_event
    TO reporting_user;

GRANT ALL PRIVILEGES
    ON organization
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON application_user
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON customer
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON customer_address
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON product
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON invoice
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON invoice_line
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON notification
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON notification_delivery
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON audit_event
    TO migration_owner;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_owner;