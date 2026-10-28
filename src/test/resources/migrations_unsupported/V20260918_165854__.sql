DROP VIEW IF EXISTS analytics_order_summary;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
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
    display_name VARCHAR(160) NOT NULL,
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    metadata JSON,
    CONSTRAINT customer_account_status_valid
        CHECK (account_status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customer_account_currency_valid
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_account_email_valid
        CHECK (position('@' IN email_address) > 1)
);

CREATE TABLE customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(24) NOT NULL,
    recipient_name VARCHAR(160) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city_name VARCHAR(120) NOT NULL,
    region_name VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account(customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_unique_type
        UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    category_name VARCHAR(120) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0.0000,
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    attributes JSON,
    CONSTRAINT product_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_inventory_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_level_valid
        CHECK (reorder_level >= 0)
);

CREATE TABLE customer_order (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT,
    shipping_address_id BIGINT,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(24) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(24) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMPTZ,
    notes TEXT,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer_account(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_address(address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address(address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT customer_order_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT customer_order_payment_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT customer_order_fulfillment_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT customer_order_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
            AND total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        ),
    CONSTRAINT customer_order_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_item_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_valid
        CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount),
    CONSTRAINT order_item_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(80),
    shipment_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    estimated_delivery_date DATE,
    shipping_address JSON NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('pending', 'label_created', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipment_dates_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    payment_method VARCHAR(32) NOT NULL,
    transaction_status VARCHAR(24) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    provider_response JSON,
    processed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payment_transaction_status_valid
        CHECK (transaction_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transaction_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_transaction_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(100) NOT NULL,
    entity_id BIGINT,
    action_name VARCHAR(40) NOT NULL,
    actor_name VARCHAR(160) NOT NULL,
    request_identifier UUID,
    event_payload JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_action_valid
        CHECK (action_name IN ('created', 'updated', 'deleted', 'viewed', 'exported')),
    CONSTRAINT audit_event_entity_valid
        CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_event_actor_valid
        CHECK (length(trim(actor_name)) > 0)
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, registered_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX product_category_active_idx
    ON product (category_name, is_active, product_name);

CREATE INDEX product_inventory_reorder_idx
    ON product (inventory_quantity, reorder_level)
    WHERE is_active = TRUE;

CREATE INDEX customer_order_customer_date_idx
    ON customer_order (customer_id, placed_at DESC);

CREATE INDEX customer_order_status_date_idx
    ON customer_order (order_status, placed_at DESC);

CREATE INDEX order_item_order_idx
    ON order_item (order_id, product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_transaction_order_date_idx
    ON payment_transaction (order_id, processed_at DESC);

CREATE INDEX audit_event_entity_date_idx
    ON audit_event (entity_name, entity_id, occurred_at DESC);

CREATE VIEW analytics_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.email_address,
    c.display_name,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    o.currency_code,
    o.placed_at,
    COUNT(oi.order_item_id) AS item_line_count,
    COALESCE(SUM(oi.quantity), 0) AS item_quantity_total,
    COUNT(DISTINCT s.shipment_id) AS shipment_count,
    COUNT(DISTINCT p.payment_id) AS payment_count
FROM customer_order AS o
JOIN customer_account AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_item AS oi
    ON oi.order_id = o.order_id
LEFT JOIN shipment AS s
    ON s.order_id = o.order_id
LEFT JOIN payment_transaction AS p
    ON p.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.email_address,
    c.display_name,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    o.currency_code,
    o.placed_at;

REVOKE ALL PRIVILEGES ON TABLE
    customer_account,
    customer_address,
    product,
    customer_order,
    order_item,
    shipment,
    payment_transaction,
    audit_event,
    analytics_order_summary
FROM PUBLIC;

GRANT USAGE ON SCHEMA public
TO app_owner, app_writer, app_reader;

GRANT ALL PRIVILEGES ON TABLE
    customer_account,
    customer_address,
    product,
    customer_order,
    order_item,
    shipment,
    payment_transaction,
    audit_event,
    analytics_order_summary
TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    customer_account,
    customer_address,
    product,
    customer_order,
    order_item,
    shipment,
    payment_transaction,
    audit_event
TO app_writer;

GRANT SELECT ON TABLE
    analytics_order_summary,
    customer_account,
    product,
    customer_order,
    order_item,
    shipment,
    payment_transaction
TO app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
TO app_owner, app_writer;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public
TO app_reader;

REVOKE INSERT, UPDATE, DELETE ON TABLE analytics_order_summary
FROM app_writer;

GRANT SELECT ON TABLE audit_event
TO app_reader;

GRANT INSERT ON TABLE audit_event
TO app_writer;

GRANT UPDATE, DELETE ON TABLE audit_event
TO app_owner;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;