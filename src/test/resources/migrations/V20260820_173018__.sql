DROP TABLE IF EXISTS crm_ticket_messages;
DROP TABLE IF EXISTS crm_support_tickets;
DROP TABLE IF EXISTS crm_audit_events;
DROP TABLE IF EXISTS crm_payments;
DROP TABLE IF EXISTS crm_order_items;
DROP TABLE IF EXISTS crm_orders;
DROP TABLE IF EXISTS crm_products;
DROP TABLE IF EXISTS crm_addresses;
DROP TABLE IF EXISTS crm_contacts;
DROP TABLE IF EXISTS crm_accounts;

DROP ROLE IF EXISTS crm_service;
DROP ROLE IF EXISTS crm_reporting;
DROP ROLE IF EXISTS crm_readonly;
DROP ROLE IF EXISTS crm_owner;

CREATE ROLE crm_owner NOLOGIN;
CREATE ROLE crm_readonly NOLOGIN;
CREATE ROLE crm_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE crm_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE crm_accounts (
    account_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    industry varchar(120),
    annual_revenue numeric(18,2) NOT NULL DEFAULT 0,
    employee_count integer NOT NULL DEFAULT 0,
    account_score numeric(7,3) NOT NULL DEFAULT 0,
    onboarding_date date NOT NULL DEFAULT CURRENT_DATE,
    last_reviewed_at timestamp with time zone,
    metadata text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_accounts_status_check CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT crm_accounts_revenue_check CHECK (annual_revenue >= 0),
    CONSTRAINT crm_accounts_employee_check CHECK (employee_count >= 0),
    CONSTRAINT crm_accounts_score_check CHECK (account_score >= 0 AND account_score <= 100)
);

CREATE TABLE crm_contacts (
    contact_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES crm_accounts(account_id),
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    job_title varchar(160),
    is_primary boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    preferred_channel varchar(24) NOT NULL DEFAULT 'email',
    consented_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_contacts_channel_check CHECK (preferred_channel IN ('email', 'phone', 'sms', 'none')),
    CONSTRAINT crm_contacts_email_check CHECK (position('@' in email) > 1),
    CONSTRAINT crm_contacts_name_check CHECK (length(trim(first_name || ' ' || last_name)) >= 3),
    CONSTRAINT crm_contacts_unique_email UNIQUE (account_id, email)
);

