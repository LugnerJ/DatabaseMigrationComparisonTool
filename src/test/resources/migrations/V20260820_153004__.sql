DROP VIEW IF EXISTS reporting_order_summary;
DROP VIEW IF EXISTS customer_activity_summary;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS application_setting;

DROP SEQUENCE IF EXISTS audit_event_id_seq;
DROP SEQUENCE IF EXISTS payment_transaction_id_seq;
DROP SEQUENCE IF EXISTS shipment_id_seq;
DROP SEQUENCE IF EXISTS order_item_id_seq;
DROP SEQUENCE IF EXISTS sales_order_id_seq;
DROP SEQUENCE IF EXISTS product_id_seq;
DROP SEQUENCE IF EXISTS customer_address_id_seq;
DROP SEQUENCE IF EXISTS customer_account_id_seq;
DROP SEQUENCE IF EXISTS application_setting_id_seq;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_service;

CREATE ROLE migration_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE SEQUENCE application_setting_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE application_setting
(
    id bigint NOT NULL DEFAULT nextval('application_setting_id_seq'),
    setting_key varchar(160) NOT NULL,
    setting_value text NOT NULL,
    value_format varchar(40) NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    environment_name varchar(80) NOT NULL DEFAULT 'production',
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT application_setting_pkey PRIMARY KEY (id),
    CONSTRAINT application_setting_key_environment_uq UNIQUE (setting_key, environment_name)
);

