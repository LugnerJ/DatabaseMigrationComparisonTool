DROP VIEW IF EXISTS audit_event;
DROP VIEW IF EXISTS customer_account_summary;
DROP MATERIALIZED VIEW IF EXISTS audit_event;
DROP MATERIALIZED VIEW IF EXISTS customer_account_summary;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_record;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS audit_event;
DROP SEQUENCE IF EXISTS payment_transaction_id_seq;
DROP SEQUENCE IF EXISTS shipment_record_id_seq;
DROP SEQUENCE IF EXISTS order_item_id_seq;
DROP SEQUENCE IF EXISTS sales_order_id_seq;
DROP SEQUENCE IF EXISTS product_inventory_id_seq;
DROP SEQUENCE IF EXISTS product_catalog_id_seq;
DROP SEQUENCE IF EXISTS customer_address_id_seq;
DROP SEQUENCE IF EXISTS customer_account_id_seq;
DROP ROLE IF EXISTS commerce_reader;
DROP ROLE IF EXISTS commerce_writer;
DROP ROLE IF EXISTS commerce_owner;
CREATE ROLE commerce_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;
CREATE ROLE commerce_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
CREATE ROLE commerce_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
GRANT commerce_reader TO commerce_writer;
GRANT commerce_writer TO commerce_owner;
CREATE SEQUENCE customer_account_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE customer_address_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE product_catalog_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE product_inventory_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE sales_order_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE order_item_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE shipment_record_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE payment_transaction_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE TABLE customer_account (
    customer_id bigint NOT NULL DEFAULT nextval('customer_account_id_seq'),
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    account_status varchar(24) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_consent boolean NOT NULL DEFAULT false,
    risk_score numeric(7,4) NOT NULL DEFAULT 0.0000,
    loyalty_points integer NOT NULL DEFAULT 0,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id),
    CONSTRAINT customer_account_external_reference_uq UNIQUE (external_reference),
    CONSTRAINT customer_account_email_uq UNIQUE (email_address),
    CONSTRAINT customer_account_status_ck CHECK (
        account_status IN ('active', 'suspended', 'closed', 'pending')
    ),
    CONSTRAINT customer_account_currency_ck CHECK (
        preferred_currency ~ '^[A-Z]{3}$'
    ),
    CONSTRAINT customer_account_risk_score_ck CHECK (
        risk_score >= 0.0000 AND risk_score <= 100.0000
    ),
    CONSTRAINT customer_account_loyalty_points_ck CHECK (
        loyalty_points >= 0
    ),
    CONSTRAINT customer_account_dates_ck CHECK (
        last_seen_at IS NULL OR last_seen_at >= registered_at
    )
);
CREATE TABLE customer_address (
    address_id bigint NOT NULL DEFAULT nextval('customer_address_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    locality varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (address_id),
    CONSTRAINT customer_address_customer_fk FOREIGN KEY (customer_id)
        REFERENCES customer_account (customer_id),
    CONSTRAINT customer_address_type_ck CHECK (
        address_type IN ('billing', 'shipping', 'other')
    ),
    CONSTRAINT customer_address_country_ck CHECK (
        country_code ~ '^[A-Z]{2}$'
    ),
    CONSTRAINT customer_address_primary_uq UNIQUE (
        customer_id,
        address_type,
        is_primary
    )
);
CREATE TABLE product_catalog (
    product_id bigint NOT NULL DEFAULT nextval('product_catalog_id_seq'),
    sku varchar(64) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    weight_grams numeric(12,3),
    is_active boolean NOT NULL DEFAULT true,
    available_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id),
    CONSTRAINT product_catalog_sku_uq UNIQUE (sku),
    CONSTRAINT product_catalog_price_ck CHECK (
        unit_price >= 0.00
    ),
    CONSTRAINT product_catalog_tax_rate_ck CHECK (
        tax_rate >= 0.0000 AND tax_rate <= 100.0000
    ),
    CONSTRAINT product_catalog_weight_ck CHECK (
        weight_grams IS NULL OR weight_grams > 0.000
    ),
    CONSTRAINT product_catalog_lifecycle_ck CHECK (
        discontinued_at IS NULL OR discontinued_at >= available_from
    )
);
CREATE TABLE product_inventory (
    inventory_id bigint NOT NULL DEFAULT nextval('product_inventory_id_seq'),
    product_id bigint NOT NULL,
    warehouse_code varchar(32) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    reorder_quantity integer NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (inventory_id),
    CONSTRAINT product_inventory_product_fk FOREIGN KEY (product_id)
        REFERENCES product_catalog (product_id),
    CONSTRAINT product_inventory_product_warehouse_uq UNIQUE (
        product_id,
        warehouse_code
    ),
    CONSTRAINT product_inventory_quantity_ck CHECK (
        quantity_on_hand >= 0
        AND quantity_reserved >= 0
        AND quantity_reserved <= quantity_on_hand
    ),
    CONSTRAINT product_inventory_reorder_ck CHECK (
        reorder_threshold >= 0
        AND reorder_quantity >= 0
    )
);
CREATE TABLE sales_order (
    order_id bigint NOT NULL DEFAULT nextval('sales_order_id_seq'),
    order_number varchar(48) NOT NULL,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    payment_status varchar(24) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(24) NOT NULL DEFAULT 'unfulfilled',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamptz,
    notes text,
    PRIMARY KEY (order_id),
    CONSTRAINT sales_order_number_uq UNIQUE (order_number),
    CONSTRAINT sales_order_customer_fk FOREIGN KEY (customer_id)
        REFERENCES customer_account (customer_id),
    CONSTRAINT sales_order_billing_address_fk FOREIGN KEY (billing_address_id)
        REFERENCES customer_address (address_id),
    CONSTRAINT sales_order_shipping_address_fk FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address (address_id),
    CONSTRAINT sales_order_status_ck CHECK (
        order_status IN ('pending', 'confirmed', 'cancelled', 'completed')
    ),
    CONSTRAINT sales_order_payment_ck CHECK (
        payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')
    ),
    CONSTRAINT sales_order_fulfillment_ck CHECK (
        fulfillment_status IN ('unfulfilled', 'partial', 'fulfilled', 'returned')
    ),
    CONSTRAINT sales_order_amounts_ck CHECK (
        subtotal_amount >= 0.00
        AND discount_amount >= 0.00
        AND tax_amount >= 0.00
        AND shipping_amount >= 0.00
        AND total_amount = subtotal_amount
            - discount_amount
            + tax_amount
            + shipping_amount
    ),
    CONSTRAINT sales_order_currency_ck CHECK (
        currency_code ~ '^[A-Z]{3}$'
    ),
    CONSTRAINT sales_order_completed_ck CHECK (
        completed_at IS NULL OR completed_at >= placed_at
    )
);
CREATE TABLE order_item (
    order_item_id bigint NOT NULL DEFAULT nextval('order_item_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    item_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_item_id),
    CONSTRAINT order_item_order_fk FOREIGN KEY (order_id)
        REFERENCES sales_order (order_id),
    CONSTRAINT order_item_product_fk FOREIGN KEY (product_id)
        REFERENCES product_catalog (product_id),
    CONSTRAINT order_item_quantity_ck CHECK (
        quantity > 0
    ),
    CONSTRAINT order_item_price_ck CHECK (
        unit_price >= 0.00
        AND discount_amount >= 0.00
        AND tax_amount >= 0.00
        AND line_total = quantity * unit_price
            - discount_amount
            + tax_amount
    )
);
CREATE TABLE shipment_record (
    shipment_id bigint NOT NULL DEFAULT nextval('shipment_record_id_seq'),
    order_id bigint NOT NULL,
    tracking_number varchar(96),
    carrier_name varchar(80),
    shipment_status varchar(24) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id),
    CONSTRAINT shipment_record_order_fk FOREIGN KEY (order_id)
        REFERENCES sales_order (order_id),
    CONSTRAINT shipment_record_tracking_uq UNIQUE (tracking_number),
    CONSTRAINT shipment_record_status_ck CHECK (
        shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned')
    ),
    CONSTRAINT shipment_record_cost_ck CHECK (
        shipping_cost >= 0.00
    ),
    CONSTRAINT shipment_record_dates_ck CHECK (
        delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at
    )
);
CREATE TABLE payment_transaction (
    payment_id bigint NOT NULL DEFAULT nextval('payment_transaction_id_seq'),
    order_id bigint NOT NULL,
    transaction_reference varchar(128) NOT NULL,
    payment_provider varchar(64) NOT NULL,
    transaction_type varchar(24) NOT NULL,
    transaction_status varchar(24) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response_code varchar(48),
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (payment_id),
    CONSTRAINT payment_transaction_order_fk FOREIGN KEY (order_id)
        REFERENCES sales_order (order_id),
    CONSTRAINT payment_transaction_reference_uq UNIQUE (
        transaction_reference
    ),
    CONSTRAINT payment_transaction_type_ck CHECK (
        transaction_type IN ('authorization', 'capture', 'refund', 'void')
    ),
    CONSTRAINT payment_transaction_status_ck CHECK (
        transaction_status IN ('pending', 'approved', 'declined', 'failed')
    ),
    CONSTRAINT payment_transaction_amount_ck CHECK (
        amount > 0.00
    ),
    CONSTRAINT payment_transaction_currency_ck CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);
