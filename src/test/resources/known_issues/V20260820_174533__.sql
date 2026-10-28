DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_inventory_status;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS supplier;
DROP TABLE IF EXISTS app_configuration;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE supplier (
    supplier_id bigint PRIMARY KEY,
    supplier_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    contact_email varchar(320),
    contact_phone varchar(40),
    is_active boolean NOT NULL DEFAULT true,
    established_on date,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30),
    country_code char(2) NOT NULL,
    capacity_units numeric(18,3) NOT NULL DEFAULT 0,
    is_operational boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    loyalty_points integer NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_label varchar(80) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_label)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    supplier_id bigint NOT NULL REFERENCES supplier(supplier_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(19,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    weight_kg numeric(12,4),
    available_from date,
    discontinued_at date,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sales_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    billing_address_id bigint REFERENCES customer_address(address_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    total_amount numeric(19,4) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_order(order_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    warehouse_id bigint REFERENCES warehouse(warehouse_id),
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL,
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES sales_order(order_id),
    provider_name varchar(80) NOT NULL,
    provider_transaction_id varchar(180) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL,
    amount numeric(19,4) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    failure_reason text,
    response_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    actor_name varchar(160) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_id varchar(160),
    request_id uuid,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    client_ip_text varchar(64),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    previous_payload jsonb,
    outcome varchar(30) NOT NULL DEFAULT 'success'
);

CREATE TABLE app_configuration (
    configuration_key varchar(160) PRIMARY KEY,
    configuration_value text NOT NULL,
    value_type varchar(40) NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    description text,
    modified_by varchar(160),
    modified_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customer_last_seen
    ON customer (last_seen_at DESC NULLS LAST);

CREATE INDEX idx_customer_address_customer
    ON customer_address (customer_id, is_default DESC);

CREATE INDEX idx_product_supplier_active
    ON product (supplier_id, discontinued_at NULLS FIRST);

CREATE INDEX idx_product_attributes
    ON product USING gin (attributes);

CREATE INDEX idx_sales_order_customer_date
    ON sales_order (customer_id, created_at DESC);

CREATE INDEX idx_sales_order_status_date
    ON sales_order (order_status, created_at DESC);

CREATE INDEX idx_order_item_order
    ON order_item (order_id, product_id);

CREATE INDEX idx_order_item_warehouse_status
    ON order_item (warehouse_id, fulfillment_status);

CREATE INDEX idx_payment_order_status
    ON payment_transaction (order_id, payment_status);

CREATE INDEX idx_audit_entity_time
    ON audit_event (entity_name, entity_id, event_time DESC);

CREATE INDEX idx_audit_payload
    ON audit_event USING gin (event_payload);

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT so.order_id) AS order_count,
    COALESCE(SUM(so.total_amount), 0::numeric) AS lifetime_order_value,
    MAX(so.created_at) AS latest_order_at,
    COALESCE(SUM(oi.quantity), 0::numeric) AS lifetime_units_ordered,
    COALESCE(
        SUM(
            CASE
                WHEN so.order_status IN (
                    'pending',
                    'processing',
                    'partially_fulfilled'
                )
                THEN so.total_amount
                ELSE 0::numeric
            END
        ),
        0::numeric
    ) AS open_order_value
FROM customer AS c
LEFT JOIN sales_order AS so
    ON so.customer_id = c.customer_id
LEFT JOIN order_item AS oi
    ON oi.order_id = so.order_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

CREATE VIEW product_inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    s.supplier_code,
    s.legal_name AS supplier_name,
    w.warehouse_id,
    w.warehouse_code,
    w.warehouse_name,
    COALESCE(
        SUM(oi.quantity) FILTER (
            WHERE oi.fulfillment_status = 'unfulfilled'
        ),
        0::numeric
    ) AS units_pending,
    COALESCE(
        SUM(oi.quantity) FILTER (
            WHERE oi.fulfillment_status = 'fulfilled'
        ),
        0::numeric
    ) AS units_fulfilled,
    COALESCE(
        SUM(oi.quantity * oi.unit_price) FILTER (
            WHERE oi.fulfillment_status IN (
                'unfulfilled',
                'allocated',
                'partially_fulfilled'
            )
        ),
        0::numeric
    ) AS pending_value,
    MAX(so.created_at) AS last_ordered_at
FROM product AS p
JOIN supplier AS s
    ON s.supplier_id = p.supplier_id
LEFT JOIN order_item AS oi
    ON oi.product_id = p.product_id
LEFT JOIN warehouse AS w
    ON w.warehouse_id = oi.warehouse_id
LEFT JOIN sales_order AS so
    ON so.order_id = oi.order_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    s.supplier_code,
    s.legal_name,
    w.warehouse_id,
    w.warehouse_code,
    w.warehouse_name;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE
    ON supplier, warehouse, customer, customer_address
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON product, sales_order, order_item
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON payment_transaction, audit_event, app_configuration
    TO application_user;

GRANT SELECT
    ON supplier, warehouse, customer, customer_address
    TO reporting_user;

GRANT SELECT
    ON product, sales_order, order_item, payment_transaction
    TO reporting_user;

GRANT SELECT
    ON customer_order_summary, product_inventory_status
    TO reporting_user;

GRANT ALL PRIVILEGES
    ON ALL TABLES IN SCHEMA public
    TO migration_owner;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_owner;

REVOKE INSERT, UPDATE, DELETE
    ON customer_order_summary
    FROM reporting_user;

REVOKE INSERT, UPDATE, DELETE
    ON product_inventory_status
    FROM reporting_user;

ALTER TABLE supplier OWNER TO migration_owner;
ALTER TABLE warehouse OWNER TO migration_owner;
ALTER TABLE customer OWNER TO migration_owner;
ALTER TABLE customer_address OWNER TO migration_owner;
ALTER TABLE product OWNER TO migration_owner;
ALTER TABLE sales_order OWNER TO migration_owner;
ALTER TABLE order_item OWNER TO migration_owner;
ALTER TABLE payment_transaction OWNER TO migration_owner;
ALTER TABLE audit_event OWNER TO migration_owner;
ALTER TABLE app_configuration OWNER TO migration_owner;

REVOKE ALL
    ON app_configuration
    FROM reporting_user;

GRANT SELECT (
    configuration_key,
    value_type,
    description,
    modified_at
)
ON app_configuration
TO reporting_user;

REVOKE DELETE
    ON supplier, warehouse, customer, customer_address
    FROM application_user;

REVOKE DELETE
    ON product, sales_order, order_item
    FROM application_user;

REVOKE DELETE
    ON payment_transaction, audit_event, app_configuration
    FROM application_user;

REVOKE CREATE
    ON SCHEMA public
    FROM application_user;

REVOKE CREATE
    ON SCHEMA public
    FROM reporting_user;

REVOKE ALL
    ON customer_order_summary
    FROM application_user;

REVOKE ALL
    ON product_inventory_status
    FROM application_user;