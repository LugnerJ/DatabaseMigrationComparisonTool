DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS sales_orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;

CREATE ROLE application_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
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

CREATE TABLE application_settings (
    setting_key varchar(150) PRIMARY KEY,
    setting_value text NOT NULL,
    setting_description text,
    is_secret boolean NOT NULL DEFAULT false,
    created_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(80) NOT NULL UNIQUE,
    category_name varchar(180) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES product_categories (category_id)
);

CREATE TABLE addresses (
    address_id bigint PRIMARY KEY,
    address_line_1 varchar(250) NOT NULL,
    address_line_2 varchar(250),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code varchar(3) NOT NULL,
    latitude numeric(10,7),
    longitude numeric(10,7),
    created_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    customer_number varchar(50) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    phone_number varchar(50),
    billing_address_id bigint,
    shipping_address_id bigint,
    customer_status varchar(40) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id),
    CONSTRAINT customers_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(100) NOT NULL UNIQUE,
    product_name varchar(250) NOT NULL,
    product_description text,
    unit_price numeric(19,4) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    product_attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES product_categories (category_id),
    CONSTRAINT products_unit_price_positive
        CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_nonnegative
        CHECK (available_quantity >= 0),
    CONSTRAINT products_reorder_level_nonnegative
        CHECK (reorder_level >= 0)
);

CREATE TABLE sales_orders (
    order_id bigint PRIMARY KEY,
    order_number varchar(60) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_status varchar(50) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(19,4) NOT NULL DEFAULT 0,
    total_amount numeric(19,4) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    customer_notes text,
    internal_notes text,
    order_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    placed_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    CONSTRAINT sales_orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id),
    CONSTRAINT sales_orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id),
    CONSTRAINT sales_orders_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT sales_orders_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT sales_orders_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT sales_orders_shipping_nonnegative
        CHECK (shipping_amount >= 0),
    CONSTRAINT sales_orders_total_nonnegative
        CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_sequence integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL,
    item_description text,
    created_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT order_items_order_sequence_unique
        UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE payment_transactions (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(180) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(60) NOT NULL,
    payment_status varchar(50) NOT NULL DEFAULT 'initiated',
    authorized_amount numeric(19,4) NOT NULL DEFAULT 0,
    captured_amount numeric(19,4) NOT NULL DEFAULT 0,
    refunded_amount numeric(19,4) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    initiated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamp without time zone,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_orders (order_id),
    CONSTRAINT payment_authorized_nonnegative
        CHECK (authorized_amount >= 0),
    CONSTRAINT payment_captured_nonnegative
        CHECK (captured_amount >= 0),
    CONSTRAINT payment_refunded_nonnegative
        CHECK (refunded_amount >= 0)
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    tracking_number varchar(180) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(50) NOT NULL DEFAULT 'pending',
    shipped_at timestamp without time zone,
    delivered_at timestamp without time zone,
    shipment_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_orders (order_id),
    CONSTRAINT shipments_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
);

CREATE TABLE shipment_items (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    shipped_quantity integer NOT NULL,
    created_at timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id),
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES order_items (order_item_id),
    CONSTRAINT shipment_items_quantity_positive
        CHECK (shipped_quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    event_timestamp timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(180),
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180),
    request_identifier varchar(180),
    event_message text,
    old_values jsonb,
    new_values jsonb,
    event_context jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE INDEX product_categories_parent_idx
    ON product_categories (parent_category_id);

CREATE INDEX addresses_country_region_idx
    ON addresses (country_code, region);

CREATE INDEX customers_status_created_idx
    ON customers (customer_status, registered_at);

CREATE INDEX customers_last_name_first_name_idx
    ON customers (last_name, first_name);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active);

CREATE INDEX products_name_search_idx
    ON products (lower(product_name));

CREATE INDEX sales_orders_customer_status_idx
    ON sales_orders (customer_id, order_status);

CREATE INDEX sales_orders_placed_at_idx
    ON sales_orders (placed_at);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, payment_status);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_identifier);

CREATE INDEX audit_events_timestamp_idx
    ON audit_events (event_timestamp);

REVOKE ALL ON application_settings FROM PUBLIC;
REVOKE ALL ON product_categories FROM PUBLIC;
REVOKE ALL ON addresses FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON sales_orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON payment_transactions FROM PUBLIC;
REVOKE ALL ON shipments FROM PUBLIC;
REVOKE ALL ON shipment_items FROM PUBLIC;
REVOKE ALL ON audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON application_settings TO application_reader;
GRANT SELECT ON product_categories TO application_reader;
GRANT SELECT ON addresses TO application_reader;
GRANT SELECT ON customers TO application_reader;
GRANT SELECT ON products TO application_reader;
GRANT SELECT ON sales_orders TO application_reader;
GRANT SELECT ON order_items TO application_reader;
GRANT SELECT ON payment_transactions TO application_reader;
GRANT SELECT ON shipments TO application_reader;
GRANT SELECT ON shipment_items TO application_reader;
GRANT SELECT ON audit_events TO application_reader;

GRANT SELECT, INSERT, UPDATE ON application_settings TO application_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO application_writer;
GRANT SELECT, INSERT, UPDATE ON addresses TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO application_writer;
GRANT SELECT, INSERT, UPDATE ON products TO application_writer;
GRANT SELECT, INSERT, UPDATE ON sales_orders TO application_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO application_writer;
GRANT SELECT, INSERT, UPDATE ON shipments TO application_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO application_writer;
GRANT SELECT, INSERT ON audit_events TO application_writer;

GRANT application_reader TO application_user;
GRANT application_writer TO application_user;
GRANT application_reader TO reporting_user;

GRANT SELECT ON application_settings TO reporting_user;
GRANT SELECT ON product_categories TO reporting_user;
GRANT SELECT ON addresses TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON sales_orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON payment_transactions TO reporting_user;
GRANT SELECT ON shipments TO reporting_user;
GRANT SELECT ON shipment_items TO reporting_user;
GRANT SELECT ON audit_events TO reporting_user;

REVOKE INSERT, UPDATE, DELETE ON audit_events FROM application_reader;
REVOKE INSERT, UPDATE, DELETE ON audit_events FROM reporting_user;