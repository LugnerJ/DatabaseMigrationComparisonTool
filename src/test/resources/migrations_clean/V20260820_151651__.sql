DROP VIEW IF EXISTS crm_order_summary;
DROP VIEW IF EXISTS crm_customer_activity;
DROP INDEX IF EXISTS idx_crm_audit_events_entity;
DROP INDEX IF EXISTS idx_crm_audit_events_created_at;
DROP INDEX IF EXISTS idx_crm_support_tickets_status_priority;
DROP INDEX IF EXISTS idx_crm_support_tickets_account_id;
DROP INDEX IF EXISTS idx_crm_payments_order_id;
DROP INDEX IF EXISTS idx_crm_payments_processed_at;
DROP INDEX IF EXISTS idx_crm_order_items_product_id;
DROP INDEX IF EXISTS idx_crm_order_items_order_id;
DROP INDEX IF EXISTS idx_crm_orders_account_id;
DROP INDEX IF EXISTS idx_crm_orders_created_at;
DROP INDEX IF EXISTS idx_crm_contacts_account_id;
DROP INDEX IF EXISTS idx_crm_products_sku;
DROP INDEX IF EXISTS idx_crm_accounts_external_reference;
DROP TABLE IF EXISTS crm_audit_events;
DROP TABLE IF EXISTS crm_support_tickets;
DROP TABLE IF EXISTS crm_payments;
DROP TABLE IF EXISTS crm_order_items;
DROP TABLE IF EXISTS crm_orders;
DROP TABLE IF EXISTS crm_contacts;
DROP TABLE IF EXISTS crm_products;
DROP TABLE IF EXISTS crm_accounts;
DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;
CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE crm_accounts (
    account_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    industry varchar(120),
    annual_revenue numeric(18,2),
    employee_count integer,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by varchar(120) NOT NULL,
    CONSTRAINT crm_accounts_revenue_nonnegative
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0),
    CONSTRAINT crm_accounts_employee_count_nonnegative
        CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT crm_accounts_status_valid
        CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed'))
);

CREATE TABLE crm_products (
    product_id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    is_active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_products_unit_price_positive
        CHECK (unit_price >= 0),
    CONSTRAINT crm_products_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE crm_contacts (
    contact_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES crm_accounts(account_id),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    job_title varchar(160),
    is_primary_contact boolean NOT NULL DEFAULT false,
    contact_preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_contacts_email_not_blank
        CHECK (length(trim(email_address)) > 3)
);

CREATE TABLE crm_orders (
    order_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES crm_accounts(account_id),
    order_number varchar(48) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'draft',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    requested_at timestamptz,
    confirmed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    order_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT crm_orders_total_reconciles
        CHECK (
            total_amount = subtotal_amount - discount_amount + tax_amount
        ),
    CONSTRAINT crm_orders_status_valid
        CHECK (
            order_status IN (
                'draft',
                'submitted',
                'confirmed',
                'fulfilled',
                'cancelled'
            )
        )
);

CREATE TABLE crm_order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES crm_orders(order_id),
    product_id bigint NOT NULL REFERENCES crm_products(product_id),
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    item_description text,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT crm_order_items_prices_nonnegative
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT crm_order_items_line_unique
        UNIQUE (order_id, line_number)
);

