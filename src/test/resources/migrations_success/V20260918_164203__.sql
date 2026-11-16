DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP ROLE IF EXISTS commerce_app;
DROP ROLE IF EXISTS commerce_readonly;
DROP ROLE IF EXISTS commerce_auditor;

CREATE ROLE commerce_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE commerce_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE commerce_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    status varchar(32) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'deleted'))
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_kind varchar(24) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    locality varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id) ON DELETE CASCADE,
    CONSTRAINT customer_address_kind_valid
        CHECK (address_kind IN ('billing', 'shipping', 'other'))
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    locality varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_nonnegative
        CHECK (capacity_units >= 0)
);

CREATE TABLE product_category (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(60) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES product_category (category_id) ON DELETE SET NULL,
    CONSTRAINT product_category_order_nonnegative
        CHECK (display_order >= 0)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(19,4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(14,3),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_fk
        FOREIGN KEY (category_id) REFERENCES product_category (category_id),
    CONSTRAINT product_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE customer_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(19,4) NOT NULL DEFAULT 0,
    total_amount numeric(19,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_address (address_id),
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_address (address_id),
    CONSTRAINT customer_order_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'delivered', 'cancelled', 'refunded')),
    CONSTRAINT customer_order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_total_consistent
        CHECK (
            total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint,
    line_number integer NOT NULL,
    quantity numeric(16,3) NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order (order_id) ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product (product_id),
    CONSTRAINT order_item_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouse (warehouse_id),
    CONSTRAINT order_item_order_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_item_prices_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    provider_reference varchar(160) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL,
    amount numeric(19,4) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order (order_id) ON DELETE CASCADE,
    CONSTRAINT payment_transaction_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'voucher')),
    CONSTRAINT payment_transaction_status_valid
        CHECK (transaction_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transaction_amount_positive
        CHECK (amount > 0)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(32) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order (order_id) ON DELETE CASCADE,
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouse (warehouse_id),
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'lost', 'cancelled'))
);

CREATE TABLE shipment_item (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity numeric(16,3) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipment (shipment_id) ON DELETE CASCADE,
    CONSTRAINT shipment_item_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_item (order_item_id),
    CONSTRAINT shipment_item_quantity_positive
        CHECK (quantity > 0)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    actor_role varchar(128) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(160),
    event_message text NOT NULL,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_kind);

CREATE INDEX product_category_parent_idx
    ON product_category (parent_category_id);

CREATE INDEX product_category_active_order_idx
    ON product_category (active, display_order, category_name);

CREATE INDEX product_active_category_idx
    ON product (active, category_id);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_id, order_status, created_at DESC);

CREATE INDEX customer_order_created_at_idx
    ON customer_order (created_at DESC);

CREATE INDEX order_item_order_idx
    ON order_item (order_id, line_number);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, transaction_status);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_item_shipment_idx
    ON shipment_item (shipment_id);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_identifier, occurred_at DESC);

REVOKE ALL PRIVILEGES ON TABLE customer FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_address FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE warehouse FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_category FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_order FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON TABLE customer TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouse TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE product_category TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_order TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transaction TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_item TO commerce_app;
GRANT INSERT ON TABLE audit_event TO commerce_app;

GRANT SELECT ON TABLE customer TO commerce_readonly;
GRANT SELECT ON TABLE customer_address TO commerce_readonly;
GRANT SELECT ON TABLE warehouse TO commerce_readonly;
GRANT SELECT ON TABLE product_category TO commerce_readonly;
GRANT SELECT ON TABLE product TO commerce_readonly;
GRANT SELECT ON TABLE customer_order TO commerce_readonly;
GRANT SELECT ON TABLE order_item TO commerce_readonly;
GRANT SELECT ON TABLE payment_transaction TO commerce_readonly;
GRANT SELECT ON TABLE shipment TO commerce_readonly;
GRANT SELECT ON TABLE shipment_item TO commerce_readonly;

GRANT SELECT ON TABLE audit_event TO commerce_auditor;
GRANT SELECT ON TABLE customer_order TO commerce_auditor;
GRANT SELECT ON TABLE payment_transaction TO commerce_auditor;
GRANT SELECT ON TABLE shipment TO commerce_auditor;

GRANT USAGE ON SCHEMA public TO commerce_app;
GRANT USAGE ON SCHEMA public TO commerce_readonly;
GRANT USAGE ON SCHEMA public TO commerce_auditor;