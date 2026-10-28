DROP TABLE IF EXISTS migration_audit_event;
DROP TABLE IF EXISTS migration_notification;
DROP TABLE IF EXISTS migration_invoice_line;
DROP TABLE IF EXISTS migration_invoice;
DROP TABLE IF EXISTS migration_payment;
DROP TABLE IF EXISTS migration_product_tag;
DROP TABLE IF EXISTS migration_tag;
DROP TABLE IF EXISTS migration_product;
DROP TABLE IF EXISTS migration_address;
DROP TABLE IF EXISTS migration_customer_contact;
DROP TABLE IF EXISTS migration_customer;
DROP TABLE IF EXISTS migration_organization;

DROP ROLE IF EXISTS migration_app_owner;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_reporting_user;

CREATE ROLE migration_app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE migration_organization
(
    organization_id bigint PRIMARY KEY,
    organization_code varchar(64) NOT NULL,
    organization_name varchar(240) NOT NULL,
    legal_name varchar(300),
    industry varchar(120),
    employee_count integer,
    annual_revenue numeric(18,2),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_organization_code_key UNIQUE (organization_code),
    CONSTRAINT migration_organization_name_key UNIQUE (organization_name),
    CONSTRAINT migration_organization_employee_count_check
        CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT migration_organization_revenue_check
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0)
);

CREATE TABLE migration_customer
(
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    CONSTRAINT migration_customer_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id),
    CONSTRAINT migration_customer_reference_key
        UNIQUE (organization_id, external_reference),
    CONSTRAINT migration_customer_email_check
        CHECK (position('@' IN email) > 1),
    CONSTRAINT migration_customer_status_check
        CHECK (customer_status IN ('prospect', 'active', 'inactive', 'suspended')),
    CONSTRAINT migration_customer_value_check
        CHECK (lifetime_value >= 0)
);

CREATE TABLE migration_customer_contact
(
    contact_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    contact_type varchar(32) NOT NULL,
    contact_value varchar(320) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    verified_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_customer_contact_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_customer_contact_type_check
        CHECK (contact_type IN ('email', 'phone', 'mobile', 'web', 'other')),
    CONSTRAINT migration_customer_contact_value_key
        UNIQUE (customer_id, contact_type, contact_value)
);

CREATE TABLE migration_address
(
    address_id bigint PRIMARY KEY,
    organization_id bigint,
    customer_id bigint,
    address_type varchar(32) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_address_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id),
    CONSTRAINT migration_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_address_owner_check
        CHECK (
            (organization_id IS NOT NULL AND customer_id IS NULL)
            OR
            (organization_id IS NULL AND customer_id IS NOT NULL)
        ),
    CONSTRAINT migration_address_type_check
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'office', 'other')),
    CONSTRAINT migration_address_country_check
        CHECK (country_code = upper(country_code))
);

CREATE TABLE migration_product
(
    product_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    product_status varchar(32) NOT NULL DEFAULT 'available',
    launched_at date,
    discontinued_at date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_product_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id),
    CONSTRAINT migration_product_sku_key
        UNIQUE (organization_id, sku),
    CONSTRAINT migration_product_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT migration_product_inventory_check
        CHECK (inventory_quantity >= 0),
    CONSTRAINT migration_product_reorder_check
        CHECK (reorder_level >= 0),
    CONSTRAINT migration_product_status_check
        CHECK (product_status IN ('draft', 'available', 'archived', 'discontinued')),
    CONSTRAINT migration_product_dates_check
        CHECK (discontinued_at IS NULL OR launched_at IS NULL OR discontinued_at >= launched_at)
);

CREATE TABLE migration_tag
(
    tag_id bigint PRIMARY KEY,
    tag_name varchar(80) NOT NULL,
    tag_description varchar(400),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_tag_name_key UNIQUE (tag_name)
);

