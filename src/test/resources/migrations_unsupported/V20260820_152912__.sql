DROP VIEW IF EXISTS customer_order_summary;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_event;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_line;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product_review;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS inventory_adjustment;
DROP TABLE IF EXISTS warehouse_stock;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS account_profile;
DROP ROLE IF EXISTS migration_owner;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS application_writer;

BEGIN;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 5;

CREATE ROLE application_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 20;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 20;

CREATE TABLE account_profile (
    account_id BIGSERIAL PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    account_name varchar(240) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    billing_email varchar(320),
    support_phone varchar(64),
    preferred_locale varchar(16) NOT NULL DEFAULT 'en-US',
    time_zone_name varchar(80) NOT NULL DEFAULT 'UTC',
    metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES account_profile(account_id),
    customer_number varchar(64) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    middle_name varchar(120),
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    customer_status varchar(32) NOT NULL DEFAULT 'prospect',
    loyalty_points integer NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    notes text
);

CREATE TABLE customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type varchar(32) NOT NULL DEFAULT 'shipping',
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(180) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    operating_start time NOT NULL DEFAULT '08:00:00',
    operating_end time NOT NULL DEFAULT '18:00:00',
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL DEFAULT 0.00,
    cost_price numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(12,3),
    active boolean NOT NULL DEFAULT true,
    launch_date date,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse_stock (
    warehouse_stock_id BIGSERIAL PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    reorder_quantity integer NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    last_received_at timestamptz,
    UNIQUE (warehouse_id, product_id)
);

CREATE TABLE inventory_adjustment (
    adjustment_id BIGSERIAL PRIMARY KEY,
    warehouse_stock_id bigint NOT NULL REFERENCES warehouse_stock(warehouse_stock_id),
    adjustment_quantity integer NOT NULL,
    adjustment_reason varchar(160) NOT NULL,
    reference_code varchar(120),
    performed_by varchar(180) NOT NULL,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    remarks text
);

