DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory_locations;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS organizations;
DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS payment_transactions_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS customer_addresses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP SEQUENCE IF EXISTS inventory_locations_id_seq;
DROP SEQUENCE IF EXISTS inventory_items_id_seq;
DROP SEQUENCE IF EXISTS organizations_id_seq;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS application_readonly;

CREATE ROLE application_readonly;
CREATE ROLE migration_writer;
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE organizations_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE inventory_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE inventory_locations_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customer_addresses_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE orders_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE payment_transactions_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE organizations (
    organization_id bigint NOT NULL DEFAULT nextval('organizations_id_seq'::regclass),
    organization_code varchar(40) NOT NULL,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    billing_email varchar(320),
    support_email varchar(320),
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_pkey PRIMARY KEY (organization_id),
    CONSTRAINT organizations_code_key UNIQUE (organization_code),
    CONSTRAINT organizations_legal_name_key UNIQUE (legal_name)
);

CREATE TABLE inventory_locations (
    inventory_location_id bigint NOT NULL DEFAULT nextval('inventory_locations_id_seq'::regclass),
    organization_id bigint NOT NULL,
    location_code varchar(50) NOT NULL,
    location_name varchar(180) NOT NULL,
    address_line_one varchar(240),
    address_line_two varchar(240),
    city varchar(120),
    region_name varchar(120),
    postal_code varchar(40),
    country_code char(2) NOT NULL,
    manager_email varchar(320),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_locations_pkey PRIMARY KEY (inventory_location_id),
    CONSTRAINT inventory_locations_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT inventory_locations_code_key
        UNIQUE (organization_id, location_code)
);

CREATE TABLE inventory_items (
    inventory_item_id bigint NOT NULL DEFAULT nextval('inventory_items_id_seq'::regclass),
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    item_name varchar(240) NOT NULL,
    item_description text,
    item_category varchar(100),
    unit_of_measure varchar(30) NOT NULL DEFAULT 'unit',
    unit_cost numeric(18,6) NOT NULL DEFAULT 0,
    reorder_level numeric(18,6) NOT NULL DEFAULT 0,
    reorder_quantity numeric(18,6) NOT NULL DEFAULT 0,
    total_quantity numeric(18,6) NOT NULL DEFAULT 0,
    reserved_quantity numeric(18,6) NOT NULL DEFAULT 0,
    available_quantity numeric(18,6) NOT NULL DEFAULT 0,
    weight_grams numeric(18,6),
    dimensions json,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_items_pkey PRIMARY KEY (inventory_item_id),
    CONSTRAINT inventory_items_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT inventory_items_sku_key
        UNIQUE (organization_id, sku)
);

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'::regclass),
    organization_id bigint NOT NULL,
    external_customer_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(60),
    preferred_language varchar(20) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0,
    last_order_at timestamptz,
    notes text,
    profile_data json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT customers_external_reference_key
        UNIQUE (organization_id, external_customer_reference)
);

CREATE TABLE customer_addresses (
    customer_address_id bigint NOT NULL DEFAULT nextval('customer_addresses_id_seq'::regclass),
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL DEFAULT 'shipping',
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    phone_number varchar(60),
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_pkey PRIMARY KEY (customer_address_id),
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'::regclass),
    organization_id bigint NOT NULL,
    product_code varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_type varchar(60) NOT NULL DEFAULT 'physical',
    base_price numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(9,6) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    active boolean NOT NULL DEFAULT true,
    attributes json,
    published_at timestamptz,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT products_code_key
        UNIQUE (organization_id, product_code)
);

CREATE TABLE orders (
    order_id bigint NOT NULL DEFAULT nextval('orders_id_seq'::regclass),
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    payment_status varchar(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    billing_address_id bigint,
    shipping_address_id bigint,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    customer_note text,
    internal_note text,
    placed_at timestamptz,
    completed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_addresses (customer_address_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses (customer_address_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT orders_number_key
        UNIQUE (organization_id, order_number)
);

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'::regclass),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    quantity numeric(18,6) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    fulfillment_status varchar(40) NOT NULL DEFAULT 'pending',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigint NOT NULL DEFAULT nextval('payment_transactions_id_seq'::regclass),
    organization_id bigint NOT NULL,
    order_id bigint NOT NULL,
    provider_name varchar(100) NOT NULL,
    provider_transaction_reference varchar(180),
    transaction_type varchar(40) NOT NULL,
    transaction_status varchar(40) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    failure_code varchar(100),
    failure_message text,
    provider_response json,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_pkey PRIMARY KEY (payment_transaction_id),
    CONSTRAINT payment_transactions_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT payment_transactions_provider_reference_key
        UNIQUE (provider_name, provider_transaction_reference)
);

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'::regclass),
    organization_id bigint,
    actor_role_name varchar(160),
    actor_identifier varchar(320),
    event_name varchar(180) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180),
    request_identifier varchar(180),
    source_ip_text varchar(120),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE INDEX inventory_locations_organization_idx
    ON inventory_locations (organization_id, active, location_name);

CREATE INDEX inventory_items_organization_active_idx
    ON inventory_items (organization_id, active, item_category);

CREATE INDEX customers_organization_email_idx
    ON customers (organization_id, email);

CREATE INDEX customer_addresses_customer_default_idx
    ON customer_addresses (customer_id, is_default, address_type);

CREATE INDEX products_organization_active_idx
    ON products (organization_id, active, product_name);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_organization_status_idx
    ON orders (organization_id, order_status, payment_status, created_at DESC);

CREATE INDEX order_items_order_idx
    ON order_items (order_id, product_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, transaction_status, processed_at DESC);

CREATE INDEX audit_events_organization_occurred_idx
    ON audit_events (organization_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO application_readonly;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON organizations TO application_readonly;
GRANT SELECT ON inventory_locations TO application_readonly;
GRANT SELECT ON inventory_items TO application_readonly;
GRANT SELECT ON customers TO application_readonly;
GRANT SELECT ON customer_addresses TO application_readonly;
GRANT SELECT ON products TO application_readonly;
GRANT SELECT ON orders TO application_readonly;
GRANT SELECT ON order_items TO application_readonly;
GRANT SELECT ON payment_transactions TO application_readonly;
GRANT SELECT ON audit_events TO application_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_locations TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_locations TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO application_user;
GRANT INSERT ON audit_events TO application_user;

GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON inventory_locations TO reporting_user;
GRANT SELECT ON inventory_items TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON customer_addresses TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON payment_transactions TO reporting_user;
GRANT SELECT ON audit_events TO reporting_user;

GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_locations_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_items_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_id_seq TO migration_writer;

GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_locations_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_items_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE audit_events_id_seq TO application_user;

GRANT SELECT ON SEQUENCE organizations_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE inventory_locations_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE inventory_items_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE customers_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE customer_addresses_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE products_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE orders_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE order_items_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE payment_transactions_id_seq TO reporting_user;
GRANT SELECT ON SEQUENCE audit_events_id_seq TO reporting_user;