CREATE TABLE migration_product_tag
(
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by varchar(160),
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT migration_product_tag_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_product (product_id),
    CONSTRAINT migration_product_tag_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES migration_tag (tag_id)
);

CREATE TABLE migration_invoice
(
    invoice_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    invoice_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id),
    CONSTRAINT migration_invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_invoice_number_key
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT migration_invoice_status_check
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT migration_invoice_due_date_check
        CHECK (due_date >= invoice_date),
    CONSTRAINT migration_invoice_amounts_check
        CHECK (
            subtotal >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
            AND amount_paid >= 0
            AND total_amount = subtotal + tax_amount - discount_amount
        ),
    CONSTRAINT migration_invoice_paid_check
        CHECK (amount_paid <= total_amount)
);

CREATE TABLE migration_invoice_line
(
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description varchar(400) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT migration_invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_invoice (invoice_id),
    CONSTRAINT migration_invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_product (product_id),
    CONSTRAINT migration_invoice_line_number_key
        UNIQUE (invoice_id, line_number),
    CONSTRAINT migration_invoice_line_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT migration_invoice_line_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT migration_invoice_line_discount_check
        CHECK (discount_amount >= 0),
    CONSTRAINT migration_invoice_line_tax_check
        CHECK (tax_amount >= 0),
    CONSTRAINT migration_invoice_line_total_check
        CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount)
);

CREATE TABLE migration_payment
(
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    payment_reference varchar(120) NOT NULL,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_amount numeric(18,2) NOT NULL,
    payment_currency char(3) NOT NULL DEFAULT 'USD',
    paid_at timestamptz,
    processor_response text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_payment_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_invoice (invoice_id),
    CONSTRAINT migration_payment_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_payment_reference_key
        UNIQUE (payment_reference),
    CONSTRAINT migration_payment_method_check
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'check', 'credit', 'other')),
    CONSTRAINT migration_payment_status_check
        CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT migration_payment_amount_check
        CHECK (payment_amount > 0)
);

CREATE TABLE migration_notification
(
    notification_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    notification_type varchar(40) NOT NULL,
    delivery_channel varchar(32) NOT NULL,
    destination varchar(320) NOT NULL,
    subject varchar(300),
    message_body text NOT NULL,
    delivery_status varchar(32) NOT NULL DEFAULT 'queued',
    scheduled_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at timestamptz,
    failure_reason text,
    CONSTRAINT migration_notification_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_notification_type_check
        CHECK (notification_type IN ('invoice', 'payment', 'marketing', 'security', 'system')),
    CONSTRAINT migration_notification_channel_check
        CHECK (delivery_channel IN ('email', 'sms', 'web', 'postal')),
    CONSTRAINT migration_notification_status_check
        CHECK (delivery_status IN ('queued', 'processing', 'sent', 'failed', 'cancelled'))
);

CREATE TABLE migration_audit_event
(
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint,
    customer_id bigint,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_summary varchar(500) NOT NULL,
    event_details text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_audit_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id),
    CONSTRAINT migration_audit_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id)
);

CREATE INDEX migration_customer_organization_idx
    ON migration_customer (organization_id);

CREATE INDEX migration_customer_status_idx
    ON migration_customer (customer_status);

CREATE INDEX migration_customer_email_lower_idx
    ON migration_customer (lower(email));

CREATE INDEX migration_customer_contact_customer_idx
    ON migration_customer_contact (customer_id);

CREATE INDEX migration_address_organization_idx
    ON migration_address (organization_id);

CREATE INDEX migration_address_customer_idx
    ON migration_address (customer_id);

CREATE INDEX migration_product_organization_status_idx
    ON migration_product (organization_id, product_status);

CREATE INDEX migration_product_name_search_idx
    ON migration_product (lower(product_name));

CREATE INDEX migration_product_tag_tag_idx
    ON migration_product_tag (tag_id);

CREATE INDEX migration_invoice_customer_date_idx
    ON migration_invoice (customer_id, invoice_date DESC);

