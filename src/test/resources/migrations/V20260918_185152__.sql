DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customers
(
    customer_id              bigserial PRIMARY KEY,
    external_reference       varchar(120) NOT NULL UNIQUE,
    email_address            varchar(320) NOT NULL UNIQUE,
    first_name               varchar(120) NOT NULL,
    last_name                varchar(120) NOT NULL,
    phone_number             varchar(40),
    customer_status          varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in         boolean NOT NULL DEFAULT false,
    registered_at             timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_activity_at          timestamptz,
    created_by                varchar(120) NOT NULL DEFAULT CURRENT_USER,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'archived')),
    CONSTRAINT customers_email_nonempty
        CHECK (length(trim(email_address)) > 3),
    CONSTRAINT customers_name_nonempty
        CHECK (length(trim(first_name)) > 0 AND length(trim(last_name)) > 0)
);

CREATE TABLE customer_addresses
(
    address_id                bigserial PRIMARY KEY,
    customer_id               bigint NOT NULL,
    address_label             varchar(80) NOT NULL DEFAULT 'primary',
    address_line_1            varchar(240) NOT NULL,
    address_line_2            varchar(240),
    city                      varchar(120) NOT NULL,
    region                    varchar(120),
    postal_code               varchar(32) NOT NULL,
    country_code              char(2) NOT NULL,
    is_default                boolean NOT NULL DEFAULT false,
    created_at                timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT customer_addresses_country_valid
        CHECK (country_code = upper(country_code) AND length(country_code) = 2),
    CONSTRAINT customer_addresses_postal_nonempty
        CHECK (length(trim(postal_code)) > 0)
);

CREATE TABLE product_categories
(
    category_id               bigserial PRIMARY KEY,
    category_code             varchar(60) NOT NULL UNIQUE,
    category_name             varchar(160) NOT NULL,
    description               text,
    parent_category_id        bigint,
    display_order             integer NOT NULL DEFAULT 0,
    is_active                 boolean NOT NULL DEFAULT true,
    created_at                timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES product_categories(category_id),
    CONSTRAINT product_categories_order_valid
        CHECK (display_order >= 0),
    CONSTRAINT product_categories_name_nonempty
        CHECK (length(trim(category_name)) > 0)
);

CREATE TABLE products
(
    product_id                bigserial PRIMARY KEY,
    category_id               bigint NOT NULL,
    stock_keeping_unit        varchar(80) NOT NULL UNIQUE,
    product_name              varchar(240) NOT NULL,
    product_description       text,
    unit_price                numeric(14,2) NOT NULL,
    tax_rate                  numeric(7,4) NOT NULL DEFAULT 0,
    available_quantity        integer NOT NULL DEFAULT 0,
    reorder_threshold         integer NOT NULL DEFAULT 0,
    is_active                 boolean NOT NULL DEFAULT true,
    metadata_text             text,
    created_at                timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id) REFERENCES product_categories(category_id),
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_quantity_valid
        CHECK (available_quantity >= 0 AND reorder_threshold >= 0),
    CONSTRAINT products_name_nonempty
        CHECK (length(trim(product_name)) > 0)
);

CREATE TABLE orders
(
    order_id                  bigserial PRIMARY KEY,
    customer_id               bigint NOT NULL,
    shipping_address_id       bigint,
    order_reference            varchar(100) NOT NULL UNIQUE,
    order_status               varchar(40) NOT NULL DEFAULT 'pending',
    currency_code              char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount            numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount                 numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount            numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount            numeric(14,2) NOT NULL DEFAULT 0,
    total_amount               numeric(14,2) NOT NULL DEFAULT 0,
    placed_at                  timestamptz,
    fulfilled_at               timestamptz,
    created_at                 timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                 timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT orders_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses(address_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled', 'refunded')),
    CONSTRAINT orders_currency_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3),
    CONSTRAINT orders_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount)
);

