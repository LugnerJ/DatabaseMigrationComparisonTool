DROP ROLE IF EXISTS migration_user;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS analytics_role;

DROP INDEX IF EXISTS idx_audit_events_actor_created;
DROP INDEX IF EXISTS idx_audit_events_entity;
DROP INDEX IF EXISTS idx_order_items_order_product;
DROP INDEX IF EXISTS idx_orders_customer_status;
DROP INDEX IF EXISTS idx_products_category_active;
DROP INDEX IF EXISTS idx_customers_email;
DROP INDEX IF EXISTS idx_customer_addresses_customer;
DROP INDEX IF EXISTS idx_order_status_history_order_changed;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS order_status_history;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;

DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS order_status_history_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS categories_id_seq;
DROP SEQUENCE IF EXISTS customer_addresses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;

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

CREATE SEQUENCE categories_id_seq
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

CREATE SEQUENCE order_status_history_id_seq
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

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    external_reference varchar(80) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    phone_number varchar(40),
    preferred_language varchar(12) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata json,
    PRIMARY KEY (customer_id),
    UNIQUE (external_reference),
    UNIQUE (email)
);

CREATE TABLE customer_addresses (
    address_id bigint NOT NULL DEFAULT nextval('customer_addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (address_id),
    UNIQUE (customer_id, address_type, address_line_one, postal_code),
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE categories (
    category_id bigint NOT NULL DEFAULT nextval('categories_id_seq'),
    parent_category_id bigint,
    category_code varchar(80) NOT NULL,
    category_name varchar(180) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (category_id),
    UNIQUE (category_code),
    UNIQUE (parent_category_id, category_name),
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    category_id bigint NOT NULL,
    sku varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    launched_at timestamptz,
    discontinued_at timestamptz,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id),
    UNIQUE (sku),
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE orders (
    order_id bigint NOT NULL DEFAULT nextval('orders_id_seq'),
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,4) NOT NULL DEFAULT 0,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_id),
    UNIQUE (order_number),
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    FOREIGN KEY (billing_address_id) REFERENCES customer_addresses (address_id),
    FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses (address_id)
);

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_position integer NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    sku_snapshot varchar(100) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    line_discount numeric(18,4) NOT NULL DEFAULT 0,
    line_tax numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_item_id),
    UNIQUE (order_id, item_position),
    FOREIGN KEY (order_id) REFERENCES orders (order_id),
    FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE order_status_history (
    status_history_id bigint NOT NULL DEFAULT nextval('order_status_history_id_seq'),
    order_id bigint NOT NULL,
    previous_status varchar(30),
    new_status varchar(30) NOT NULL,
    changed_by varchar(160) NOT NULL,
    change_reason text,
    changed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (status_history_id),
    FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    actor_identifier varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_identifier varchar(160),
    request_identifier varchar(160),
    source_ip_address varchar(80),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (audit_event_id)
);

CREATE INDEX idx_customers_email
    ON customers (lower(email));

CREATE INDEX idx_customer_addresses_customer
    ON customer_addresses (customer_id, is_default);

CREATE INDEX idx_products_category_active
    ON products (category_id, is_active, product_name);

CREATE INDEX idx_orders_customer_status
    ON orders (customer_id, order_status, created_at DESC);

CREATE INDEX idx_order_items_order_product
    ON order_items (order_id, product_id);

CREATE INDEX idx_order_status_history_order_changed
    ON order_status_history (order_id, changed_at DESC);

CREATE INDEX idx_audit_events_actor_created
    ON audit_events (actor_identifier, occurred_at DESC);

CREATE INDEX idx_audit_events_entity
    ON audit_events (entity_type, entity_identifier, occurred_at DESC);

CREATE ROLE analytics_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_reader TO app_writer;
GRANT app_reader TO reporting_user;
GRANT analytics_role TO reporting_user;

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE order_status_history FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_addresses TO app_reader;
GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE order_status_history TO app_reader;
GRANT SELECT ON TABLE audit_events TO analytics_role;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT ON TABLE order_status_history TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE customer_addresses TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE order_status_history TO reporting_user;
GRANT SELECT ON TABLE audit_events TO reporting_user;

GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE categories_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_status_history_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO migration_user;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_id_seq TO migration_user;
GRANT USAGE, SELECT ON SEQUENCE categories_id_seq TO migration_user;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO migration_user;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO migration_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO migration_user;
GRANT USAGE, SELECT ON SEQUENCE order_status_history_id_seq TO migration_user;
GRANT USAGE, SELECT ON SEQUENCE audit_events_id_seq TO migration_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_addresses TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_status_history TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_events TO migration_user;