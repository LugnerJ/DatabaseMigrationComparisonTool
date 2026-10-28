DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_api;
DROP ROLE IF EXISTS app_owner;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS inventory_location;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    contact_email varchar(320),
    contact_phone varchar(40),
    is_active boolean NOT NULL DEFAULT true,
    opened_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_country_code_length CHECK (length(country_code) = 2),
    CONSTRAINT warehouse_dates_valid CHECK (closed_at IS NULL OR closed_at >= opened_at)
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_valid CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_currency_length CHECK (length(preferred_currency) = 3)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_label varchar(60) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    street_line_one varchar(240) NOT NULL,
    street_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default_shipping boolean NOT NULL DEFAULT false,
    is_default_billing boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_country_length CHECK (length(country_code) = 2)
);

CREATE TABLE inventory_location (
    location_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    location_code varchar(80) NOT NULL,
    aisle_code varchar(40),
    bin_code varchar(40),
    temperature_zone varchar(30) NOT NULL DEFAULT 'ambient',
    capacity_units integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_location_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT inventory_location_temperature_valid CHECK (temperature_zone IN ('ambient', 'chilled', 'frozen', 'secured')),
    CONSTRAINT inventory_location_unique_code UNIQUE (warehouse_id, location_code)
);

CREATE TABLE product_category (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES product_category(category_id),
    category_code varchar(60) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_display_order_valid CHECK (display_order >= 0)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    category_id bigint REFERENCES product_category(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    available_from timestamptz,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_weight_valid CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT product_reorder_level_valid CHECK (reorder_level >= 0),
    CONSTRAINT product_availability_dates_valid CHECK (discontinued_at IS NULL OR available_from IS NULL OR discontinued_at >= available_from)
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    billing_address_id bigint REFERENCES customer_address(address_id),
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_status_valid CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT customer_order_payment_status_valid CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT customer_order_fulfillment_status_valid CHECK (fulfillment_status IN ('unfulfilled', 'partial', 'fulfilled', 'returned')),
    CONSTRAINT customer_order_currency_length CHECK (length(currency_code) = 3),
    CONSTRAINT customer_order_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT customer_order_total_consistent CHECK (
        total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
    )
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    item_sequence integer NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_sequence_valid CHECK (item_sequence > 0),
    CONSTRAINT order_item_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT order_item_line_total_valid CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount),
    CONSTRAINT order_item_sequence_unique UNIQUE (order_id, item_sequence)
);

CREATE TABLE payment_transaction (
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    provider_name varchar(80) NOT NULL,
    provider_transaction_reference varchar(180) NOT NULL UNIQUE,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    failure_reason text,
    provider_response text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_type_valid CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transaction_status_valid CHECK (transaction_status IN ('pending', 'successful', 'failed', 'cancelled')),
    CONSTRAINT payment_transaction_amount_valid CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_length CHECK (length(currency_code) = 3)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    tracking_number varchar(180) UNIQUE,
    carrier_name varchar(100),
    service_level varchar(80),
    shipment_status varchar(30) NOT NULL DEFAULT 'planned',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('planned', 'packed', 'shipped', 'delivered', 'lost', 'returned')),
    CONSTRAINT shipment_delivery_dates_valid CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id),
    order_item_id bigint NOT NULL REFERENCES order_item(order_item_id),
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_quantity_valid CHECK (quantity > 0),
    CONSTRAINT shipment_item_unique_item UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180) NOT NULL,
    event_type varchar(80) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_description text NOT NULL,
    previous_value text,
    new_value text,
    event_occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_address varchar(100),
    request_identifier varchar(180),
    CONSTRAINT audit_event_type_valid CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_event_entity_valid CHECK (length(trim(entity_name)) > 0)
);

CREATE UNIQUE INDEX customer_address_default_shipping_idx
    ON customer_address (customer_id)
    WHERE is_default_shipping;

CREATE UNIQUE INDEX customer_address_default_billing_idx
    ON customer_address (customer_id)
    WHERE is_default_billing;

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id);

CREATE INDEX inventory_location_warehouse_active_idx
    ON inventory_location (warehouse_id, is_active);

CREATE INDEX product_category_parent_idx
    ON product_category (parent_category_id);

CREATE INDEX product_category_active_order_idx
    ON product_category (is_active, display_order, category_name);

CREATE INDEX product_category_name_lower_idx
    ON product_category (lower(category_name));

CREATE INDEX product_active_category_idx
    ON product (category_id, is_active);

CREATE INDEX product_price_range_idx
    ON product (unit_price, cost_price);

CREATE INDEX customer_order_customer_date_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_status_date_idx
    ON customer_order (order_status, created_at DESC);

CREATE INDEX customer_order_payment_status_idx
    ON customer_order (payment_status, fulfillment_status);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX payment_transaction_order_date_idx
    ON payment_transaction (order_id, created_at DESC);

CREATE INDEX payment_transaction_status_date_idx
    ON payment_transaction (transaction_status, processed_at DESC);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_warehouse_status_idx
    ON shipment (warehouse_id, shipment_status);

CREATE INDEX shipment_item_order_item_idx
    ON shipment_item (order_item_id);

CREATE INDEX audit_event_entity_date_idx
    ON audit_event (entity_name, entity_identifier, event_occurred_at DESC);

CREATE INDEX audit_event_actor_date_idx
    ON audit_event (actor_name, event_occurred_at DESC);

REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE inventory_location FROM PUBLIC;
REVOKE ALL ON TABLE product_category FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE customer_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_api;

GRANT SELECT ON TABLE warehouse, customer, customer_address, inventory_location, product_category, product, customer_order, order_item, payment_transaction, shipment, shipment_item, audit_event TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE warehouse, customer, customer_address, inventory_location, product_category, product, customer_order, order_item, payment_transaction, shipment, shipment_item TO app_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE customer, customer_address, customer_order, order_item, payment_transaction, shipment, shipment_item TO app_api;

GRANT INSERT ON TABLE audit_event TO app_api;
GRANT SELECT ON TABLE product_category, product, warehouse, inventory_location TO app_api;

GRANT USAGE, SELECT ON SEQUENCE warehouse_warehouse_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_location_location_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_category_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_order_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_item_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_payment_transaction_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_item_shipment_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE customer_order_order_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE order_item_order_item_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_payment_transaction_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE shipment_item_shipment_item_id_seq TO app_api;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_api;

GRANT app_readonly TO app_api;
GRANT app_writer TO app_owner;
GRANT app_readonly TO app_writer;
GRANT app_api TO app_owner;

GRANT ALL PRIVILEGES ON TABLE warehouse, customer, customer_address, inventory_location, product_category, product, customer_order, order_item, payment_transaction, shipment, shipment_item, audit_event TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;