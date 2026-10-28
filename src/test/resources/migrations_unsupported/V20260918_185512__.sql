DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_tracking_event;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS inventory_reservation;
DROP TABLE IF EXISTS inventory_item;
DROP TABLE IF EXISTS product_price;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS order_line;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP ROLE IF EXISTS commerce_admin;
DROP ROLE IF EXISTS commerce_writer;
DROP ROLE IF EXISTS commerce_reader;
DROP ROLE IF EXISTS commerce_reporter;

CREATE ROLE commerce_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE commerce_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE commerce_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE commerce_reporter LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    loyalty_level VARCHAR(30) NOT NULL DEFAULT 'standard',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    tax_identifier VARCHAR(80),
    profile_metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customer_loyalty_level_allowed
        CHECK (loyalty_level IN ('standard', 'silver', 'gold', 'platinum')),
    CONSTRAINT customer_email_nonempty
        CHECK (length(trim(email)) > 3)
);

CREATE TABLE customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer(customer_id),
    address_type VARCHAR(20) NOT NULL,
    recipient_name VARCHAR(200) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_allowed
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    category_name VARCHAR(120) NOT NULL,
    brand_name VARCHAR(120),
    status VARCHAR(30) NOT NULL DEFAULT 'draft',
    unit_of_measure VARCHAR(20) NOT NULL DEFAULT 'each',
    weight_grams NUMERIC(14,3),
    dimensions JSON,
    attributes JSON,
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE,
    is_returnable BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_status_allowed
        CHECK (status IN ('draft', 'active', 'discontinued', 'archived')),
    CONSTRAINT product_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE product_price (
    price_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES product(product_id),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    price_amount NUMERIC(18,2) NOT NULL,
    promotional_amount NUMERIC(18,2),
    effective_from TIMESTAMPTZ NOT NULL,
    effective_until TIMESTAMPTZ,
    sales_channel VARCHAR(40) NOT NULL DEFAULT 'online',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_price_amount_positive
        CHECK (price_amount >= 0),
    CONSTRAINT product_promotional_price_valid
        CHECK (promotional_amount IS NULL OR promotional_amount >= 0),
    CONSTRAINT product_price_period_valid
        CHECK (effective_until IS NULL OR effective_until > effective_from),
    CONSTRAINT product_price_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE warehouse (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(40) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    status VARCHAR(30) NOT NULL DEFAULT 'operational',
    capacity_units BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_status_allowed
        CHECK (status IN ('operational', 'maintenance', 'closed')),
    CONSTRAINT warehouse_capacity_nonnegative
        CHECK (capacity_units >= 0)
);

CREATE TABLE inventory_item (
    inventory_item_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL REFERENCES warehouse(warehouse_id),
    product_id BIGINT NOT NULL REFERENCES product(product_id),
    quantity_on_hand BIGINT NOT NULL DEFAULT 0,
    quantity_reserved BIGINT NOT NULL DEFAULT 0,
    quantity_damaged BIGINT NOT NULL DEFAULT 0,
    reorder_point BIGINT NOT NULL DEFAULT 0,
    reorder_quantity BIGINT NOT NULL DEFAULT 0,
    bin_location VARCHAR(80),
    last_counted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_item_unique_location
        UNIQUE (warehouse_id, product_id),
    CONSTRAINT inventory_quantity_on_hand_valid
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_quantity_reserved_valid
        CHECK (quantity_reserved >= 0 AND quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_quantity_damaged_valid
        CHECK (quantity_damaged >= 0),
    CONSTRAINT inventory_reorder_point_valid
        CHECK (reorder_point >= 0),
    CONSTRAINT inventory_reorder_quantity_valid
        CHECK (reorder_quantity >= 0)
);

CREATE TABLE inventory_reservation (
    reservation_id BIGSERIAL PRIMARY KEY,
    inventory_item_id BIGINT NOT NULL REFERENCES inventory_item(inventory_item_id),
    customer_order_id BIGINT,
    reservation_reference VARCHAR(100) NOT NULL UNIQUE,
    quantity_reserved BIGINT NOT NULL,
    reservation_status VARCHAR(30) NOT NULL DEFAULT 'active',
    expires_at TIMESTAMPTZ,
    released_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT reservation_quantity_positive
        CHECK (quantity_reserved > 0),
    CONSTRAINT reservation_status_allowed
        CHECK (reservation_status IN ('active', 'fulfilled', 'released', 'expired'))
);

CREATE TABLE customer_order (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer(customer_id),
    billing_address_id BIGINT REFERENCES customer_address(address_id),
    shipping_address_id BIGINT REFERENCES customer_address(address_id),
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(40) NOT NULL DEFAULT 'unfulfilled',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    customer_notes TEXT,
    order_metadata JSON,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed', 'returned')),
    CONSTRAINT customer_order_payment_status_allowed
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'partially_refunded', 'refunded')),
    CONSTRAINT customer_order_fulfillment_status_allowed
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT customer_order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_line (
    order_line_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES customer_order(order_id),
    product_id BIGINT NOT NULL REFERENCES product(product_id),
    sku_snapshot VARCHAR(80) NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    quantity_ordered BIGINT NOT NULL,
    quantity_fulfilled BIGINT NOT NULL DEFAULT 0,
    unit_price_amount NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total_amount NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_line_quantity_positive
        CHECK (quantity_ordered > 0),
    CONSTRAINT order_line_quantity_fulfilled_valid
        CHECK (quantity_fulfilled >= 0 AND quantity_fulfilled <= quantity_ordered),
    CONSTRAINT order_line_amounts_nonnegative
        CHECK (
            unit_price_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total_amount >= 0
        )
);

CREATE TABLE shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES customer_order(order_id),
    warehouse_id BIGINT NOT NULL REFERENCES warehouse(warehouse_id),
    shipment_reference VARCHAR(100) NOT NULL UNIQUE,
    carrier_name VARCHAR(100),
    service_level VARCHAR(80),
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipping_metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_allowed
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'cancelled')),
    CONSTRAINT shipment_delivery_period_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_tracking_event (
    tracking_event_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipment(shipment_id),
    event_code VARCHAR(60) NOT NULL,
    event_description TEXT,
    event_city VARCHAR(120),
    event_region VARCHAR(120),
    event_country_code CHAR(2),
    event_occurred_at TIMESTAMPTZ NOT NULL,
    received_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    carrier_payload JSON,
    CONSTRAINT tracking_event_country_valid
        CHECK (event_country_code IS NULL OR event_country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_role_name VARCHAR(120) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier UUID,
    source_application VARCHAR(120),
    old_values JSON,
    new_values JSON,
    event_context JSON,
    CONSTRAINT audit_event_action_nonempty
        CHECK (length(trim(action_name)) > 0),
    CONSTRAINT audit_event_entity_nonempty
        CHECK (length(trim(entity_name)) > 0)
);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email));
CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id);
CREATE INDEX product_category_status_idx
    ON product (category_name, status);