CREATE INDEX migration_invoice_status_due_date_idx
    ON migration_invoice (invoice_status, due_date);

CREATE INDEX migration_invoice_line_product_idx
    ON migration_invoice_line (product_id);

CREATE INDEX migration_payment_invoice_status_idx
    ON migration_payment (invoice_id, payment_status);

CREATE INDEX migration_payment_customer_paid_at_idx
    ON migration_payment (customer_id, paid_at DESC);

CREATE INDEX migration_notification_queue_idx
    ON migration_notification (delivery_status, scheduled_at);

CREATE INDEX migration_audit_organization_time_idx
    ON migration_audit_event (organization_id, occurred_at DESC);

CREATE INDEX migration_audit_customer_time_idx
    ON migration_audit_event (customer_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO migration_app_owner;
GRANT USAGE ON SCHEMA public TO migration_app_writer;
GRANT USAGE ON SCHEMA public TO migration_app_reader;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;

GRANT ALL PRIVILEGES ON TABLE migration_organization TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_customer TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_customer_contact TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_address TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_product TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_tag TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_product_tag TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_invoice TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_invoice_line TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_payment TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_notification TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE migration_audit_event TO migration_app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE migration_customer TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_customer_contact TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_address TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_product TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_tag TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_product_tag TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_invoice TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_invoice_line TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_payment TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_notification TO migration_app_writer;
GRANT INSERT ON TABLE migration_audit_event TO migration_app_writer;

GRANT SELECT ON TABLE migration_organization TO migration_app_reader;
GRANT SELECT ON TABLE migration_customer TO migration_app_reader;
GRANT SELECT ON TABLE migration_customer_contact TO migration_app_reader;
GRANT SELECT ON TABLE migration_address TO migration_app_reader;
GRANT SELECT ON TABLE migration_product TO migration_app_reader;
GRANT SELECT ON TABLE migration_tag TO migration_app_reader;
GRANT SELECT ON TABLE migration_product_tag TO migration_app_reader;
GRANT SELECT ON TABLE migration_invoice TO migration_app_reader;
GRANT SELECT ON TABLE migration_invoice_line TO migration_app_reader;
GRANT SELECT ON TABLE migration_payment TO migration_app_reader;
GRANT SELECT ON TABLE migration_notification TO migration_app_reader;
GRANT SELECT ON TABLE migration_audit_event TO migration_app_reader;

GRANT SELECT ON TABLE migration_organization TO migration_reporting_user;
GRANT SELECT ON TABLE migration_customer TO migration_reporting_user;
GRANT SELECT ON TABLE migration_customer_contact TO migration_reporting_user;
GRANT SELECT ON TABLE migration_address TO migration_reporting_user;
GRANT SELECT ON TABLE migration_product TO migration_reporting_user;
GRANT SELECT ON TABLE migration_tag TO migration_reporting_user;
GRANT SELECT ON TABLE migration_product_tag TO migration_reporting_user;
GRANT SELECT ON TABLE migration_invoice TO migration_reporting_user;
GRANT SELECT ON TABLE migration_invoice_line TO migration_reporting_user;
GRANT SELECT ON TABLE migration_payment TO migration_reporting_user;
GRANT SELECT ON TABLE migration_notification TO migration_reporting_user;
GRANT SELECT ON TABLE migration_audit_event TO migration_reporting_user;

GRANT migration_app_reader TO migration_app_writer;
GRANT migration_app_reader TO migration_reporting_user;

REVOKE DELETE ON TABLE migration_customer FROM migration_app_writer;
REVOKE DELETE ON TABLE migration_product FROM migration_app_writer;
REVOKE DELETE ON TABLE migration_invoice FROM migration_app_writer;
REVOKE DELETE ON TABLE migration_payment FROM migration_app_writer;
REVOKE UPDATE ON TABLE migration_audit_event FROM migration_app_writer;