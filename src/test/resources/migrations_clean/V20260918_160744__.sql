DROP VIEW IF EXISTS order_summary;
DROP VIEW IF EXISTS customer_account_overview;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP SEQUENCE IF EXISTS audit_log_id_seq;
DROP SEQUENCE IF EXISTS shipments_id_seq;
DROP SEQUENCE IF EXISTS payments_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS addresses_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_owner;

CREATE ROLE application_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE customers_id_seq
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

CREATE SEQUENCE addresses_id_seq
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

CREATE SEQUENCE payments_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE shipments_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_log_id_seq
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
    date_of_birth date,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_consent boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    metadata text,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_key UNIQUE (email),
    CONSTRAINT customers_status_check CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_points_check CHECK (loyalty_points >= 0),
    CONSTRAINT customers_currency_check CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes text,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (sku),
    CONSTRAINT products_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_check CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_inventory_check CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_check CHECK (reorder_threshold >= 0)
);

CREATE TABLE addresses (
    address_id bigint NOT NULL DEFAULT nextval('addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(24) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT addresses_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_check CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_check CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE orders (
    order_id bigint NOT NULL DEFAULT nextval('orders_id_seq'),
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(48) NOT NULL,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    placed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_number_key UNIQUE (order_number),
    CONSTRAINT orders_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fkey FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fkey FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_check CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT orders_currency_check CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_amounts_check CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
    )
);

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    product_snapshot text,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_items_order_fkey FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_items_price_check CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_check CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_check CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount)
);

CREATE TABLE payments (
    payment_id bigint NOT NULL DEFAULT nextval('payments_id_seq'),
    order_id bigint NOT NULL,
    payment_reference varchar(120) NOT NULL,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(24) NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT payments_pkey PRIMARY KEY (payment_id),
    CONSTRAINT payments_reference_key UNIQUE (payment_reference),
    CONSTRAINT payments_order_fkey FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payments_status_check CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_method_check CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payments_amount_check CHECK (amount > 0),
    CONSTRAINT payments_currency_check CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE shipments (
    shipment_id bigint NOT NULL DEFAULT nextval('shipments_id_seq'),
    order_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    carrier_name varchar(120),
    tracking_number varchar(160),
    shipment_status varchar(24) NOT NULL DEFAULT 'pending',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    estimated_delivery_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT shipments_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipments_order_key UNIQUE (order_id),
    CONSTRAINT shipments_tracking_key UNIQUE (tracking_number),
    CONSTRAINT shipments_order_fkey FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipments_address_fkey FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_status_check CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_check CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE audit_log (
    audit_log_id bigint NOT NULL DEFAULT nextval('audit_log_id_seq'),
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    action_name varchar(40) NOT NULL,
    actor_identifier varchar(160),
    change_summary text,
    source_application varchar(120),
    occurred_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT audit_log_pkey PRIMARY KEY (audit_log_id),
    CONSTRAINT audit_log_action_check CHECK (action_name IN ('create', 'update', 'delete', 'login', 'logout', 'export'))
);

CREATE INDEX customers_status_created_idx
    ON customers (account_status, created_at);

CREATE INDEX products_category_active_idx
    ON products (category_name, is_active);

CREATE INDEX addresses_customer_type_idx
    ON addresses (customer_id, address_type);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX payments_order_status_idx
    ON payments (order_id, payment_status);

CREATE INDEX shipments_status_updated_idx
    ON shipments (shipment_status, updated_at DESC);

CREATE INDEX audit_log_entity_idx
    ON audit_log (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    o.order_status,
    o.currency_code,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    count(oi.order_item_id) AS item_count,
    coalesce(sum(oi.quantity), 0) AS total_quantity,
    max(p.processed_at) AS latest_payment_at,
    s.shipment_status,
    o.created_at,
    o.updated_at
FROM orders AS o
JOIN customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
LEFT JOIN payments AS p
    ON p.order_id = o.order_id
LEFT JOIN shipments AS s
    ON s.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    o.order_status,
    o.currency_code,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    s.shipment_status,
    o.created_at,
    o.updated_at;

CREATE VIEW customer_account_overview AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.account_status,
    count(DISTINCT o.order_id) AS order_count,
    coalesce(sum(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0) AS lifetime_order_value,
    coalesce(sum(cast(oi.quantity AS bigint)), 0) AS lifetime_item_quantity,
    max(o.created_at) AS latest_order_at,
    count(DISTINCT a.address_id) AS address_count
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
LEFT JOIN addresses AS a
    ON a.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.account_status;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT ON order_summary TO reporting_user;
GRANT SELECT ON customer_account_overview TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO application_user;
GRANT SELECT, INSERT ON audit_log TO application_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO application_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO application_owner;
REVOKE INSERT, UPDATE, DELETE ON order_summary FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON customer_account_overview FROM reporting_user;
REVOKE TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA public FROM reporting_user;
REVOKE TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA public FROM application_user;
REVOKE CREATE ON SCHEMA public FROM reporting_user;
REVOKE CREATE ON SCHEMA public FROM application_user;