CREATE TABLE crm_addresses (
    address_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES crm_accounts(account_id),
    address_type varchar(24) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_addresses_type_check CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT crm_addresses_country_check CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE crm_products (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_status varchar(24) NOT NULL DEFAULT 'available',
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    minimum_quantity integer NOT NULL DEFAULT 1,
    maximum_quantity integer,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_products_status_check CHECK (product_status IN ('draft', 'available', 'retired')),
    CONSTRAINT crm_products_price_check CHECK (unit_price >= 0),
    CONSTRAINT crm_products_tax_check CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT crm_products_minimum_check CHECK (minimum_quantity > 0),
    CONSTRAINT crm_products_maximum_check CHECK (maximum_quantity IS NULL OR maximum_quantity >= minimum_quantity)
);

CREATE TABLE crm_orders (
    order_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES crm_accounts(account_id),
    contact_id bigint REFERENCES crm_contacts(contact_id),
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(24) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_orders_status_check CHECK (order_status IN ('draft', 'pending', 'confirmed', 'fulfilled', 'cancelled')),
    CONSTRAINT crm_orders_currency_check CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT crm_orders_amounts_check CHECK (
        subtotal >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT crm_orders_total_check CHECK (
        total_amount = subtotal - discount_amount + tax_amount + shipping_amount
    ),
    CONSTRAINT crm_orders_dates_check CHECK (
        fulfilled_at IS NULL OR placed_at IS NULL OR fulfilled_at >= placed_at
    )
);

CREATE TABLE crm_order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES crm_orders(order_id),
    product_id bigint NOT NULL REFERENCES crm_products(product_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_rate numeric(8,5) NOT NULL DEFAULT 0,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    description text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_order_items_line_check CHECK (line_number > 0),
    CONSTRAINT crm_order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT crm_order_items_price_check CHECK (unit_price >= 0),
    CONSTRAINT crm_order_items_discount_check CHECK (discount_rate >= 0 AND discount_rate <= 1),
    CONSTRAINT crm_order_items_tax_check CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT crm_order_items_amount_check CHECK (
        line_subtotal >= 0 AND line_tax >= 0 AND line_total >= 0
    ),
    CONSTRAINT crm_order_items_unique_line UNIQUE (order_id, line_number)
);

CREATE TABLE crm_payments (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES crm_orders(order_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(24) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_name varchar(80),
    provider_response text,
    authorized_at timestamp with time zone,
    captured_at timestamp with time zone,
    failed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_payments_method_check CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit')),
    CONSTRAINT crm_payments_status_check CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT crm_payments_amount_check CHECK (amount > 0),
    CONSTRAINT crm_payments_currency_check CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE crm_support_tickets (
    ticket_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES crm_accounts(account_id),
    contact_id bigint REFERENCES crm_contacts(contact_id),
    ticket_number varchar(64) NOT NULL UNIQUE,
    subject varchar(240) NOT NULL,
    ticket_description text NOT NULL,
    priority varchar(16) NOT NULL DEFAULT 'normal',
    ticket_status varchar(24) NOT NULL DEFAULT 'open',
    assigned_team varchar(120),
    assigned_user varchar(160),
    opened_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    first_response_at timestamp with time zone,
    resolved_at timestamp with time zone,
    satisfaction_score integer,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_tickets_priority_check CHECK (priority IN ('low', 'normal', 'high', 'urgent')),
    CONSTRAINT crm_tickets_status_check CHECK (ticket_status IN ('open', 'pending', 'resolved', 'closed')),
    CONSTRAINT crm_tickets_satisfaction_check CHECK (
        satisfaction_score IS NULL OR satisfaction_score BETWEEN 1 AND 5
    ),
    CONSTRAINT crm_tickets_response_check CHECK (
        first_response_at IS NULL OR first_response_at >= opened_at
    )
);

CREATE TABLE crm_ticket_messages (
    message_id bigserial PRIMARY KEY,
    ticket_id bigint NOT NULL REFERENCES crm_support_tickets(ticket_id),
    sender_contact_id bigint REFERENCES crm_contacts(contact_id),
    sender_name varchar(200) NOT NULL,
    message_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    sent_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT crm_ticket_messages_body_check CHECK (length(trim(message_body)) > 0)
);

CREATE TABLE crm_audit_events (
    audit_event_id bigserial PRIMARY KEY,
    account_id bigint REFERENCES crm_accounts(account_id),
    actor_name varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id bigint,
    event_summary varchar(500) NOT NULL,
    event_details text,
    source_ip_text varchar(64),
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    correlation_key varchar(120),
    CONSTRAINT crm_audit_event_type_check CHECK (length(trim(event_type)) >= 3),
    CONSTRAINT crm_audit_entity_check CHECK (length(trim(entity_name)) >= 2)
);

CREATE INDEX crm_contacts_account_idx
    ON crm_contacts (account_id, is_active, last_name);

CREATE INDEX crm_addresses_account_type_idx
    ON crm_addresses (account_id, address_type, is_primary);

CREATE INDEX crm_orders_account_status_idx
    ON crm_orders (account_id, order_status, created_at DESC);

CREATE INDEX crm_orders_placed_idx
    ON crm_orders (placed_at DESC)
    WHERE placed_at IS NOT NULL;

CREATE INDEX crm_order_items_product_idx
    ON crm_order_items (product_id, order_id);

CREATE INDEX crm_payments_order_status_idx
    ON crm_payments (order_id, payment_status);

CREATE INDEX crm_tickets_account_status_idx
    ON crm_support_tickets (account_id, ticket_status, priority);

CREATE INDEX crm_tickets_opened_idx
    ON crm_support_tickets (opened_at DESC);

CREATE INDEX crm_messages_ticket_sent_idx
    ON crm_ticket_messages (ticket_id, sent_at);

CREATE INDEX crm_audit_account_time_idx
    ON crm_audit_events (account_id, occurred_at DESC);

CREATE INDEX crm_audit_entity_idx
    ON crm_audit_events (entity_name, entity_id, occurred_at DESC);

REVOKE ALL ON TABLE crm_accounts FROM PUBLIC;
REVOKE ALL ON TABLE crm_contacts FROM PUBLIC;
REVOKE ALL ON TABLE crm_addresses FROM PUBLIC;
REVOKE ALL ON TABLE crm_products FROM PUBLIC;
REVOKE ALL ON TABLE crm_orders FROM PUBLIC;
REVOKE ALL ON TABLE crm_order_items FROM PUBLIC;
REVOKE ALL ON TABLE crm_payments FROM PUBLIC;
REVOKE ALL ON TABLE crm_support_tickets FROM PUBLIC;
REVOKE ALL ON TABLE crm_ticket_messages FROM PUBLIC;
REVOKE ALL ON TABLE crm_audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO crm_owner;
GRANT USAGE ON SCHEMA public TO crm_readonly;
GRANT USAGE ON SCHEMA public TO crm_reporting;
GRANT USAGE ON SCHEMA public TO crm_service;

GRANT ALL PRIVILEGES ON TABLE crm_accounts TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_contacts TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_addresses TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_products TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_orders TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_order_items TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_payments TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_support_tickets TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_ticket_messages TO crm_owner;
GRANT ALL PRIVILEGES ON TABLE crm_audit_events TO crm_owner;

GRANT SELECT ON TABLE crm_accounts TO crm_readonly;
GRANT SELECT ON TABLE crm_contacts TO crm_readonly;
GRANT SELECT ON TABLE crm_addresses TO crm_readonly;
GRANT SELECT ON TABLE crm_products TO crm_readonly;
GRANT SELECT ON TABLE crm_orders TO crm_readonly;
GRANT SELECT ON TABLE crm_order_items TO crm_readonly;
GRANT SELECT ON TABLE crm_payments TO crm_readonly;
GRANT SELECT ON TABLE crm_support_tickets TO crm_readonly;
GRANT SELECT ON TABLE crm_ticket_messages TO crm_readonly;
GRANT SELECT ON TABLE crm_audit_events TO crm_readonly;

GRANT SELECT ON TABLE crm_accounts TO crm_reporting;
GRANT SELECT ON TABLE crm_orders TO crm_reporting;
GRANT SELECT ON TABLE crm_order_items TO crm_reporting;
GRANT SELECT ON TABLE crm_products TO crm_reporting;
GRANT SELECT ON TABLE crm_payments TO crm_reporting;
GRANT SELECT ON TABLE crm_audit_events TO crm_reporting;

GRANT SELECT, INSERT, UPDATE ON TABLE crm_accounts TO crm_service;
GRANT SELECT, INSERT, UPDATE ON TABLE crm_contacts TO crm_service;
GRANT SELECT, INSERT, UPDATE ON TABLE crm_addresses TO crm_service;
GRANT SELECT ON TABLE crm_products TO crm_service;
GRANT SELECT, INSERT, UPDATE ON TABLE crm_orders TO crm_service;
GRANT SELECT, INSERT, UPDATE ON TABLE crm_order_items TO crm_service;
GRANT SELECT, INSERT, UPDATE ON TABLE crm_payments TO crm_service;
GRANT SELECT, INSERT, UPDATE ON TABLE crm_support_tickets TO crm_service;
GRANT SELECT, INSERT ON TABLE crm_ticket_messages TO crm_service;
GRANT INSERT ON TABLE crm_audit_events TO crm_service;

GRANT USAGE, SELECT ON SEQUENCE crm_accounts_account_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_contacts_contact_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_addresses_address_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_products_product_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_orders_order_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_order_items_order_item_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_payments_payment_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_support_tickets_ticket_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_ticket_messages_message_id_seq TO crm_owner;
GRANT USAGE, SELECT ON SEQUENCE crm_audit_events_audit_event_id_seq TO crm_owner;

GRANT USAGE, SELECT ON SEQUENCE crm_accounts_account_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_contacts_contact_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_addresses_address_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_orders_order_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_order_items_order_item_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_payments_payment_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_support_tickets_ticket_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_ticket_messages_message_id_seq TO crm_service;
GRANT USAGE, SELECT ON SEQUENCE crm_audit_events_audit_event_id_seq TO crm_service;

GRANT crm_readonly TO crm_reporting;
GRANT crm_readonly TO crm_service;