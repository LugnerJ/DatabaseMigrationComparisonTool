DROP VIEW IF EXISTS order_items;
DROP TABLE IF EXISTS order_items;
DROP VIEW IF EXISTS orders;
DROP TABLE IF EXISTS orders;
DROP VIEW IF EXISTS payments;
DROP TABLE IF EXISTS payments;
DROP VIEW IF EXISTS product_reviews;
DROP TABLE IF EXISTS product_reviews;
DROP VIEW IF EXISTS products;
DROP TABLE IF EXISTS products;
DROP VIEW IF EXISTS categories;
DROP TABLE IF EXISTS categories;
DROP VIEW IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customer_addresses;
DROP VIEW IF EXISTS customers;
DROP TABLE IF EXISTS customers;
DROP VIEW IF EXISTS audit_events;
DROP TABLE IF EXISTS audit_events;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS payments_id_seq;
DROP SEQUENCE IF EXISTS product_reviews_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS categories_id_seq;
DROP SEQUENCE IF EXISTS customer_addresses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP ROLE IF EXISTS commerce_app;
DROP ROLE IF EXISTS commerce_readonly;
DROP ROLE IF EXISTS commerce_admin;

CREATE ROLE commerce_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE commerce_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE commerce_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customer_addresses_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE categories_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE product_reviews_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE orders_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE payments_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE audit_events (
    id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    event_type varchar(120) NOT NULL,
    actor_username varchar(160),
    entity_name varchar(120),
    entity_id varchar(160),
    request_id varchar(120),
    event_payload json,
    source_ip varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT audit_events_event_type_length CHECK (length(trim(event_type)) > 0)
);

CREATE TABLE customers (
    id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    external_reference uuid NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    phone_number varchar(40),
    status varchar(24) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    metadata json,
    PRIMARY KEY (id),
    CONSTRAINT customers_external_reference_unique UNIQUE (external_reference),
    CONSTRAINT customers_email_unique UNIQUE (email),
    CONSTRAINT customers_status_valid CHECK (status IN ('active', 'inactive', 'blocked', 'pending')),
    CONSTRAINT customers_name_valid CHECK (length(trim(first_name)) > 0 AND length(trim(last_name)) > 0)
);

CREATE TABLE customer_addresses (
    id bigint NOT NULL DEFAULT nextval('customer_addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(24) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT customer_addresses_customer_fk FOREIGN KEY (customer_id) REFERENCES customers(id),
    CONSTRAINT customer_addresses_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_valid CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE categories (
    id bigint NOT NULL DEFAULT nextval('categories_id_seq'),
    parent_category_id bigint,
    category_name varchar(180) NOT NULL,
    category_slug varchar(220) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT categories_parent_fk FOREIGN KEY (parent_category_id) REFERENCES categories(id),
    CONSTRAINT categories_name_unique UNIQUE (category_name),
    CONSTRAINT categories_slug_unique UNIQUE (category_slug),
    CONSTRAINT categories_display_order_valid CHECK (display_order >= 0)
);

CREATE TABLE products (
    id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_slug varchar(260) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT products_category_fk FOREIGN KEY (category_id) REFERENCES categories(id),
    CONSTRAINT products_sku_unique UNIQUE (sku),
    CONSTRAINT products_slug_unique UNIQUE (product_slug),
    CONSTRAINT products_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_valid CHECK (inventory_quantity >= 0 AND reorder_threshold >= 0),
    CONSTRAINT products_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE product_reviews (
    id bigint NOT NULL DEFAULT nextval('product_reviews_id_seq'),
    product_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    rating smallint NOT NULL,
    review_title varchar(240),
    review_body text,
    moderation_status varchar(24) NOT NULL DEFAULT 'pending',
    published_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT product_reviews_product_fk FOREIGN KEY (product_id) REFERENCES products(id),
    CONSTRAINT product_reviews_customer_fk FOREIGN KEY (customer_id) REFERENCES customers(id),
    CONSTRAINT product_reviews_rating_valid CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_status_valid CHECK (moderation_status IN ('pending', 'approved', 'rejected')),
    CONSTRAINT product_reviews_customer_product_unique UNIQUE (product_id, customer_id)
);

CREATE TABLE orders (
    id bigint NOT NULL DEFAULT nextval('orders_id_seq'),
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(48) NOT NULL,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_status varchar(32) NOT NULL DEFAULT 'unpaid',
    subtotal_amount numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    customer_note text,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    PRIMARY KEY (id),
    CONSTRAINT orders_customer_fk FOREIGN KEY (customer_id) REFERENCES customers(id),
    CONSTRAINT orders_billing_address_fk FOREIGN KEY (billing_address_id) REFERENCES customer_addresses(id),
    CONSTRAINT orders_shipping_address_fk FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses(id),
    CONSTRAINT orders_number_unique UNIQUE (order_number),
    CONSTRAINT orders_status_valid CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT orders_payment_status_valid CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'partially_refunded', 'refunded', 'failed')),
    CONSTRAINT orders_amounts_valid CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND shipping_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0),
    CONSTRAINT orders_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_items (
    id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT order_items_order_fk FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT order_items_product_fk FOREIGN KEY (product_id) REFERENCES products(id),
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_price_valid CHECK (unit_price >= 0 AND line_discount >= 0 AND line_total >= 0),
    CONSTRAINT order_items_order_product_unique UNIQUE (order_id, product_id)
);

CREATE TABLE payments (
    id bigint NOT NULL DEFAULT nextval('payments_id_seq'),
    order_id bigint NOT NULL,
    payment_reference varchar(180) NOT NULL,
    provider_name varchar(80) NOT NULL,
    payment_method varchar(40) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    payment_status varchar(32) NOT NULL DEFAULT 'initiated',
    provider_response json,
    initiated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamptz,
    PRIMARY KEY (id),
    CONSTRAINT payments_order_fk FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT payments_reference_unique UNIQUE (payment_reference),
    CONSTRAINT payments_amount_valid CHECK (amount > 0),
    CONSTRAINT payments_status_valid CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_id, occurred_at DESC);

CREATE INDEX customers_status_idx
    ON customers (status, registered_at DESC);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses (customer_id, address_type, is_default);

CREATE INDEX categories_parent_idx
    ON categories (parent_category_id, display_order);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active, product_name);

