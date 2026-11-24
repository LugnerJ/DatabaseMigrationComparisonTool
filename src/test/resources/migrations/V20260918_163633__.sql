DROP VIEW IF EXISTS migration_customer_order_summary;
DROP VIEW IF EXISTS migration_account_activity_summary;
DROP TABLE IF EXISTS migration_order_items;
DROP TABLE IF EXISTS migration_orders;
DROP TABLE IF EXISTS migration_products;
DROP TABLE IF EXISTS migration_categories;
DROP TABLE IF EXISTS migration_customer_addresses;
DROP TABLE IF EXISTS migration_customers;
DROP TABLE IF EXISTS migration_accounts;
DROP TABLE IF EXISTS migration_audit_events;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_accounts (
    account_id bigserial PRIMARY KEY,
    account_code varchar(64) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    billing_email varchar(320),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_reviewed_at timestamp with time zone,
    metadata json
);

CREATE TABLE migration_customers (
    customer_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES migration_accounts(account_id),
    external_reference varchar(128) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notes text,
    UNIQUE (account_id, external_reference),
    UNIQUE (account_id, email)
);

CREATE TABLE migration_customer_addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES migration_customers(customer_id),
    address_type varchar(32) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_categories (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES migration_categories(category_id),
    category_code varchar(64) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_products (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL REFERENCES migration_categories(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0,
    reorder_level numeric(18,4) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_orders (
    order_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES migration_accounts(account_id),
    customer_id bigint NOT NULL REFERENCES migration_customers(customer_id),
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,4) NOT NULL DEFAULT 0,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    internal_notes text
);

CREATE TABLE migration_order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES migration_orders(order_id),
    product_id bigint NOT NULL REFERENCES migration_products(product_id),
    item_sequence integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL,
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, item_sequence)
);

CREATE TABLE migration_audit_events (
    audit_event_id bigserial PRIMARY KEY,
    account_id bigint REFERENCES migration_accounts(account_id),
    customer_id bigint REFERENCES migration_customers(customer_id),
    order_id bigint REFERENCES migration_orders(order_id),
    actor_name varchar(200) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    event_message text NOT NULL,
    event_payload json,
    source_ip varchar(64),
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX migration_customers_account_status_idx
    ON migration_customers (account_id, customer_status);

CREATE INDEX migration_customers_email_idx
    ON migration_customers (lower(email));

CREATE INDEX migration_addresses_customer_primary_idx
    ON migration_customer_addresses (customer_id, is_primary);

CREATE INDEX migration_categories_parent_order_idx
    ON migration_categories (parent_category_id, display_order);

CREATE INDEX migration_products_category_active_idx
    ON migration_products (category_id, is_active);

CREATE INDEX migration_products_name_search_idx
    ON migration_products (lower(product_name));

CREATE INDEX migration_orders_account_status_created_idx
    ON migration_orders (account_id, order_status, created_at DESC);

CREATE INDEX migration_orders_customer_created_idx
    ON migration_orders (customer_id, created_at DESC);

CREATE INDEX migration_order_items_product_idx
    ON migration_order_items (product_id);

CREATE INDEX migration_audit_events_account_time_idx
    ON migration_audit_events (account_id, occurred_at DESC);

CREATE INDEX migration_audit_events_entity_time_idx
    ON migration_audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW migration_account_activity_summary AS
SELECT
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0::numeric) AS gross_order_value,
    COALESCE(SUM(
        CASE
            WHEN o.order_status IN ('pending', 'confirmed', 'processing', 'fulfilled')
            THEN o.total_amount
            ELSE 0::numeric
        END
    ), 0::numeric) AS active_order_value,
    MAX(o.created_at) AS last_order_created_at,
    MAX(c.updated_at) AS last_customer_updated_at
FROM migration_accounts AS a
LEFT JOIN migration_customers AS c
    ON c.account_id = a.account_id
LEFT JOIN migration_orders AS o
    ON o.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status;

CREATE VIEW migration_customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0::numeric) AS lifetime_order_value,
    COALESCE(AVG(o.total_amount), 0::numeric) AS average_order_value,
    MIN(o.created_at) AS first_order_created_at,
    MAX(o.created_at) AS most_recent_order_created_at,
    COUNT(DISTINCT oi.product_id) AS distinct_product_count
FROM migration_customers AS c
LEFT JOIN migration_orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN migration_order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status;

GRANT USAGE ON SCHEMA public TO migration_owner;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_readonly;

GRANT ALL PRIVILEGES ON TABLE
    migration_accounts,
    migration_customers,
    migration_customer_addresses,
    migration_categories,
    migration_products,
    migration_orders,
    migration_order_items,
    migration_audit_events
TO migration_owner;

GRANT ALL PRIVILEGES ON SEQUENCE
    migration_accounts_account_id_seq,
    migration_customers_customer_id_seq,
    migration_customer_addresses_address_id_seq,
    migration_categories_category_id_seq,
    migration_products_product_id_seq,
    migration_orders_order_id_seq,
    migration_order_items_order_item_id_seq,
    migration_audit_events_audit_event_id_seq
TO migration_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    migration_accounts,
    migration_customers,
    migration_customer_addresses,
    migration_categories,
    migration_products,
    migration_orders,
    migration_order_items,
    migration_audit_events
TO migration_writer;

GRANT USAGE, SELECT ON SEQUENCE
    migration_accounts_account_id_seq,
    migration_customers_customer_id_seq,
    migration_customer_addresses_address_id_seq,
    migration_categories_category_id_seq,
    migration_products_product_id_seq,
    migration_orders_order_id_seq,
    migration_order_items_order_item_id_seq,
    migration_audit_events_audit_event_id_seq
TO migration_writer;

GRANT SELECT ON TABLE
    migration_accounts,
    migration_customers,
    migration_customer_addresses,
    migration_categories,
    migration_products,
    migration_orders,
    migration_order_items,
    migration_audit_events,
    migration_account_activity_summary,
    migration_customer_order_summary
TO migration_readonly;

REVOKE ALL PRIVILEGES ON TABLE
    migration_audit_events
FROM migration_readonly;

GRANT SELECT ON TABLE
    migration_account_activity_summary,
    migration_customer_order_summary
TO migration_readonly;

GRANT SELECT ON TABLE
    migration_account_activity_summary
TO migration_writer;

GRANT SELECT ON TABLE
    migration_customer_order_summary
TO migration_writer;

GRANT UPDATE (
    account_name,
    account_status,
    billing_email,
    updated_at,
    last_reviewed_at,
    metadata
) ON migration_accounts TO migration_writer;

GRANT UPDATE (
    first_name,
    last_name,
    email,
    phone_number,
    customer_status,
    marketing_consent,
    updated_at,
    notes
) ON migration_customers TO migration_writer;

GRANT UPDATE (
    category_name,
    category_description,
    display_order,
    is_enabled,
    updated_at
) ON migration_categories TO migration_writer;

GRANT UPDATE (
    product_name,
    product_description,
    unit_price,
    tax_rate,
    inventory_quantity,
    reorder_level,
    is_active,
    attributes,
    updated_at
) ON migration_products TO migration_writer;

GRANT UPDATE (
    order_status,
    discount_amount,
    tax_amount,
    shipping_amount,
    total_amount,
    placed_at,
    fulfilled_at,
    cancelled_at,
    updated_at,
    internal_notes
) ON migration_orders TO migration_writer;

GRANT INSERT ON migration_audit_events TO migration_writer;