CREATE SEQUENCE customer_account_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE customer_account
(
    id bigint NOT NULL DEFAULT nextval('customer_account_id_seq'),
    external_reference varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    display_name varchar(240) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    preferred_currency varchar(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    verified_at timestamptz,
    last_login_at timestamptz,
    metadata_text text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_account_pkey PRIMARY KEY (id),
    CONSTRAINT customer_account_external_reference_uq UNIQUE (external_reference),
    CONSTRAINT customer_account_email_uq UNIQUE (email_address)
);

CREATE SEQUENCE customer_address_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE customer_address
(
    id bigint NOT NULL DEFAULT nextval('customer_address_id_seq'),
    customer_id bigint NOT NULL,
    address_label varchar(80) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    locality varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_default_shipping boolean NOT NULL DEFAULT false,
    is_default_billing boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_address_pkey PRIMARY KEY (id),
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer_account(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE SEQUENCE product_id_seq
    AS bigint
    START WITH 10000
    INCREMENT BY 1
    MINVALUE 10000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE product
(
    id bigint NOT NULL DEFAULT nextval('product_id_seq'),
    stock_keeping_unit varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(19,4) NOT NULL DEFAULT 0,
    tax_code varchar(40),
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    product_status varchar(32) NOT NULL DEFAULT 'available',
    attributes_text text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT product_pkey PRIMARY KEY (id),
    CONSTRAINT product_sku_uq UNIQUE (stock_keeping_unit)
);

CREATE SEQUENCE sales_order_id_seq
    AS bigint
    START WITH 50000
    INCREMENT BY 1
    MINVALUE 50000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE sales_order
(
    id bigint NOT NULL DEFAULT nextval('sales_order_id_seq'),
    customer_id bigint NOT NULL,
    shipping_address_id bigint,
    billing_address_id bigint,
    order_number varchar(64) NOT NULL,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(19,4) NOT NULL DEFAULT 0,
    total_amount numeric(19,4) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT sales_order_pkey PRIMARY KEY (id),
    CONSTRAINT sales_order_number_uq UNIQUE (order_number),
    CONSTRAINT sales_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer_account(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_address(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_address(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE SEQUENCE order_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE order_item
(
    id bigint NOT NULL DEFAULT nextval('order_item_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity integer NOT NULL DEFAULT 1,
    unit_price numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL DEFAULT 0,
    item_description varchar(500) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_item_pkey PRIMARY KEY (id),
    CONSTRAINT order_item_order_line_uq UNIQUE (order_id, line_number),
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE SEQUENCE shipment_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE shipment
(
    id bigint NOT NULL DEFAULT nextval('shipment_id_seq'),
    order_id bigint NOT NULL,
    tracking_number varchar(160),
    carrier_name varchar(120),
    shipment_status varchar(40) NOT NULL DEFAULT 'label_pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    shipping_cost numeric(19,4) NOT NULL DEFAULT 0,
    package_count integer NOT NULL DEFAULT 1,
    instructions text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipment_pkey PRIMARY KEY (id),
    CONSTRAINT shipment_order_tracking_uq UNIQUE (order_id, tracking_number),
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE SEQUENCE payment_transaction_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE payment_transaction
(
    id bigint NOT NULL DEFAULT nextval('payment_transaction_id_seq'),
    order_id bigint NOT NULL,
    provider_name varchar(80) NOT NULL,
    provider_transaction_reference varchar(240) NOT NULL,
    transaction_type varchar(40) NOT NULL,
    transaction_status varchar(40) NOT NULL DEFAULT 'pending',
    amount numeric(19,4) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    failure_code varchar(100),
    failure_message text,
    provider_payload_text text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT payment_transaction_pkey PRIMARY KEY (id),
    CONSTRAINT payment_transaction_provider_reference_uq
        UNIQUE (provider_name, provider_transaction_reference),
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE SEQUENCE audit_event_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 200;

CREATE TABLE audit_event
(
    id bigint NOT NULL DEFAULT nextval('audit_event_id_seq'),
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    event_name varchar(160) NOT NULL,
    actor_identifier varchar(240),
    request_identifier varchar(240),
    source_ip_text varchar(80),
    event_payload_text text,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT audit_event_pkey PRIMARY KEY (id)
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, created_at DESC);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, is_default_shipping, is_default_billing);

CREATE INDEX product_category_status_idx
    ON product (category_name, product_status, product_name);

CREATE INDEX sales_order_customer_created_idx
    ON sales_order (customer_id, created_at DESC);

CREATE INDEX sales_order_status_placed_idx
    ON sales_order (order_status, placed_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, created_at DESC);

CREATE INDEX shipment_status_delivery_idx
    ON shipment (shipment_status, estimated_delivery_at);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, transaction_status, created_at DESC);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_id, occurred_at DESC);

CREATE VIEW customer_activity_summary AS
SELECT
    c.id AS customer_id,
    c.external_reference,
    c.email_address,
    c.display_name,
    c.account_status,
    c.created_at AS customer_created_at,
    count(DISTINCT o.id) AS order_count,
    COALESCE(sum(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0::numeric) AS lifetime_order_value,
    max(o.created_at) AS latest_order_at,
    count(DISTINCT p.id) AS payment_event_count,
    max(p.created_at) AS latest_payment_event_at
FROM customer_account AS c
LEFT JOIN sales_order AS o
    ON o.customer_id = c.id
LEFT JOIN payment_transaction AS p
    ON p.order_id = o.id
GROUP BY
    c.id,
    c.external_reference,
    c.email_address,
    c.display_name,
    c.account_status,
    c.created_at;

CREATE VIEW reporting_order_summary AS
SELECT
    o.id AS order_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.created_at,
    o.placed_at,
    c.id AS customer_id,
    c.external_reference AS customer_reference,
    c.email_address,
    c.display_name,
    count(oi.id) AS item_line_count,
    COALESCE(sum(oi.quantity), 0::bigint) AS item_quantity,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    COALESCE(sum(pt.amount) FILTER (WHERE pt.transaction_status = 'succeeded'), 0::numeric) AS captured_amount,
    COALESCE(string_agg(DISTINCT s.carrier_name, ', ' ORDER BY s.carrier_name), '') AS carriers,
    max(s.delivered_at) AS latest_delivery_at
FROM sales_order AS o
JOIN customer_account AS c
    ON c.id = o.customer_id
LEFT JOIN order_item AS oi
    ON oi.order_id = o.id
LEFT JOIN payment_transaction AS pt
    ON pt.order_id = o.id
LEFT JOIN shipment AS s
    ON s.order_id = o.id
GROUP BY
    o.id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.created_at,
    o.placed_at,
    c.id,
    c.external_reference,
    c.email_address,
    c.display_name,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount;

REVOKE ALL ON TABLE application_setting FROM PUBLIC;
REVOKE ALL ON TABLE customer_account FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE sales_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;
REVOKE ALL ON TABLE customer_activity_summary FROM PUBLIC;
REVOKE ALL ON TABLE reporting_order_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_service;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_setting TO migration_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_account TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_address TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE sales_order TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_item TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transaction TO application_writer;
GRANT INSERT ON TABLE audit_event TO application_writer;

GRANT SELECT ON TABLE customer_activity_summary TO reporting_reader;
GRANT SELECT ON TABLE reporting_order_summary TO reporting_reader;
GRANT SELECT ON TABLE product TO reporting_reader;
GRANT SELECT ON TABLE sales_order TO reporting_reader;
GRANT SELECT ON TABLE order_item TO reporting_reader;
GRANT SELECT ON TABLE shipment TO reporting_reader;
GRANT SELECT ON TABLE payment_transaction TO reporting_reader;

GRANT USAGE, SELECT ON SEQUENCE application_setting_id_seq TO migration_service;
GRANT USAGE, SELECT ON SEQUENCE customer_account_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_address_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE product_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE sales_order_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE order_item_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_event_id_seq TO application_writer;

ALTER SEQUENCE application_setting_id_seq OWNED BY application_setting.id;
ALTER SEQUENCE customer_account_id_seq OWNED BY customer_account.id;
ALTER SEQUENCE customer_address_id_seq OWNED BY customer_address.id;
ALTER SEQUENCE product_id_seq OWNED BY product.id;
ALTER SEQUENCE sales_order_id_seq OWNED BY sales_order.id;
ALTER SEQUENCE order_item_id_seq OWNED BY order_item.id;
ALTER SEQUENCE shipment_id_seq OWNED BY shipment.id;
ALTER SEQUENCE payment_transaction_id_seq OWNED BY payment_transaction.id;
ALTER SEQUENCE audit_event_id_seq OWNED BY audit_event.id;

GRANT application_writer TO migration_service;
GRANT reporting_reader TO application_writer;