DROP ROLE IF EXISTS service_api;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE service_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(128) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    date_of_birth date,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    loyalty_points integer NOT NULL DEFAULT 0,
    profile_data json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (account_status IN ('active', 'inactive', 'suspended', 'closed')),
    CONSTRAINT customers_loyalty_points_nonnegative
        CHECK (loyalty_points >= 0)
);

CREATE TABLE customer_addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(24) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other'))
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE tags (
    tag_id bigserial PRIMARY KEY,
    tag_name varchar(80) NOT NULL UNIQUE,
    tag_description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_tags (
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by varchar(160),
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id) REFERENCES tags(tag_id)
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    billing_address_id bigint,
    shipping_address_id bigint,
    notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_addresses(address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses(address_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (
            total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_valid
        CHECK (
            unit_price >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(32) NOT NULL DEFAULT 'ready',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    destination_address_id bigint,
    shipment_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT shipments_address_fk
        FOREIGN KEY (destination_address_id) REFERENCES customer_addresses(address_id),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('ready', 'packed', 'shipped', 'in_transit', 'delivered', 'returned', 'lost')),
    CONSTRAINT shipments_delivery_order_valid
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE shipment_items (
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    packed_at timestamptz,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id),
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id),
    CONSTRAINT shipment_items_quantity_positive
        CHECK (quantity > 0)
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    transaction_type varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response json,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('pending', 'successful', 'failed', 'reversed')),
    CONSTRAINT payment_transactions_amount_positive
        CHECK (amount > 0)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    entity_type varchar(80) NOT NULL,
    entity_id bigint NOT NULL,
    event_type varchar(120) NOT NULL,
    actor_identifier varchar(160),
    event_summary text NOT NULL,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customers_status_created_idx
    ON customers (account_status, created_at);

CREATE INDEX customers_last_name_first_name_idx
    ON customers (last_name, first_name);

CREATE INDEX customer_addresses_customer_type_idx
    ON customer_addresses (customer_id, address_type);

CREATE INDEX products_category_active_idx
    ON products (category_name, is_active);

CREATE INDEX products_inventory_reorder_idx
    ON products (inventory_quantity, reorder_threshold);

CREATE INDEX product_tags_tag_product_idx
    ON product_tags (tag_id, product_id);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX shipments_tracking_number_idx
    ON shipments (tracking_number);

CREATE INDEX payment_transactions_order_created_idx
    ON payment_transactions (order_id, created_at DESC);

CREATE INDEX payment_transactions_status_processed_idx
    ON payment_transactions (transaction_status, processed_at);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_id, occurred_at DESC);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE tags FROM PUBLIC;
REVOKE ALL ON TABLE product_tags FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO service_api;

GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE tags TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_tags TO app_owner;
GRANT ALL PRIVILEGES ON TABLE orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipment_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE tags TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_tags TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_addresses TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE tags TO app_reader;
GRANT SELECT ON TABLE product_tags TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE shipment_items TO app_reader;
GRANT SELECT ON TABLE payment_transactions TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

GRANT app_writer TO service_api;
GRANT app_reader TO service_api;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_address_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE tags_tag_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_transaction_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE tags_tag_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_transaction_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_address_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE tags_tag_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_transaction_id_seq TO service_api;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO service_api;