CREATE TABLE audit_event (
    audit_event_id bigint NOT NULL DEFAULT nextval('customer_account_id_seq'),
    entity_name varchar(80) NOT NULL,
    entity_identifier varchar(128) NOT NULL,
    action_name varchar(40) NOT NULL,
    actor_name varchar(128) NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    client_address inet,
    event_summary text NOT NULL,
    PRIMARY KEY (audit_event_id)
);
CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type);
CREATE INDEX product_catalog_category_idx
    ON product_catalog (category_name, is_active);
CREATE INDEX product_inventory_warehouse_idx
    ON product_inventory (warehouse_code, product_id);
CREATE INDEX sales_order_customer_status_idx
    ON sales_order (customer_id, order_status, placed_at);
CREATE INDEX order_item_order_idx
    ON order_item (order_id, product_id);
CREATE INDEX shipment_record_order_status_idx
    ON shipment_record (order_id, shipment_status);
CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, transaction_status);
CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, event_timestamp);
REVOKE ALL PRIVILEGES ON TABLE customer_account FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_address FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_catalog FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_inventory FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE sales_order FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_record FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE customer_account_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE customer_address_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE product_catalog_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE product_inventory_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE sales_order_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE order_item_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE shipment_record_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE payment_transaction_id_seq FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO commerce_reader;
GRANT USAGE ON SCHEMA public TO commerce_writer;
GRANT USAGE ON SCHEMA public TO commerce_owner;
GRANT SELECT ON TABLE customer_account TO commerce_reader;
GRANT SELECT ON TABLE customer_address TO commerce_reader;
GRANT SELECT ON TABLE product_catalog TO commerce_reader;
GRANT SELECT ON TABLE product_inventory TO commerce_reader;
GRANT SELECT ON TABLE sales_order TO commerce_reader;
GRANT SELECT ON TABLE order_item TO commerce_reader;
GRANT SELECT ON TABLE shipment_record TO commerce_reader;
GRANT SELECT ON TABLE payment_transaction TO commerce_reader;
GRANT SELECT ON TABLE audit_event TO commerce_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_account TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_catalog TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_inventory TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE sales_order TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_record TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transaction TO commerce_writer;
GRANT INSERT ON TABLE audit_event TO commerce_writer;
GRANT ALL PRIVILEGES ON TABLE customer_account TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE customer_address TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE product_catalog TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE product_inventory TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE sales_order TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE order_item TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE shipment_record TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transaction TO commerce_owner;
GRANT ALL PRIVILEGES ON TABLE audit_event TO commerce_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_account_id_seq TO commerce_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_address_id_seq TO commerce_writer;
GRANT USAGE, SELECT ON SEQUENCE product_catalog_id_seq TO commerce_writer;
GRANT USAGE, SELECT ON SEQUENCE product_inventory_id_seq TO commerce_writer;
GRANT USAGE, SELECT ON SEQUENCE sales_order_id_seq TO commerce_writer;
GRANT USAGE, SELECT ON SEQUENCE order_item_id_seq TO commerce_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_record_id_seq TO commerce_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_id_seq TO commerce_writer;
GRANT ALL PRIVILEGES ON SEQUENCE customer_account_id_seq TO commerce_owner;
GRANT ALL PRIVILEGES ON SEQUENCE customer_address_id_seq TO commerce_owner;
GRANT ALL PRIVILEGES ON SEQUENCE product_catalog_id_seq TO commerce_owner;
GRANT ALL PRIVILEGES ON SEQUENCE product_inventory_id_seq TO commerce_owner;
GRANT ALL PRIVILEGES ON SEQUENCE sales_order_id_seq TO commerce_owner;
GRANT ALL PRIVILEGES ON SEQUENCE order_item_id_seq TO commerce_owner;
GRANT ALL PRIVILEGES ON SEQUENCE shipment_record_id_seq TO commerce_owner;
GRANT ALL PRIVILEGES ON SEQUENCE payment_transaction_id_seq TO commerce_owner;