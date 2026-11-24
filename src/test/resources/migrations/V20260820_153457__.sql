DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS shipment_items_id_seq;
DROP SEQUENCE IF EXISTS shipments_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS customer_orders_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS warehouses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_operator;
DROP ROLE IF EXISTS app_writer;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_modified_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_key UNIQUE (email),
    CONSTRAINT customers_status_check CHECK (account_status IN ('active', 'suspended', 'closed'))
);

CREATE SEQUENCE warehouses_id_seq
    AS bigint
    START WITH 100
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE TABLE warehouses (
    warehouse_id bigint NOT NULL DEFAULT nextval('warehouses_id_seq'),
    warehouse_code varchar(30) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT warehouses_pkey PRIMARY KEY (warehouse_id),
    CONSTRAINT warehouses_code_key UNIQUE (warehouse_code),
    CONSTRAINT warehouses_capacity_check CHECK (capacity_units >= 0)
);

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 5000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity bigint NOT NULL DEFAULT 0,
    reorder_threshold bigint NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    attributes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (sku),
    CONSTRAINT products_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_check CHECK (available_quantity >= 0),
    CONSTRAINT products_reorder_check CHECK (reorder_threshold >= 0)
);

CREATE SEQUENCE customer_orders_id_seq
    AS bigint
    START WITH 100000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE customer_orders (
    order_id bigint NOT NULL DEFAULT nextval('customer_orders_id_seq'),
    customer_id bigint NOT NULL,
    order_reference varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    billing_name varchar(240) NOT NULL,
    billing_address text NOT NULL,
    shipping_name varchar(240) NOT NULL,
    shipping_address text NOT NULL,
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz NOT NULL DEFAULT now(),
    fulfilled_at timestamptz,
    CONSTRAINT customer_orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT customer_orders_reference_key UNIQUE (order_reference),
    CONSTRAINT customer_orders_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_orders_status_check
        CHECK (order_status IN ('pending', 'paid', 'packed', 'shipped', 'cancelled', 'completed')),
    CONSTRAINT customer_orders_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        )
);

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 200000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity bigint NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_items_order_fkey
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey
        FOREIGN KEY (product_id) REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_items_price_check CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT order_items_total_check CHECK (line_total >= 0)
);

CREATE SEQUENCE shipments_id_seq
    AS bigint
    START WITH 300000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE shipments (
    shipment_id bigint NOT NULL DEFAULT nextval('shipments_id_seq'),
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(120),
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'queued',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_label text,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipments_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipments_tracking_key UNIQUE (tracking_number),
    CONSTRAINT shipments_order_fkey
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_warehouse_fkey
        FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_status_check
        CHECK (shipment_status IN ('queued', 'packed', 'in_transit', 'delivered', 'returned'))
);

CREATE SEQUENCE shipment_items_id_seq
    AS bigint
    START WITH 400000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE shipment_items (
    shipment_item_id bigint NOT NULL DEFAULT nextval('shipment_items_id_seq'),
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity bigint NOT NULL,
    picked_at timestamptz,
    packed_at timestamptz,
    CONSTRAINT shipment_items_pkey PRIMARY KEY (shipment_item_id),
    CONSTRAINT shipment_items_shipment_item_key UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_items_shipment_fkey
        FOREIGN KEY (shipment_id) REFERENCES shipments (shipment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fkey
        FOREIGN KEY (order_item_id) REFERENCES order_items (order_item_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipment_items_quantity_check CHECK (quantity > 0)
);

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 900000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 200;

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    event_time timestamptz NOT NULL DEFAULT now(),
    actor_name varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    request_identifier varchar(120),
    source_address varchar(120),
    event_details text,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id)
);

CREATE INDEX customers_last_modified_idx
    ON customers (last_modified_at);

CREATE INDEX products_active_sku_idx
    ON products (discontinued, sku);

CREATE INDEX customer_orders_customer_status_idx
    ON customer_orders (customer_id, order_status, placed_at);

CREATE INDEX customer_orders_placed_at_idx
    ON customer_orders (placed_at);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX shipments_warehouse_status_idx
    ON shipments (warehouse_id, shipment_status);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_id, event_time);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE customer_orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SEQUENCE customers_id_seq TO app_writer;
GRANT USAGE ON SEQUENCE warehouses_id_seq TO app_writer;
GRANT USAGE ON SEQUENCE products_id_seq TO app_writer;
GRANT USAGE ON SEQUENCE customer_orders_id_seq TO app_writer;
GRANT USAGE ON SEQUENCE order_items_id_seq TO app_writer;
GRANT USAGE ON SEQUENCE shipments_id_seq TO app_writer;
GRANT USAGE ON SEQUENCE shipment_items_id_seq TO app_writer;
GRANT USAGE ON SEQUENCE audit_events_id_seq TO app_operator;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO app_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO app_operator;
GRANT SELECT, INSERT ON TABLE audit_events TO app_operator;

GRANT SELECT ON TABLE customers TO app_reporting;
GRANT SELECT ON TABLE warehouses TO app_reporting;
GRANT SELECT ON TABLE products TO app_reporting;
GRANT SELECT ON TABLE customer_orders TO app_reporting;
GRANT SELECT ON TABLE order_items TO app_reporting;
GRANT SELECT ON TABLE shipments TO app_reporting;
GRANT SELECT ON TABLE shipment_items TO app_reporting;
GRANT SELECT ON TABLE audit_events TO app_reporting;

ALTER TABLE customers OWNER TO app_writer;
ALTER TABLE warehouses OWNER TO app_writer;
ALTER TABLE products OWNER TO app_writer;
ALTER TABLE customer_orders OWNER TO app_writer;
ALTER TABLE order_items OWNER TO app_writer;
ALTER TABLE shipments OWNER TO app_operator;
ALTER TABLE shipment_items OWNER TO app_operator;
ALTER TABLE audit_events OWNER TO app_operator;

ALTER SEQUENCE customers_id_seq OWNER TO app_writer;
ALTER SEQUENCE warehouses_id_seq OWNER TO app_writer;
ALTER SEQUENCE products_id_seq OWNER TO app_writer;
ALTER SEQUENCE customer_orders_id_seq OWNER TO app_writer;
ALTER SEQUENCE order_items_id_seq OWNER TO app_writer;
ALTER SEQUENCE shipments_id_seq OWNER TO app_operator;
ALTER SEQUENCE shipment_items_id_seq OWNER TO app_operator;
ALTER SEQUENCE audit_events_id_seq OWNER TO app_operator;