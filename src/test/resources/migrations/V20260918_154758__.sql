DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_service
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_writer
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_ck CHECK (
        account_status IN ('active', 'inactive', 'suspended', 'pending')
    ),
    CONSTRAINT customers_email_ck CHECK (
        POSITION('@' IN email_address) > 1
        AND POSITION('.' IN SUBSTRING(email_address FROM POSITION('@' IN email_address) + 1)) > 1
    )
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    category_name VARCHAR(120) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_ck CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_ck CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_ck CHECK (reorder_threshold >= 0),
    CONSTRAINT products_currency_ck CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    rating SMALLINT NOT NULL,
    review_title VARCHAR(200),
    review_body TEXT,
    review_status VARCHAR(30) NOT NULL DEFAULT 'published',
    submitted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    moderated_at TIMESTAMPTZ,
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT product_reviews_rating_ck CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_status_ck CHECK (
        review_status IN ('pending', 'published', 'rejected', 'archived')
    ),
    CONSTRAINT product_reviews_unique_customer_product
        UNIQUE (product_id, customer_id)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(30) NOT NULL DEFAULT 'unfulfilled',
    billing_name VARCHAR(200) NOT NULL,
    billing_address_line_1 VARCHAR(200) NOT NULL,
    billing_address_line_2 VARCHAR(200),
    billing_city VARCHAR(120) NOT NULL,
    billing_region VARCHAR(120),
    billing_postal_code VARCHAR(30) NOT NULL,
    billing_country_code CHAR(2) NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    notes TEXT,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT,
    CONSTRAINT orders_status_ck CHECK (
        order_status IN ('pending', 'confirmed', 'cancelled', 'completed', 'refunded')
    ),
    CONSTRAINT orders_payment_status_ck CHECK (
        payment_status IN ('unpaid', 'authorized', 'paid', 'partially_refunded', 'refunded', 'failed')
    ),
    CONSTRAINT orders_fulfillment_status_ck CHECK (
        fulfillment_status IN ('unfulfilled', 'processing', 'partially_shipped', 'shipped', 'delivered')
    ),
    CONSTRAINT orders_amounts_ck CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount
    ),
    CONSTRAINT orders_country_ck CHECK (billing_country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_name_snapshot VARCHAR(200) NOT NULL,
    sku_snapshot VARCHAR(80) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    line_discount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_tax NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_ck CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_ck CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_ck CHECK (line_discount >= 0),
    CONSTRAINT order_items_tax_ck CHECK (line_tax >= 0),
    CONSTRAINT order_items_total_ck CHECK (
        line_total = (quantity * unit_price) - line_discount + line_tax
        AND line_total >= 0
    ),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(160) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    transaction_type VARCHAR(30) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response_code VARCHAR(80),
    provider_response_message TEXT,
    processed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT payment_transactions_type_ck CHECK (
        transaction_type IN ('authorization', 'capture', 'sale', 'refund', 'void')
    ),
    CONSTRAINT payment_transactions_status_ck CHECK (
        transaction_status IN ('pending', 'approved', 'declined', 'failed', 'cancelled')
    ),
    CONSTRAINT payment_transactions_amount_ck CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_ck CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    tracking_number VARCHAR(160) UNIQUE,
    carrier_name VARCHAR(100),
    service_level VARCHAR(100),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'ready',
    recipient_name VARCHAR(200) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT shipments_status_ck CHECK (
        shipment_status IN ('ready', 'packed', 'shipped', 'in_transit', 'delivered', 'lost', 'returned')
    ),
    CONSTRAINT shipments_country_ck CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT shipments_delivery_dates_ck CHECK (
        delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at
    )
);

CREATE TABLE shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    order_item_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    packed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id) ON DELETE RESTRICT,
    CONSTRAINT shipment_items_quantity_ck CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(160) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(100) NOT NULL,
    entity_id VARCHAR(160) NOT NULL,
    request_identifier VARCHAR(160),
    source_address VARCHAR(80),
    event_details TEXT,
    severity VARCHAR(20) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_events_severity_ck CHECK (
        severity IN ('debug', 'info', 'warning', 'error', 'critical')
    )
);

CREATE INDEX customers_status_idx
    ON customers (account_status, registered_at);

CREATE INDEX products_category_active_idx
    ON products (category_name, is_active, product_name);

CREATE INDEX products_inventory_reorder_idx
    ON products (inventory_quantity, reorder_threshold);

CREATE INDEX product_reviews_product_status_idx
    ON product_reviews (product_id, review_status, submitted_at);

CREATE INDEX orders_customer_date_idx
    ON orders (customer_id, placed_at DESC);

CREATE INDEX orders_status_payment_idx
    ON orders (order_status, payment_status, fulfillment_status);

CREATE INDEX order_items_product_idx
    ON order_items (product_id, order_id);

CREATE INDEX payment_transactions_order_date_idx
    ON payment_transactions (order_id, processed_at DESC);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX shipments_tracking_idx
    ON shipments (tracking_number);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_id, event_timestamp DESC);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_reviews FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_reviews TO app_owner;
GRANT ALL PRIVILEGES ON TABLE orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipment_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_reviews TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE product_reviews TO app_readonly;
GRANT SELECT ON TABLE orders TO app_readonly;
GRANT SELECT ON TABLE order_items TO app_readonly;
GRANT SELECT ON TABLE payment_transactions TO app_readonly;
GRANT SELECT ON TABLE shipments TO app_readonly;
GRANT SELECT ON TABLE shipment_items TO app_readonly;
GRANT SELECT ON TABLE audit_events TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_service;
GRANT SELECT ON TABLE products TO app_service;
GRANT SELECT, INSERT ON TABLE orders TO app_service;
GRANT SELECT, INSERT ON TABLE order_items TO app_service;
GRANT SELECT, INSERT ON TABLE payment_transactions TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_service;
GRANT SELECT, INSERT ON TABLE shipment_items TO app_service;
GRANT INSERT ON TABLE audit_events TO app_service;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE product_reviews_review_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_transaction_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE shipment_items_shipment_item_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_reviews_review_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_transaction_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_items_shipment_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_transaction_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE shipment_items_shipment_item_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_service;

GRANT app_readonly TO app_writer;
GRANT app_readonly TO app_service;
GRANT app_writer TO app_owner;