CREATE TABLE crm_payments (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES crm_orders(order_id),
    payment_reference varchar(96) NOT NULL UNIQUE,
    payment_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_method varchar(48) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT crm_payments_status_valid
        CHECK (
            payment_status IN (
                'pending',
                'authorized',
                'captured',
                'failed',
                'refunded'
            )
        ),
    CONSTRAINT crm_payments_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE crm_support_tickets (
    ticket_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES crm_accounts(account_id),
    contact_id bigint REFERENCES crm_contacts(contact_id),
    ticket_number varchar(48) NOT NULL UNIQUE,
    subject varchar(300) NOT NULL,
    ticket_description text NOT NULL,
    ticket_status varchar(32) NOT NULL DEFAULT 'open',
    priority varchar(32) NOT NULL DEFAULT 'normal',
    assigned_team varchar(120),
    assigned_agent varchar(160),
    ticket_tags text[] NOT NULL DEFAULT ARRAY[]::text[],
    ticket_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    opened_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at timestamptz,
    closed_at timestamptz,
    CONSTRAINT crm_support_tickets_status_valid
        CHECK (
            ticket_status IN (
                'open',
                'in_progress',
                'waiting_customer',
                'resolved',
                'closed'
            )
        ),
    CONSTRAINT crm_support_tickets_priority_valid
        CHECK (
            priority IN ('low', 'normal', 'high', 'urgent')
        )
);

CREATE TABLE crm_audit_events (
    audit_event_id bigserial PRIMARY KEY,
    entity_type varchar(96) NOT NULL,
    entity_id bigint NOT NULL,
    event_type varchar(96) NOT NULL,
    actor_identifier varchar(160) NOT NULL,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    request_identifier varchar(128),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_audit_events_entity_type_not_blank
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT crm_audit_events_event_type_not_blank
        CHECK (length(trim(event_type)) > 0)
);

CREATE INDEX idx_crm_accounts_external_reference
    ON crm_accounts (external_reference);
CREATE INDEX idx_crm_products_sku
    ON crm_products (sku);
CREATE INDEX idx_crm_contacts_account_id
    ON crm_contacts (account_id);
CREATE INDEX idx_crm_orders_account_id
    ON crm_orders (account_id);
CREATE INDEX idx_crm_orders_created_at
    ON crm_orders (created_at DESC);
CREATE INDEX idx_crm_order_items_order_id
    ON crm_order_items (order_id);
CREATE INDEX idx_crm_order_items_product_id
    ON crm_order_items (product_id);
CREATE INDEX idx_crm_payments_order_id
    ON crm_payments (order_id);
CREATE INDEX idx_crm_payments_processed_at
    ON crm_payments (processed_at DESC);
CREATE INDEX idx_crm_support_tickets_account_id
    ON crm_support_tickets (account_id);
CREATE INDEX idx_crm_support_tickets_status_priority
    ON crm_support_tickets (ticket_status, priority);
CREATE INDEX idx_crm_audit_events_created_at
    ON crm_audit_events (created_at DESC);
CREATE INDEX idx_crm_audit_events_entity
    ON crm_audit_events (entity_type, entity_id, created_at DESC);

CREATE VIEW crm_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.account_id,
    a.display_name AS account_name,
    o.order_status,
    o.order_currency,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.total_amount,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity,
    o.created_at,
    o.updated_at
FROM crm_orders AS o
JOIN crm_accounts AS a
    ON a.account_id = o.account_id
LEFT JOIN crm_order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.account_id,
    a.display_name,
    o.order_status,
    o.order_currency,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.total_amount,
    o.created_at,
    o.updated_at;

CREATE VIEW crm_customer_activity AS
SELECT
    a.account_id,
    a.external_reference,
    a.display_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT c.contact_id) AS contact_count,
    COUNT(DISTINCT st.ticket_id) AS ticket_count,
    COALESCE(SUM(o.total_amount), 0) AS lifetime_order_value,
    MAX(
        GREATEST(
            COALESCE(o.updated_at, TIMESTAMP 'epoch'),
            COALESCE(st.opened_at, TIMESTAMP 'epoch'),
            COALESCE(c.updated_at, TIMESTAMP 'epoch')
        )
    ) AS last_activity_at
FROM crm_accounts AS a
LEFT JOIN crm_orders AS o
    ON o.account_id = a.account_id
LEFT JOIN crm_contacts AS c
    ON c.account_id = a.account_id
LEFT JOIN crm_support_tickets AS st
    ON st.account_id = a.account_id
GROUP BY
    a.account_id,
    a.external_reference,
    a.display_name;

GRANT USAGE ON SCHEMA public TO app_service;
GRANT USAGE ON SCHEMA public TO app_reporting;
GRANT SELECT, INSERT, UPDATE ON crm_accounts TO app_service;
GRANT SELECT, INSERT, UPDATE ON crm_contacts TO app_service;
GRANT SELECT, INSERT, UPDATE ON crm_products TO app_service;
GRANT SELECT, INSERT, UPDATE ON crm_orders TO app_service;
GRANT SELECT, INSERT, UPDATE ON crm_order_items TO app_service;
GRANT SELECT, INSERT, UPDATE ON crm_payments TO app_service;
GRANT SELECT, INSERT, UPDATE ON crm_support_tickets TO app_service;
GRANT INSERT ON crm_audit_events TO app_service;
GRANT SELECT ON crm_order_summary TO app_service;
GRANT SELECT ON crm_customer_activity TO app_service;
GRANT SELECT ON crm_accounts TO app_reporting;
GRANT SELECT ON crm_contacts TO app_reporting;
GRANT SELECT ON crm_products TO app_reporting;
GRANT SELECT ON crm_orders TO app_reporting;
GRANT SELECT ON crm_order_items TO app_reporting;
GRANT SELECT ON crm_payments TO app_reporting;
GRANT SELECT ON crm_support_tickets TO app_reporting;
GRANT SELECT ON crm_audit_events TO app_reporting;
GRANT SELECT ON crm_order_summary TO app_reporting;
GRANT SELECT ON crm_customer_activity TO app_reporting;
GRANT USAGE, SELECT ON SEQUENCE crm_accounts_account_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE crm_contacts_contact_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE crm_products_product_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE crm_orders_order_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE crm_order_items_order_item_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE crm_payments_payment_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE crm_support_tickets_ticket_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE crm_audit_events_audit_event_id_seq TO app_service;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporting;
GRANT app_service TO app_owner;
GRANT app_reporting TO app_owner;