CREATE INDEX product_price_product_effective_idx
    ON product_price (product_id, effective_from, effective_until);
CREATE INDEX inventory_item_product_idx
    ON inventory_item (product_id);
CREATE INDEX inventory_reservation_status_idx
    ON inventory_reservation (reservation_status, expires_at);
CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);
CREATE INDEX customer_order_status_created_idx
    ON customer_order (order_status, created_at DESC);
CREATE INDEX order_line_order_idx
    ON order_line (order_id);
CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);
CREATE INDEX shipment_tracking_shipment_time_idx
    ON shipment_tracking_event (shipment_id, event_occurred_at DESC);
CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_identifier, event_timestamp DESC);

REVOKE ALL PRIVILEGES ON TABLE customer FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_address FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_price FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE warehouse FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_reservation FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_order FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_line FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_tracking_event FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO commerce_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer, customer_address, product, product_price TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse, inventory_item, inventory_reservation TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_order, order_line, shipment, shipment_tracking_event TO commerce_writer;
GRANT SELECT ON customer, customer_address, product, product_price TO commerce_reader;
GRANT SELECT ON warehouse, inventory_item, inventory_reservation TO commerce_reader;
GRANT SELECT ON customer_order, order_line, shipment, shipment_tracking_event TO commerce_reader;
GRANT SELECT ON customer, customer_address, product, product_price TO commerce_reporter;
GRANT SELECT ON warehouse, inventory_item, inventory_reservation TO commerce_reporter;
GRANT SELECT ON customer_order, order_line, shipment, shipment_tracking_event, audit_event TO commerce_reporter;
GRANT INSERT ON audit_event TO commerce_writer;
GRANT INSERT ON audit_event TO commerce_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_reporter;