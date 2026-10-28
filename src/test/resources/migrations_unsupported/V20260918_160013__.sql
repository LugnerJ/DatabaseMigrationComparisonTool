DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_settings;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE app_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE USER reporting_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE app_settings (
    setting_key varchar(120) PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    phone_number varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    status varchar(20) NOT NULL DEFAULT 'active',
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_check
        CHECK (status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customers_currency_check
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_check
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_check
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE categories (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint
        REFERENCES categories(category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    category_code varchar(60) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_display_order_check
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    category_id bigint
        REFERENCES categories(category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14, 2) NOT NULL,
    cost_price numeric(14, 2),
    available_quantity integer NOT NULL DEFAULT 0,
    reserved_quantity integer NOT NULL DEFAULT 0,
    weight_grams numeric(12, 3),
    attributes json,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_check
        CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_available_quantity_check
        CHECK (available_quantity >= 0),
    CONSTRAINT products_reserved_quantity_check
        CHECK (reserved_quantity >= 0),
    CONSTRAINT products_weight_check
        CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE product_tags (
    product_id bigint NOT NULL
        REFERENCES products(product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    tag_name varchar(80) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_name),
    CONSTRAINT product_tags_name_check
        CHECK (length(trim(tag_name)) > 0)
);

CREATE TABLE orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    billing_address_id bigint
        REFERENCES customer_addresses(address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    shipping_address_id bigint
        REFERENCES customer_addresses(address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    order_number varchar(40) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14, 2) NOT NULL DEFAULT 0,
    discount_amount numeric(14, 2) NOT NULL DEFAULT 0,
    tax_amount numeric(14, 2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14, 2) NOT NULL DEFAULT 0,
    total_amount numeric(14, 2) NOT NULL DEFAULT 0,
    customer_note text,
    internal_note text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_check
        CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_status_check
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded')),
    CONSTRAINT orders_fulfillment_status_check
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled')),
    CONSTRAINT orders_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_subtotal_check
        CHECK (subtotal_amount >= 0),
    CONSTRAINT orders_discount_check
        CHECK (discount_amount >= 0),
    CONSTRAINT orders_tax_check
        CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_check
        CHECK (shipping_amount >= 0),
    CONSTRAINT orders_total_check
        CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    product_id bigint NOT NULL
        REFERENCES products(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14, 2) NOT NULL,
    discount_amount numeric(14, 2) NOT NULL DEFAULT 0,
    tax_amount numeric(14, 2) NOT NULL DEFAULT 0,
    line_total numeric(14, 2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_check
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_check
        CHECK (line_total >= 0),
    CONSTRAINT order_items_product_order_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES orders(order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_address_snapshot json NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_check
        CHECK (shipment_status IN ('pending', 'processing', 'shipped', 'delivered', 'returned'))
);

CREATE TABLE shipment_items (
    shipment_id bigint NOT NULL
        REFERENCES shipments(shipment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    order_item_id bigint NOT NULL
        REFERENCES order_items(order_item_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_items_quantity_check
        CHECK (quantity > 0)
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    actor_identifier varchar(160),
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(160),
    event_payload json,
    source_ip_address varchar(45),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_type_check
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_entity_check
        CHECK (length(trim(entity_type)) > 0)
);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses (customer_id, address_type);

CREATE INDEX categories_parent_idx
    ON categories (parent_category_id);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active);

CREATE INDEX products_name_search_idx
    ON products (lower(product_name));

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_identifier, occurred_at DESC);

REVOKE ALL ON TABLE app_settings FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_tags FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE product_tags TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_addresses TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE shipment_items TO app_reader;
GRANT SELECT ON TABLE app_settings TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_tags TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_events TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE app_settings TO app_writer;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE customer_addresses TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE product_tags TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE shipments TO reporting_user;
GRANT SELECT ON TABLE shipment_items TO reporting_user;
GRANT SELECT ON TABLE audit_events TO reporting_user;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_events FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_events FROM reporting_user;
REVOKE UPDATE, DELETE ON TABLE products FROM app_reader;
REVOKE UPDATE, DELETE ON TABLE orders FROM reporting_user;
REVOKE UPDATE, DELETE ON TABLE customers FROM reporting_user;