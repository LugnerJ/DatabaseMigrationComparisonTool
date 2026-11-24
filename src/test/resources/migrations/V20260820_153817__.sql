DROP VIEW IF EXISTS migration_lab.customer_order_summary;
DROP TABLE IF EXISTS migration_lab.audit_events;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.product_categories;
DROP TABLE IF EXISTS migration_lab.customers;
DROP TABLE IF EXISTS migration_lab.addresses;
DROP TABLE IF EXISTS migration_lab.user_sessions;
DROP TABLE IF EXISTS migration_lab.application_users;
DROP TABLE IF EXISTS migration_lab.organizations;
DROP TABLE IF EXISTS migration_lab.system_settings;
DROP SEQUENCE IF EXISTS migration_lab.audit_events_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.order_items_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.orders_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.products_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.product_categories_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.customers_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.addresses_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.user_sessions_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.application_users_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.organizations_id_seq;
DROP SEQUENCE IF EXISTS migration_lab.system_settings_id_seq;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS reporting_user;

CREATE SCHEMA IF NOT EXISTS migration_lab;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE SEQUENCE migration_lab.system_settings_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_lab.organizations_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_lab.application_users_id_seq
    AS bigint
    START WITH 10000
    INCREMENT BY 1
    MINVALUE 10000
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE migration_lab.user_sessions_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE migration_lab.addresses_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_lab.customers_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_lab.product_categories_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_lab.products_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE migration_lab.orders_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE migration_lab.order_items_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE migration_lab.audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 200;

CREATE TABLE migration_lab.system_settings (
    setting_id bigint NOT NULL DEFAULT nextval('migration_lab.system_settings_id_seq'),
    setting_key varchar(160) NOT NULL,
    setting_value text NOT NULL,
    value_type varchar(32) NOT NULL DEFAULT 'text',
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT system_settings_pkey PRIMARY KEY (setting_id),
    CONSTRAINT system_settings_key_unique UNIQUE (setting_key),
    CONSTRAINT system_settings_type_check CHECK (value_type IN ('text', 'number', 'boolean', 'json'))
);

CREATE TABLE migration_lab.organizations (
    organization_id bigint NOT NULL DEFAULT nextval('migration_lab.organizations_id_seq'),
    organization_code varchar(40) NOT NULL,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(240),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT organizations_pkey PRIMARY KEY (organization_id),
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_name_unique UNIQUE (organization_name)
);