CREATE TABLE order_items
(
    order_item_id             bigserial PRIMARY KEY,
    order_id                  bigint NOT NULL,
    product_id                bigint NOT NULL,
    item_sequence             integer NOT NULL,
    product_name_snapshot     varchar(240) NOT NULL,
    sku_snapshot              varchar(80) NOT NULL,
    quantity                  integer NOT NULL,
    unit_price                numeric(14,2) NOT NULL,
    tax_amount                numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount            numeric(14,2) NOT NULL DEFAULT 0,
    line_total                numeric(14,2) NOT NULL,
    created_at                timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT order_items_sequence_unique
        UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_prices_valid
        CHECK (unit_price >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND line_total >= 0),
    CONSTRAINT order_items_line_total_consistent
        CHECK (line_total = (quantity * unit_price) + tax_amount - discount_amount)
);

CREATE TABLE payment_transactions
(
    payment_id                bigserial PRIMARY KEY,
    order_id                  bigint NOT NULL,
    transaction_reference     varchar(140) NOT NULL UNIQUE,
    payment_provider          varchar(80) NOT NULL,
    payment_method            varchar(50) NOT NULL,
    transaction_status        varchar(40) NOT NULL DEFAULT 'initiated',
    amount                    numeric(14,2) NOT NULL,
    currency_code             char(3) NOT NULL DEFAULT 'USD',
    provider_response         text,
    processed_at              timestamptz,
    created_at                timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('initiated', 'authorized', 'captured', 'failed', 'voided', 'refunded')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3)
);

CREATE TABLE audit_events
(
    audit_event_id            bigserial PRIMARY KEY,
    entity_type               varchar(80) NOT NULL,
    entity_id                 bigint NOT NULL,
    event_type                varchar(100) NOT NULL,
    actor_name                varchar(160) NOT NULL DEFAULT CURRENT_USER,
    event_summary             varchar(500) NOT NULL,
    event_details             text,
    correlation_reference     varchar(160),
    occurred_at               timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_type_valid
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT audit_events_event_type_valid
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_summary_valid
        CHECK (length(trim(event_summary)) > 0)
);

CREATE INDEX customers_status_activity_idx
    ON customers (customer_status, last_activity_at DESC);

CREATE INDEX customer_addresses_customer_default_idx
    ON customer_addresses (customer_id, is_default DESC);

CREATE INDEX product_categories_parent_active_idx
    ON product_categories (parent_category_id, is_active);

CREATE INDEX products_category_active_price_idx
    ON products (category_id, is_active, unit_price);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, transaction_status);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_type, entity_id, occurred_at DESC);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

REVOKE ALL ON SEQUENCE customers_customer_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE customer_addresses_address_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_categories_category_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE products_product_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE orders_order_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE order_items_order_item_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE payment_transactions_payment_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE audit_events_audit_event_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_service;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_service;
GRANT SELECT ON TABLE product_categories TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_service;
GRANT SELECT, INSERT ON TABLE audit_events TO app_service;

GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE customer_addresses TO app_readonly;
GRANT SELECT ON TABLE product_categories TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE orders TO app_readonly;
GRANT SELECT ON TABLE order_items TO app_readonly;
GRANT SELECT ON TABLE payment_transactions TO app_readonly;
GRANT SELECT ON TABLE audit_events TO app_readonly;

GRANT SELECT ON TABLE customers TO app_reporting;
GRANT SELECT ON TABLE product_categories TO app_reporting;
GRANT SELECT ON TABLE products TO app_reporting;
GRANT SELECT ON TABLE orders TO app_reporting;
GRANT SELECT ON TABLE order_items TO app_reporting;
GRANT SELECT ON TABLE payment_transactions TO app_reporting;
GRANT SELECT ON TABLE audit_events TO app_reporting;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_address_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE product_categories_category_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_address_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_service;

GRANT app_readonly TO app_reporting;
GRANT app_readonly TO app_service;
GRANT app_reporting TO app_owner;