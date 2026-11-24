DROP VIEW IF EXISTS reporting_order_summary;
DROP VIEW IF EXISTS reporting_customer_activity;
DROP VIEW IF EXISTS reporting_product_performance;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS app_setting;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE app_setting (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(150) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customer_status_values
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customer_name_not_blank
        CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0),
    CONSTRAINT customer_email_not_blank
        CHECK (length(btrim(email)) > 3)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id) ON DELETE CASCADE,
    address_type varchar(20) NOT NULL DEFAULT 'shipping',
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_values
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_code
        CHECK (country_code = upper(country_code) AND length(country_code) = 2)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_level_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT product_currency_code_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3)
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    order_number varchar(40) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    billing_address_id bigint REFERENCES customer_address(address_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_status_values
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT customer_order_payment_status_values
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT customer_order_fulfillment_status_values
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT customer_order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_total_consistency
        CHECK (
            total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_line_total_consistency
        CHECK (
            line_total = (quantity * unit_price) - discount_amount + tax_amount
        ),
    CONSTRAINT order_item_product_once_per_order
        UNIQUE (order_id, product_id)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id) ON DELETE CASCADE,
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_values
        CHECK (shipment_status IN ('pending', 'ready', 'shipped', 'delivered', 'returned', 'lost')),
    CONSTRAINT shipment_shipping_cost_nonnegative
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_delivery_order
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id) ON DELETE CASCADE,
    provider_name varchar(80) NOT NULL,
    provider_transaction_reference varchar(180) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    failure_reason text,
    metadata text,
    CONSTRAINT payment_transaction_type_values
        CHECK (transaction_type IN ('authorization', 'capture', 'sale', 'refund', 'void')),
    CONSTRAINT payment_transaction_status_values
        CHECK (transaction_status IN ('pending', 'succeeded', 'failed', 'cancelled')),
    CONSTRAINT payment_transaction_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_code_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3),
    CONSTRAINT payment_transaction_provider_reference_unique
        UNIQUE (provider_name, provider_transaction_reference)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_id bigint,
    event_type varchar(80) NOT NULL,
    actor_identifier varchar(240) NOT NULL,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_address varchar(64),
    correlation_identifier varchar(160),
    CONSTRAINT audit_event_entity_name_not_blank
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_event_event_type_not_blank
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_actor_not_blank
        CHECK (length(btrim(actor_identifier)) > 0)
);

CREATE INDEX customer_status_idx
    ON customer (status);

CREATE INDEX customer_registered_at_idx
    ON customer (registered_at DESC);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type, is_default);

CREATE INDEX product_active_name_idx
    ON product (is_active, product_name);

CREATE INDEX product_inventory_reorder_idx
    ON product (inventory_quantity, reorder_level);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_status_created_idx
    ON customer_order (order_status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_transaction_order_processed_idx
    ON payment_transaction (order_id, processed_at DESC);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_id, occurred_at DESC);

CREATE VIEW reporting_customer_activity AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.status,
    count(DISTINCT co.order_id) AS order_count,
    coalesce(sum(co.total_amount), 0::numeric) AS lifetime_order_value,
    max(co.created_at) AS most_recent_order_at,
    count(DISTINCT CASE WHEN co.order_status = 'completed' THEN co.order_id END) AS completed_order_count,
    count(DISTINCT CASE WHEN co.order_status = 'cancelled' THEN co.order_id END) AS cancelled_order_count
FROM customer AS c
LEFT JOIN customer_order AS co
    ON co.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.status;

CREATE VIEW reporting_order_summary AS
SELECT
    co.order_id,
    co.order_number,
    co.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    co.order_status,
    co.payment_status,
    co.fulfillment_status,
    co.subtotal_amount,
    co.discount_amount,
    co.tax_amount,
    co.shipping_amount,
    co.total_amount,
    count(oi.order_item_id) AS distinct_line_count,
    coalesce(sum(oi.quantity), 0) AS total_units,
    co.created_at,
    co.placed_at
FROM customer_order AS co
JOIN customer AS c
    ON c.customer_id = co.customer_id
LEFT JOIN order_item AS oi
    ON oi.order_id = co.order_id
GROUP BY
    co.order_id,
    co.order_number,
    co.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    co.order_status,
    co.payment_status,
    co.fulfillment_status,
    co.subtotal_amount,
    co.discount_amount,
    co.tax_amount,
    co.shipping_amount,
    co.total_amount,
    co.created_at,
    co.placed_at;

CREATE VIEW reporting_product_performance AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.is_active,
    p.inventory_quantity,
    p.reorder_level,
    count(DISTINCT oi.order_id) AS order_count,
    coalesce(sum(oi.quantity), 0) AS units_sold,
    coalesce(sum(oi.line_total), 0::numeric) AS gross_sales,
    coalesce(avg(oi.unit_price), 0::numeric) AS average_selling_price,
    max(co.created_at) AS most_recent_order_at
FROM product AS p
LEFT JOIN order_item AS oi
    ON oi.product_id = p.product_id
LEFT JOIN customer_order AS co
    ON co.order_id = oi.order_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    p.is_active,
    p.inventory_quantity,
    p.reorder_level;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE app_setting TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_address TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_order TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_item TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipment TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transaction TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_event TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transaction TO app_writer;
GRANT INSERT ON TABLE audit_event TO app_writer;

GRANT SELECT ON TABLE app_setting TO app_readonly;
GRANT SELECT ON TABLE customer TO app_readonly;
GRANT SELECT ON TABLE customer_address TO app_readonly;
GRANT SELECT ON TABLE product TO app_readonly;
GRANT SELECT ON TABLE customer_order TO app_readonly;
GRANT SELECT ON TABLE order_item TO app_readonly;
GRANT SELECT ON TABLE shipment TO app_readonly;
GRANT SELECT ON TABLE payment_transaction TO app_readonly;
GRANT SELECT ON TABLE audit_event TO app_readonly;

GRANT SELECT ON reporting_customer_activity TO app_writer;
GRANT SELECT ON reporting_order_summary TO app_writer;
GRANT SELECT ON reporting_product_performance TO app_writer;
GRANT SELECT ON reporting_customer_activity TO app_readonly;
GRANT SELECT ON reporting_order_summary TO app_readonly;
GRANT SELECT ON reporting_product_performance TO app_readonly;

GRANT USAGE, SELECT ON SEQUENCE app_setting_setting_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_order_order_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE order_item_order_item_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_payment_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_order_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_item_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_payment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_writer;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_owner;

REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_order FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product FROM PUBLIC;