CREATE TABLE sales_order (
    order_id BIGSERIAL PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES account_profile(account_id),
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    confirmed_at timestamptz,
    cancelled_at timestamptz,
    cancellation_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_line (
    order_line_id BIGSERIAL PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_order(order_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    warehouse_id bigint REFERENCES warehouse(warehouse_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    extended_amount numeric(14,2) NOT NULL,
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    UNIQUE (order_id, line_number)
);

CREATE TABLE shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_order(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(120),
    service_level varchar(80),
    shipment_status varchar(32) NOT NULL DEFAULT 'preparing',
    shipped_at timestamptz,
    estimated_delivery_at timestamptz,
    delivered_at timestamptz,
    recipient_name varchar(240) NOT NULL,
    recipient_address text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_event (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id),
    event_code varchar(48) NOT NULL,
    event_description text,
    event_location varchar(240),
    event_at timestamptz NOT NULL,
    recorded_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transaction (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_order(order_id),
    transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(48) NOT NULL,
    transaction_status varchar(32) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    authorized_at timestamptz,
    captured_at timestamptz,
    refunded_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_review (
    product_review_id BIGSERIAL PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES product(product_id),
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    order_id bigint REFERENCES sales_order(order_id),
    rating smallint NOT NULL,
    review_title varchar(240),
    review_body text,
    moderation_status varchar(32) NOT NULL DEFAULT 'pending',
    published_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (product_id, customer_id, order_id)
);

CREATE INDEX customer_account_status_idx
    ON customer (account_id, customer_status, registered_at DESC);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email_address));

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type, is_primary DESC);

CREATE INDEX product_category_active_idx
    ON product (category_name, active, product_name);

CREATE INDEX product_price_currency_idx
    ON product (currency_code, unit_price, active);

CREATE INDEX warehouse_stock_product_quantity_idx
    ON warehouse_stock (product_id, quantity_on_hand, quantity_reserved);

CREATE INDEX inventory_adjustment_stock_time_idx
    ON inventory_adjustment (warehouse_stock_id, occurred_at DESC);

CREATE INDEX sales_order_customer_status_idx
    ON sales_order (customer_id, order_status, created_at DESC);

CREATE INDEX sales_order_account_placed_idx
    ON sales_order (account_id, placed_at DESC NULLS LAST);

CREATE INDEX order_line_product_status_idx
    ON order_line (product_id, fulfillment_status);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status, created_at DESC);

CREATE INDEX shipment_event_shipment_time_idx
    ON shipment_event (shipment_id, event_at DESC);

CREATE INDEX payment_order_status_idx
    ON payment_transaction (order_id, transaction_status, created_at DESC);

CREATE INDEX product_review_product_moderation_idx
    ON product_review (product_id, moderation_status, created_at DESC);

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.customer_number,
    c.first_name || ' ' || c.last_name AS customer_display_name,
    c.email_address,
    c.customer_status,
    count(DISTINCT so.order_id) AS order_count,
    count(DISTINCT CASE
        WHEN so.order_status IN ('confirmed', 'processing', 'shipped', 'delivered')
        THEN so.order_id
        ELSE NULL
    END) AS completed_order_count,
    coalesce(
        sum(
            CASE
                WHEN so.order_status NOT IN ('cancelled', 'rejected')
                THEN so.total_amount
                ELSE 0.00
            END
        ),
        0.00
    ) AS lifetime_order_value,
    max(so.placed_at) AS most_recent_order_at,
    coalesce(
        max(so.placed_at) FILTER (WHERE so.order_status = 'delivered'),
        max(so.placed_at)
    ) AS most_recent_fulfilled_order_at,
    CASE
        WHEN count(DISTINCT so.order_id) = 0 THEN 'new'
        WHEN count(DISTINCT so.order_id) BETWEEN 1 AND 2 THEN 'developing'
        WHEN coalesce(
            sum(
                CASE
                    WHEN so.order_status NOT IN ('cancelled', 'rejected')
                    THEN so.total_amount
                    ELSE 0.00
                END
            ),
            0.00
        ) >= 5000.00 THEN 'premium'
        ELSE 'established'
    END AS relationship_segment
FROM customer AS c
LEFT JOIN sales_order AS so
    ON so.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email_address,
    c.customer_status;

COMMIT;

BEGIN;

GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_writer;

GRANT SELECT ON account_profile TO application_reader;
GRANT SELECT ON customer TO application_reader;
GRANT SELECT ON customer_address TO application_reader;
GRANT SELECT ON warehouse TO application_reader;
GRANT SELECT ON product TO application_reader;
GRANT SELECT ON warehouse_stock TO application_reader;
GRANT SELECT ON inventory_adjustment TO application_reader;
GRANT SELECT ON sales_order TO application_reader;
GRANT SELECT ON order_line TO application_reader;
GRANT SELECT ON shipment TO application_reader;
GRANT SELECT ON shipment_event TO application_reader;
GRANT SELECT ON payment_transaction TO application_reader;
GRANT SELECT ON product_review TO application_reader;
GRANT SELECT ON customer_order_summary TO application_reader;

GRANT SELECT ON account_profile TO application_writer;
GRANT SELECT ON customer TO application_writer;
GRANT SELECT ON customer_address TO application_writer;
GRANT SELECT ON warehouse TO application_writer;
GRANT SELECT ON product TO application_writer;
GRANT SELECT ON warehouse_stock TO application_writer;
GRANT SELECT ON inventory_adjustment TO application_writer;
GRANT SELECT ON sales_order TO application_writer;
GRANT SELECT ON order_line TO application_writer;
GRANT SELECT ON shipment TO application_writer;
GRANT SELECT ON shipment_event TO application_writer;
GRANT SELECT ON payment_transaction TO application_writer;
GRANT SELECT ON product_review TO application_writer;
GRANT SELECT ON customer_order_summary TO application_writer;

GRANT INSERT, UPDATE, DELETE ON account_profile TO application_writer;
GRANT INSERT, UPDATE, DELETE ON customer TO application_writer;
GRANT INSERT, UPDATE, DELETE ON customer_address TO application_writer;
GRANT INSERT, UPDATE, DELETE ON warehouse TO application_writer;
GRANT INSERT, UPDATE, DELETE ON product TO application_writer;
GRANT INSERT, UPDATE, DELETE ON warehouse_stock TO application_writer;
GRANT INSERT, UPDATE, DELETE ON inventory_adjustment TO application_writer;
GRANT INSERT, UPDATE, DELETE ON sales_order TO application_writer;
GRANT INSERT, UPDATE, DELETE ON order_line TO application_writer;
GRANT INSERT, UPDATE, DELETE ON shipment TO application_writer;
GRANT INSERT, UPDATE, DELETE ON shipment_event TO application_writer;
GRANT INSERT, UPDATE, DELETE ON payment_transaction TO application_writer;
GRANT INSERT, UPDATE, DELETE ON product_review TO application_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO application_reader;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_owner;

COMMIT;