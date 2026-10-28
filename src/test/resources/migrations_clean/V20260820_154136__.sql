DROP VIEW IF EXISTS audit_event;
DROP VIEW IF EXISTS payment_transaction;
DROP VIEW IF EXISTS shipment;
DROP VIEW IF EXISTS order_item;
DROP VIEW IF EXISTS customer_order;
DROP VIEW IF EXISTS product;
DROP VIEW IF EXISTS customer_address;
DROP VIEW IF EXISTS customer_account;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE TABLE customer_account (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    last_login_at timestamptz,
    profile_notes text,
    CONSTRAINT customer_account_status_ck
        CHECK (account_status IN ('pending', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_account_email_ck
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    locality varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account(customer_id),
    CONSTRAINT customer_address_type_ck
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_ck
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT product_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT product_inventory_ck
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_ck
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_currency_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'placed',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    customer_comment text,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account(customer_id),
    CONSTRAINT customer_order_billing_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_address(address_id),
    CONSTRAINT customer_order_shipping_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address(address_id),
    CONSTRAINT customer_order_status_ck
        CHECK (
            order_status IN (
                'draft',
                'placed',
                'paid',
                'processing',
                'shipped',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT customer_order_amounts_ck
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
            AND total_amount =
                subtotal_amount
                - discount_amount
                + tax_amount
                + shipping_amount
        ),
    CONSTRAINT customer_order_currency_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_description varchar(500) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id),
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product(product_id),
    CONSTRAINT order_item_quantity_ck
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_ck
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_ck
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_ck
        CHECK (
            line_total =
                quantity * unit_price
                - discount_amount
                + tax_amount
        )
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    destination_country_code char(2) NOT NULL,
    shipment_notes text,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id),
    CONSTRAINT shipment_status_ck
        CHECK (
            shipment_status IN (
                'pending',
                'packed',
                'shipped',
                'in_transit',
                'delivered',
                'returned'
            )
        ),
    CONSTRAINT shipment_country_ck
        CHECK (destination_country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    provider_reference varchar(180) UNIQUE,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    failure_reason text,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id),
    CONSTRAINT payment_method_ck
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'wallet',
                'cash'
            )
        ),
    CONSTRAINT payment_status_ck
        CHECK (
            payment_status IN (
                'pending',
                'authorized',
                'captured',
                'failed',
                'refunded'
            )
        ),
    CONSTRAINT payment_amount_ck
        CHECK (amount > 0),
    CONSTRAINT payment_currency_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT clock_timestamp(),
    actor_name varchar(200) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id varchar(120),
    action_name varchar(80) NOT NULL,
    outcome varchar(30) NOT NULL DEFAULT 'success',
    request_identifier varchar(160),
    source_ip_text varchar(64),
    event_payload text,
    CONSTRAINT audit_event_outcome_ck
        CHECK (outcome IN ('success', 'failure', 'partial'))
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, created_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type, is_default);

CREATE INDEX product_category_active_idx
    ON product (category_name, is_active, product_name);

CREATE INDEX customer_order_customer_date_idx
    ON customer_order (customer_id, placed_at DESC);

CREATE INDEX customer_order_status_date_idx
    ON customer_order (order_status, placed_at DESC);

CREATE INDEX order_item_order_idx
    ON order_item (order_id, product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_order_status_idx
    ON payment_transaction (order_id, payment_status, processed_at DESC);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_id, event_timestamp DESC);

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE
    ON customer_account
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON customer_address
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON customer_order
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON order_item
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON shipment
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON payment_transaction
    TO application_user;

GRANT INSERT
    ON audit_event
    TO application_user;

GRANT SELECT ON customer_account TO reporting_user;
GRANT SELECT ON customer_address TO reporting_user;
GRANT SELECT ON product TO reporting_user;
GRANT SELECT ON customer_order TO reporting_user;
GRANT SELECT ON order_item TO reporting_user;
GRANT SELECT ON shipment TO reporting_user;
GRANT SELECT ON payment_transaction TO reporting_user;
GRANT SELECT ON audit_event TO reporting_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_owner;

REVOKE DELETE
    ON customer_account
    FROM application_user;

REVOKE DELETE
    ON customer_address
    FROM application_user;

REVOKE DELETE
    ON customer_order
    FROM application_user;

REVOKE DELETE
    ON order_item
    FROM application_user;

REVOKE DELETE
    ON shipment
    FROM application_user;

REVOKE DELETE
    ON payment_transaction
    FROM application_user;

REVOKE UPDATE
    ON audit_event
    FROM application_user;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON customer_account
    TO migration_owner;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON customer_address
    TO migration_owner;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON product
    TO migration_owner;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON customer_order
    TO migration_owner;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON order_item
    TO migration_owner;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON shipment
    TO migration_owner;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON payment_transaction
    TO migration_owner;

GRANT INSERT, UPDATE, DELETE, SELECT
    ON audit_event
    TO migration_owner;

ALTER TABLE customer_account OWNER TO migration_owner;
ALTER TABLE customer_address OWNER TO migration_owner;
ALTER TABLE product OWNER TO migration_owner;
ALTER TABLE customer_order OWNER TO migration_owner;
ALTER TABLE order_item OWNER TO migration_owner;
ALTER TABLE shipment OWNER TO migration_owner;
ALTER TABLE payment_transaction OWNER TO migration_owner;
ALTER TABLE audit_event OWNER TO migration_owner;