CREATE INDEX products_inventory_idx
    ON products (inventory_quantity, reorder_threshold);

CREATE INDEX product_reviews_product_status_idx
    ON product_reviews (product_id, moderation_status, created_at DESC);

CREATE INDEX orders_customer_status_idx
    ON orders (customer_id, order_status, placed_at DESC);

CREATE INDEX orders_payment_status_idx
    ON orders (payment_status, order_status, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id, created_at DESC);

CREATE INDEX payments_order_status_idx
    ON payments (order_id, payment_status, initiated_at DESC);

GRANT USAGE ON SCHEMA public TO commerce_admin;
GRANT USAGE ON SCHEMA public TO commerce_app;
GRANT USAGE ON SCHEMA public TO commerce_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO commerce_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO commerce_admin;

GRANT SELECT, INSERT, UPDATE ON audit_events TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON customers TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON categories TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON products TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON product_reviews TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON orders TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON order_items TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON payments TO commerce_app;

GRANT USAGE, SELECT ON audit_events_id_seq TO commerce_app;
GRANT USAGE, SELECT ON customers_id_seq TO commerce_app;
GRANT USAGE, SELECT ON customer_addresses_id_seq TO commerce_app;
GRANT USAGE, SELECT ON categories_id_seq TO commerce_app;
GRANT USAGE, SELECT ON products_id_seq TO commerce_app;
GRANT USAGE, SELECT ON product_reviews_id_seq TO commerce_app;
GRANT USAGE, SELECT ON orders_id_seq TO commerce_app;
GRANT USAGE, SELECT ON order_items_id_seq TO commerce_app;
GRANT USAGE, SELECT ON payments_id_seq TO commerce_app;

GRANT SELECT ON audit_events TO commerce_readonly;
GRANT SELECT ON customers TO commerce_readonly;
GRANT SELECT ON customer_addresses TO commerce_readonly;
GRANT SELECT ON categories TO commerce_readonly;
GRANT SELECT ON products TO commerce_readonly;
GRANT SELECT ON product_reviews TO commerce_readonly;
GRANT SELECT ON orders TO commerce_readonly;
GRANT SELECT ON order_items TO commerce_readonly;
GRANT SELECT ON payments TO commerce_readonly;

REVOKE ALL ON SCHEMA public FROM commerce_readonly;
GRANT USAGE ON SCHEMA public TO commerce_readonly;