CREATE TABLE migration_lab.application_users (
    user_id bigint NOT NULL DEFAULT nextval('migration_lab.application_users_id_seq'),
    organization_id bigint NOT NULL,
    external_identifier varchar(180),
    email varchar(320) NOT NULL,
    display_name varchar(180) NOT NULL,
    password_digest varchar(255),
    user_status varchar(24) NOT NULL DEFAULT 'pending',
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT application_users_pkey PRIMARY KEY (user_id),
    CONSTRAINT application_users_email_unique UNIQUE (organization_id, email),
    CONSTRAINT application_users_external_unique UNIQUE (organization_id, external_identifier),
    CONSTRAINT application_users_status_check CHECK (user_status IN ('pending', 'active', 'suspended', 'closed')),
    CONSTRAINT application_users_organization_fkey FOREIGN KEY (organization_id)
        REFERENCES migration_lab.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE migration_lab.user_sessions (
    session_id bigint NOT NULL DEFAULT nextval('migration_lab.user_sessions_id_seq'),
    user_id bigint NOT NULL,
    session_token_hash varchar(255) NOT NULL,
    client_ip_text varchar(64),
    user_agent text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    expires_at timestamptz NOT NULL,
    revoked_at timestamptz,
    session_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT user_sessions_pkey PRIMARY KEY (session_id),
    CONSTRAINT user_sessions_token_unique UNIQUE (session_token_hash),
    CONSTRAINT user_sessions_expiry_check CHECK (expires_at > created_at),
    CONSTRAINT user_sessions_user_fkey FOREIGN KEY (user_id)
        REFERENCES migration_lab.application_users (user_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE migration_lab.addresses (
    address_id bigint NOT NULL DEFAULT nextval('migration_lab.addresses_id_seq'),
    organization_id bigint NOT NULL,
    address_label varchar(80) NOT NULL,
    recipient_name varchar(180) NOT NULL,
    address_line_one varchar(220) NOT NULL,
    address_line_two varchar(220),
    city varchar(120) NOT NULL,
    region_code varchar(40),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT addresses_organization_fkey FOREIGN KEY (organization_id)
        REFERENCES migration_lab.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE migration_lab.customers (
    customer_id bigint NOT NULL DEFAULT nextval('migration_lab.customers_id_seq'),
    organization_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    customer_number varchar(64) NOT NULL,
    customer_name varchar(220) NOT NULL,
    email varchar(320),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(16,2) NOT NULL DEFAULT 0.00,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_number_unique UNIQUE (organization_id, customer_number),
    CONSTRAINT customers_status_check CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT customers_credit_check CHECK (credit_limit >= 0),
    CONSTRAINT customers_organization_fkey FOREIGN KEY (organization_id)
        REFERENCES migration_lab.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customers_billing_address_fkey FOREIGN KEY (billing_address_id)
        REFERENCES migration_lab.addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT customers_shipping_address_fkey FOREIGN KEY (shipping_address_id)
        REFERENCES migration_lab.addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE migration_lab.product_categories (
    category_id bigint NOT NULL DEFAULT nextval('migration_lab.product_categories_id_seq'),
    organization_id bigint NOT NULL,
    parent_category_id bigint,
    category_code varchar(64) NOT NULL,
    category_name varchar(180) NOT NULL,
    category_path text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT product_categories_pkey PRIMARY KEY (category_id),
    CONSTRAINT product_categories_code_unique UNIQUE (organization_id, category_code),
    CONSTRAINT product_categories_order_check CHECK (display_order >= 0),
    CONSTRAINT product_categories_organization_fkey FOREIGN KEY (organization_id)
        REFERENCES migration_lab.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_categories_parent_fkey FOREIGN KEY (parent_category_id)
        REFERENCES migration_lab.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE migration_lab.products (
    product_id bigint NOT NULL DEFAULT nextval('migration_lab.products_id_seq'),
    organization_id bigint NOT NULL,
    category_id bigint,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(16,4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0,
    product_status varchar(24) NOT NULL DEFAULT 'active',
    specifications jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_unique UNIQUE (organization_id, sku),
    CONSTRAINT products_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_check CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_check CHECK (reorder_threshold >= 0),
    CONSTRAINT products_status_check CHECK (product_status IN ('draft', 'active', 'discontinued')),
    CONSTRAINT products_organization_fkey FOREIGN KEY (organization_id)
        REFERENCES migration_lab.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT products_category_fkey FOREIGN KEY (category_id)
        REFERENCES migration_lab.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE migration_lab.orders (
    order_id bigint NOT NULL DEFAULT nextval('migration_lab.orders_id_seq'),
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL,
    order_status varchar(24) NOT NULL DEFAULT 'draft',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_number_unique UNIQUE (organization_id, order_number),
    CONSTRAINT orders_status_check CHECK (order_status IN ('draft', 'submitted', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_amounts_check CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT orders_organization_fkey FOREIGN KEY (organization_id)
        REFERENCES migration_lab.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT orders_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES migration_lab.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE migration_lab.order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('migration_lab.order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(16,4) NOT NULL,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    line_total numeric(16,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_line_unique UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_items_price_check CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_check CHECK (tax_amount >= 0),
    CONSTRAINT order_items_order_fkey FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey FOREIGN KEY (product_id)
        REFERENCES migration_lab.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE migration_lab.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('migration_lab.audit_events_id_seq'),
    organization_id bigint,
    actor_user_id bigint,
    event_name varchar(160) NOT NULL,
    entity_name varchar(120),
    entity_identifier varchar(180),
    event_timestamp timestamptz NOT NULL DEFAULT clock_timestamp(),
    success boolean NOT NULL DEFAULT true,
    request_identifier varchar(160),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_organization_fkey FOREIGN KEY (organization_id)
        REFERENCES migration_lab.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_events_actor_fkey FOREIGN KEY (actor_user_id)
        REFERENCES migration_lab.application_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE VIEW migration_lab.customer_order_summary AS
SELECT
    c.organization_id,
    c.customer_id,
    c.customer_number,
    c.customer_name,
    count(DISTINCT o.order_id) AS order_count,
    coalesce(sum(o.total_amount), 0.00)::numeric(16,2) AS lifetime_order_value,
    max(o.created_at) AS latest_order_at
FROM migration_lab.customers AS c
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.organization_id,
    c.customer_id,
    c.customer_number,
    c.customer_name;

GRANT USAGE ON SCHEMA migration_lab TO app_readonly;
GRANT USAGE ON SCHEMA migration_lab TO app_writer;
GRANT USAGE ON SCHEMA migration_lab TO app_service;
GRANT USAGE ON SCHEMA migration_lab TO reporting_user;

GRANT SELECT ON ALL TABLES IN SCHEMA migration_lab TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA migration_lab TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.audit_events TO app_service;
GRANT SELECT ON migration_lab.customer_order_summary TO reporting_user;
GRANT SELECT ON migration_lab.organizations TO reporting_user;
GRANT SELECT ON migration_lab.customers TO reporting_user;
GRANT SELECT ON migration_lab.orders TO reporting_user;
GRANT SELECT ON migration_lab.order_items TO reporting_user;
GRANT SELECT ON migration_lab.products TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO app_service;

REVOKE DELETE ON ALL TABLES IN SCHEMA migration_lab FROM app_writer;
REVOKE ALL ON migration_lab.system_settings FROM app_readonly;
REVOKE ALL ON migration_lab.audit_events FROM app_readonly;
REVOKE ALL ON migration_lab.user_sessions FROM app_readonly;
REVOKE ALL ON migration_lab.system_settings FROM reporting_user;
REVOKE ALL ON migration_lab.audit_events FROM reporting_user;

GRANT SELECT ON migration_lab.system_settings TO app_service;
GRANT SELECT ON migration_lab.application_users TO app_service;
GRANT SELECT, INSERT, UPDATE ON migration_lab.user_sessions TO app_service;
GRANT SELECT, INSERT ON migration_lab.audit_events TO app_service;
GRANT SELECT, INSERT, UPDATE ON migration_lab.orders TO app_service;
GRANT SELECT, INSERT, UPDATE ON migration_lab.order_items TO app_service;
GRANT SELECT ON migration_lab.products TO app_service;

GRANT SELECT ON migration_lab.organizations TO app_readonly;
GRANT SELECT ON migration_lab.customers TO app_readonly;
GRANT SELECT ON migration_lab.products TO app_readonly;
GRANT SELECT ON migration_lab.orders TO app_readonly;
GRANT SELECT ON migration_lab.order_items TO app_readonly;
GRANT SELECT ON migration_lab.customer_order_summary TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON migration_lab.organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.application_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab.user_sessions TO app_writer;
GRANT SELECT, INSERT ON migration_lab.audit_events TO app_writer;

GRANT SELECT ON migration_lab.customer_order_summary TO app_service;
GRANT SELECT ON migration_lab.customer_order_summary TO app_writer;