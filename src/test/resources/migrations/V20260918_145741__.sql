DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS inventory_reservation;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS category;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS supplier;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reporting;

CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE app_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;

CREATE TABLE supplier (
    supplier_id bigserial PRIMARY KEY,
    supplier_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    contact_email varchar(320),
    contact_phone varchar(40),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT supplier_code_format CHECK (supplier_code ~ '^[A-Z0-9_-]{3,40}$'),
    CONSTRAINT supplier_email_format CHECK (contact_email IS NULL OR contact_email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$')
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(30) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_country_format CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE category (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES category(category_id),
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT category_display_order_nonnegative CHECK (display_order >= 0),
    CONSTRAINT category_not_self_parent CHECK (parent_category_id IS NULL OR parent_category_id <> category_id)
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    customer_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    status varchar(20) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_email_format CHECK (email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'),
    CONSTRAINT customer_status_valid CHECK (status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customer_points_nonnegative CHECK (loyalty_points >= 0),
    CONSTRAINT customer_currency_format CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type varchar(20) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    street_line_1 varchar(240) NOT NULL,
    street_line_2 varchar(240),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT address_country_format CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    supplier_id bigint NOT NULL REFERENCES supplier(supplier_id),
    category_id bigint NOT NULL REFERENCES category(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    weight_grams numeric(12,3),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT product_weight_positive CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT product_sku_format CHECK (sku ~ '^[A-Z0-9._-]{3,80}$')
);

CREATE TABLE inventory (
    inventory_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES product(product_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_product_warehouse_unique UNIQUE (product_id, warehouse_id),
    CONSTRAINT inventory_on_hand_nonnegative CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_reserved_nonnegative CHECK (quantity_reserved >= 0),
    CONSTRAINT inventory_reserved_within_stock CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_reorder_nonnegative CHECK (reorder_level >= 0)
);

CREATE TABLE inventory_reservation (
    reservation_id bigserial PRIMARY KEY,
    inventory_id bigint NOT NULL REFERENCES inventory(inventory_id),
    customer_id bigint REFERENCES customer(customer_id),
    reservation_reference varchar(80) NOT NULL UNIQUE,
    quantity integer NOT NULL,
    status varchar(20) NOT NULL DEFAULT 'active',
    expires_at timestamptz NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT reservation_quantity_positive CHECK (quantity > 0),
    CONSTRAINT reservation_status_valid CHECK (status IN ('active', 'released', 'fulfilled', 'expired'))
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    billing_address_id bigint NOT NULL REFERENCES customer_address(address_id),
    shipping_address_id bigint NOT NULL REFERENCES customer_address(address_id),
    order_number varchar(50) NOT NULL UNIQUE,
    order_status varchar(25) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_status_valid CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT order_subtotal_nonnegative CHECK (subtotal >= 0),
    CONSTRAINT order_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_shipping_nonnegative CHECK (shipping_amount >= 0),
    CONSTRAINT order_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_total_nonnegative CHECK (total_amount >= 0),
    CONSTRAINT order_currency_format CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_product_unique UNIQUE (order_id, product_id),
    CONSTRAINT order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_item_line_total_nonnegative CHECK (line_total >= 0)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(25) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipment_delivery_sequence CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    transaction_reference varchar(120) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(30) NOT NULL,
    transaction_status varchar(25) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response text,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_amount_positive CHECK (amount > 0),
    CONSTRAINT payment_status_valid CHECK (transaction_status IN ('authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_method_valid CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_currency_format CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(100) NOT NULL,
    entity_id bigint NOT NULL,
    event_type varchar(40) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_summary text NOT NULL,
    previous_state text,
    current_state text,
    CONSTRAINT audit_event_type_nonempty CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_entity_name_nonempty CHECK (length(trim(entity_name)) > 0)
);

CREATE INDEX idx_customer_order_customer_status ON customer_order (customer_id, order_status, created_at DESC);
CREATE INDEX idx_order_item_product ON order_item (product_id);
CREATE INDEX idx_product_category_active ON product (category_id, active);
CREATE INDEX idx_inventory_warehouse_product ON inventory (warehouse_id, product_id);
CREATE INDEX idx_inventory_reservation_expiry ON inventory_reservation (expires_at, status);
CREATE INDEX idx_shipment_order_status ON shipment (order_id, shipment_status);
CREATE INDEX idx_payment_order_status ON payment_transaction (order_id, transaction_status);
CREATE INDEX idx_audit_entity_timestamp ON audit_event (entity_name, entity_id, event_timestamp DESC);
CREATE INDEX idx_customer_lower_email ON customer (lower(email));
CREATE INDEX idx_product_name_search ON product (lower(product_name));

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT ON supplier, warehouse, category, customer, customer_address, product, inventory, inventory_reservation, customer_order, order_item, shipment, payment_transaction, audit_event TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON supplier, warehouse, category, customer, customer_address, product, inventory, inventory_reservation, customer_order, order_item, shipment, payment_transaction, audit_event TO app_writer;
GRANT SELECT ON customer, product, customer_order, order_item, payment_transaction, shipment, inventory TO app_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporting;

REVOKE DELETE ON supplier, warehouse, category, customer, customer_address, product, inventory, inventory_reservation, customer_order, order_item, shipment, payment_transaction, audit_event FROM app_writer;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON supplier, warehouse, category, customer, customer_address, product, inventory, inventory_reservation, customer_order, order_item, shipment, payment_transaction, audit_event FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON customer, product, customer_order, order_item, payment_transaction, shipment, inventory FROM app_reporting;