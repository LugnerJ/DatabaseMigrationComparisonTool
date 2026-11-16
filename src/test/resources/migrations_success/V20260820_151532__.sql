DROP INDEX IF EXISTS customer_accounts_status_idx;
DROP INDEX IF EXISTS customer_addresses_customer_idx;
DROP INDEX IF EXISTS products_category_status_idx;
DROP INDEX IF EXISTS product_prices_product_effective_idx;
DROP INDEX IF EXISTS invoices_customer_status_idx;
DROP INDEX IF EXISTS invoices_created_at_idx;
DROP INDEX IF EXISTS invoice_line_items_invoice_position_idx;
DROP INDEX IF EXISTS payment_transactions_invoice_status_idx;
DROP INDEX IF EXISTS support_tickets_customer_status_idx;
DROP INDEX IF EXISTS support_tickets_assignee_status_idx;
DROP INDEX IF EXISTS support_messages_ticket_sent_idx;
DROP INDEX IF EXISTS audit_event_log_entity_idx;
DROP INDEX IF EXISTS audit_event_log_actor_time_idx;
DROP TABLE IF EXISTS invoice_line_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS support_messages;
DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customer_accounts;
DROP TABLE IF EXISTS product_prices;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS audit_event_log;
DROP TABLE IF EXISTS application_users;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;

CREATE ROLE application_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE application_users (
    user_id bigint PRIMARY KEY,
    external_reference varchar(160) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    password_digest text NOT NULL,
    user_status varchar(32) NOT NULL DEFAULT 'active',
    preferred_locale varchar(16) NOT NULL DEFAULT 'en-US',
    last_login_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    profile_document json,
    CONSTRAINT application_users_status_valid
        CHECK (user_status IN ('active', 'locked', 'pending', 'disabled')),
    CONSTRAINT application_users_email_valid
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    product_code varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    product_status varchar(32) NOT NULL DEFAULT 'active',
    tax_category varchar(64) NOT NULL DEFAULT 'standard',
    created_by bigint NOT NULL REFERENCES application_users(user_id),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    attributes json,
    CONSTRAINT products_status_valid
        CHECK (product_status IN ('active', 'inactive', 'archived')),
    CONSTRAINT products_code_length_valid
        CHECK (length(product_code) BETWEEN 2 AND 80)
);

CREATE TABLE product_prices (
    product_price_id bigint PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES products(product_id),
    currency_code char(3) NOT NULL,
    unit_amount numeric(18,4) NOT NULL,
    minimum_quantity numeric(18,4) NOT NULL DEFAULT 1,
    maximum_quantity numeric(18,4),
    effective_from timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamp with time zone,
    price_status varchar(32) NOT NULL DEFAULT 'active',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_prices_amount_valid
        CHECK (unit_amount >= 0),
    CONSTRAINT product_prices_quantity_valid
        CHECK (minimum_quantity > 0),
    CONSTRAINT product_prices_range_valid
        CHECK (maximum_quantity IS NULL OR maximum_quantity >= minimum_quantity),
    CONSTRAINT product_prices_status_valid
        CHECK (price_status IN ('active', 'inactive', 'expired'))
);

CREATE TABLE customer_accounts (
    customer_id bigint PRIMARY KEY,
    account_number varchar(64) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    trading_name varchar(240),
    primary_email varchar(320) NOT NULL,
    primary_phone varchar(64),
    account_status varchar(32) NOT NULL DEFAULT 'prospect',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    current_balance numeric(18,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    account_manager_id bigint REFERENCES application_users(user_id),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata json,
    CONSTRAINT customer_accounts_status_valid
        CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_accounts_credit_limit_valid
        CHECK (credit_limit >= 0)
);

CREATE TABLE customer_addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer_accounts(customer_id),
    address_type varchar(32) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region_code varchar(80),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'other')),
    CONSTRAINT customer_addresses_country_valid
        CHECK (length(country_code) = 2)
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    invoice_number varchar(80) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customer_accounts(customer_id),
    billing_address_id bigint REFERENCES customer_addresses(address_id),
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issued_at timestamp with time zone,
    due_at timestamp with time zone,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_by bigint NOT NULL REFERENCES application_users(user_id),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
            AND amount_paid >= 0
        ),
    CONSTRAINT invoices_dates_valid
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at)
);

CREATE TABLE invoice_line_items (
    invoice_line_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id),
    product_id bigint REFERENCES products(product_id),
    product_code_snapshot varchar(80) NOT NULL,
    description text NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    sort_position integer NOT NULL DEFAULT 1,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_items_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_items_amounts_valid
        CHECK (discount_amount >= 0 AND tax_amount >= 0 AND line_total >= 0),
    CONSTRAINT invoice_line_items_position_valid
        CHECK (sort_position > 0)
);

CREATE TABLE payment_transactions (
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id),
    customer_id bigint NOT NULL REFERENCES customer_accounts(customer_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_name varchar(100),
    provider_transaction_id varchar(200),
    received_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    settled_at timestamp with time zone,
    failure_reason text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (payment_amount > 0)
);

