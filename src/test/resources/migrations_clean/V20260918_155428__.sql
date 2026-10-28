DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customer_account (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    given_name VARCHAR(120) NOT NULL,
    family_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(40),
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_account_status_ck
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_account_email_ck
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    recipient_name VARCHAR(240) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customer_address_type_ck
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_ck
        CHECK (country_code = upper(country_code))
);

CREATE TABLE warehouse (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(32) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    capacity_units INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    opened_at DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_ck
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_country_ck
        CHECK (country_code = upper(country_code))
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    tax_rate NUMERIC(6, 4) NOT NULL DEFAULT 0.0000,
    product_status VARCHAR(24) NOT NULL DEFAULT 'available',
    weight_grams INTEGER,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_ck
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT product_weight_ck
        CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT product_status_ck
        CHECK (product_status IN ('available', 'inactive', 'discontinued'))
);

CREATE TABLE customer_order (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(48) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_address (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_order_status_ck
        CHECK (order_status IN ('pending', 'paid', 'packed', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_order_amounts_ck
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_item_quantity_ck
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_ck
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_ck
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_ck
        CHECK (line_total >= 0)
);

CREATE TABLE payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(48) NOT NULL,
    payment_method VARCHAR(32) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    payment_status VARCHAR(24) NOT NULL DEFAULT 'initiated',
    provider_response TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transaction_amount_ck
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_status_ck
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded'))
);

CREATE TABLE shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(80),
    shipment_status VARCHAR(24) NOT NULL DEFAULT 'queued',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouse (warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipment_status_ck
        CHECK (shipment_status IN ('queued', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipment_delivery_dates_ck
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_item (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    order_item_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipment (shipment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipment_item_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES order_item (order_item_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipment_item_quantity_ck
        CHECK (quantity > 0),
    CONSTRAINT shipment_item_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(80) NOT NULL,
    entity_identifier VARCHAR(120) NOT NULL,
    event_name VARCHAR(120) NOT NULL,
    actor_identifier VARCHAR(160),
    event_payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_entity_ck
        CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_event_event_ck
        CHECK (length(trim(event_name)) > 0)
);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_id, order_status, created_at DESC);

CREATE INDEX customer_order_created_idx
    ON customer_order (created_at DESC);

CREATE INDEX order_item_order_idx
    ON order_item (order_id);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, payment_status);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_warehouse_status_idx
    ON shipment (warehouse_id, shipment_status);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, occurred_at DESC);

REVOKE ALL ON TABLE customer_account FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE customer_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE customer_account TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customer_address TO app_admin;
GRANT ALL PRIVILEGES ON TABLE warehouse TO app_admin;
GRANT ALL PRIVILEGES ON TABLE product TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customer_order TO app_admin;
GRANT ALL PRIVILEGES ON TABLE order_item TO app_admin;
GRANT ALL PRIVILEGES ON TABLE payment_transaction TO app_admin;
GRANT ALL PRIVILEGES ON TABLE shipment TO app_admin;
GRANT ALL PRIVILEGES ON TABLE shipment_item TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_event TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE customer_account TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouse TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transaction TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_item TO app_writer;
GRANT INSERT ON TABLE audit_event TO app_writer;

GRANT SELECT ON TABLE customer_account TO app_reader;
GRANT SELECT ON TABLE customer_address TO app_reader;
GRANT SELECT ON TABLE warehouse TO app_reader;
GRANT SELECT ON TABLE product TO app_reader;
GRANT SELECT ON TABLE customer_order TO app_reader;
GRANT SELECT ON TABLE order_item TO app_reader;
GRANT SELECT ON TABLE payment_transaction TO app_reader;
GRANT SELECT ON TABLE shipment TO app_reader;
GRANT SELECT ON TABLE shipment_item TO app_reader;
GRANT SELECT ON TABLE audit_event TO app_reader;

GRANT USAGE, SELECT ON SEQUENCE customer_account_customer_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE warehouse_warehouse_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE customer_order_order_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE order_item_order_item_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_payment_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE shipment_item_shipment_item_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE customer_account_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE warehouse_warehouse_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_order_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_item_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_payment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_item_shipment_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_writer;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_admin;