CREATE TABLE support_tickets (
    ticket_id bigint PRIMARY KEY,
    ticket_number varchar(80) NOT NULL UNIQUE,
    customer_id bigint REFERENCES customer_accounts(customer_id),
    opened_by bigint NOT NULL REFERENCES application_users(user_id),
    assigned_to bigint REFERENCES application_users(user_id),
    subject varchar(240) NOT NULL,
    ticket_description text NOT NULL,
    ticket_priority varchar(24) NOT NULL DEFAULT 'normal',
    ticket_status varchar(32) NOT NULL DEFAULT 'open',
    opened_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    first_response_at timestamp with time zone,
    resolved_at timestamp with time zone,
    tags json,
    CONSTRAINT support_tickets_priority_valid
        CHECK (ticket_priority IN ('low', 'normal', 'high', 'urgent')),
    CONSTRAINT support_tickets_status_valid
        CHECK (ticket_status IN ('open', 'in_progress', 'waiting', 'resolved', 'closed'))
);

CREATE TABLE support_messages (
    message_id bigint PRIMARY KEY,
    ticket_id bigint NOT NULL REFERENCES support_tickets(ticket_id),
    author_user_id bigint REFERENCES application_users(user_id),
    message_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    sent_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    attachments json,
    CONSTRAINT support_messages_body_valid
        CHECK (length(btrim(message_body)) > 0)
);

CREATE TABLE audit_event_log (
    audit_event_id bigint PRIMARY KEY,
    event_identifier uuid NOT NULL UNIQUE,
    actor_user_id bigint REFERENCES application_users(user_id),
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(200) NOT NULL,
    action_name varchar(80) NOT NULL,
    event_timestamp timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(200),
    source_ip_text varchar(64),
    event_payload json,
    CONSTRAINT audit_event_log_action_valid
        CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX customer_accounts_status_idx
    ON customer_accounts (account_status, created_at);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses (customer_id, address_type, is_primary);

CREATE INDEX products_category_status_idx
    ON products (product_category, product_status);

CREATE INDEX product_prices_product_effective_idx
    ON product_prices (product_id, effective_from, effective_until);

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, due_at);

CREATE INDEX invoices_created_at_idx
    ON invoices (created_at, invoice_status);

CREATE INDEX invoice_line_items_invoice_position_idx
    ON invoice_line_items (invoice_id, sort_position);

CREATE INDEX payment_transactions_invoice_status_idx
    ON payment_transactions (invoice_id, payment_status, received_at);

CREATE INDEX support_tickets_customer_status_idx
    ON support_tickets (customer_id, ticket_status, ticket_priority);

CREATE INDEX support_tickets_assignee_status_idx
    ON support_tickets (assigned_to, ticket_status, opened_at);

CREATE INDEX support_messages_ticket_sent_idx
    ON support_messages (ticket_id, sent_at);

CREATE INDEX audit_event_log_entity_idx
    ON audit_event_log (entity_type, entity_identifier, event_timestamp);

CREATE INDEX audit_event_log_actor_time_idx
    ON audit_event_log (actor_user_id, event_timestamp);

GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT SELECT ON application_users TO application_reader;
GRANT SELECT ON products TO application_reader;
GRANT SELECT ON product_prices TO application_reader;
GRANT SELECT ON customer_accounts TO application_reader;
GRANT SELECT ON customer_addresses TO application_reader;
GRANT SELECT ON invoices TO application_reader;
GRANT SELECT ON invoice_line_items TO application_reader;
GRANT SELECT ON payment_transactions TO application_reader;
GRANT SELECT ON support_tickets TO application_reader;
GRANT SELECT ON support_messages TO application_reader;
GRANT SELECT ON audit_event_log TO application_reader;

GRANT SELECT, INSERT, UPDATE ON application_users TO application_writer;
GRANT SELECT, INSERT, UPDATE ON products TO application_writer;
GRANT SELECT, INSERT, UPDATE ON product_prices TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer_accounts TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO application_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO application_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_line_items TO application_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO application_writer;
GRANT SELECT, INSERT, UPDATE ON support_tickets TO application_writer;
GRANT SELECT, INSERT, UPDATE ON support_messages TO application_writer;
GRANT SELECT, INSERT ON audit_event_log TO application_writer;

GRANT SELECT ON invoices, invoice_line_items, payment_transactions, customer_accounts TO reporting_reader;
GRANT SELECT ON products, product_prices TO reporting_reader;
GRANT SELECT ON audit_event_log TO reporting_reader;

REVOKE DELETE ON application_users, products, product_prices, customer_accounts, customer_addresses, invoices, invoice_line_items, payment_transactions, support_tickets, support_messages, audit_event_log FROM application_writer;
REVOKE INSERT, UPDATE, DELETE ON application_users, products, product_prices, customer_accounts, customer_addresses, invoices, invoice_line_items, payment_transactions, support_tickets, support_messages, audit_event_log FROM application_reader;
REVOKE INSERT, UPDATE, DELETE ON application_users, products, product_prices, customer_accounts, customer_addresses, invoices, invoice_line_items, payment_transactions, support_tickets, support_messages, audit_event_log FROM reporting_reader;