DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS organization;
DROP TABLE IF EXISTS app_setting;
DROP SEQUENCE IF EXISTS audit_event_id_seq;
DROP SEQUENCE IF EXISTS payment_transaction_id_seq;
DROP SEQUENCE IF EXISTS shipment_item_id_seq;
DROP SEQUENCE IF EXISTS shipment_id_seq;
DROP SEQUENCE IF EXISTS order_item_id_seq;
DROP SEQUENCE IF EXISTS customer_order_id_seq;
DROP SEQUENCE IF EXISTS product_id_seq;
DROP SEQUENCE IF EXISTS warehouse_id_seq;
DROP SEQUENCE IF EXISTS customer_address_id_seq;
DROP SEQUENCE IF EXISTS customer_id_seq;
DROP SEQUENCE IF EXISTS organization_id_seq;
DROP SEQUENCE IF EXISTS app_setting_id_seq;
DROP TYPE IF EXISTS payment_status;
DROP TYPE IF EXISTS order_status;
DROP TYPE IF EXISTS shipment_status;
DROP TYPE IF EXISTS customer_status;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TYPE customer_status AS ENUM (
    'active',
    'inactive',
    'suspended',
    'archived'
);

CREATE TYPE order_status AS ENUM (
    'draft',
    'pending',
    'confirmed',
    'processing',
    'completed',
    'cancelled'
);

CREATE TYPE payment_status AS ENUM (
    'initiated',
    'authorized',
    'captured',
    'failed',
    'refunded',
    'partially_refunded'
);

CREATE TYPE shipment_status AS ENUM (
    'pending',
    'packed',
    'dispatched',
    'in_transit',
    'delivered',
    'returned'
);

CREATE TABLE organization (
    organization_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    tax_identifier varchar(80),
    active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_nonempty CHECK (length(trim(organization_code)) > 0),
    CONSTRAINT organization_legal_name_nonempty CHECK (length(trim(legal_name)) > 0)
);

CREATE TABLE customer (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE CASCADE,
    external_reference varchar(100),
    email varchar(320) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    status customer_status NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    profile json,
    CONSTRAINT customer_email_nonempty CHECK (length(trim(email)) > 3),
    CONSTRAINT customer_first_name_nonempty CHECK (length(trim(first_name)) > 0),
    CONSTRAINT customer_last_name_nonempty CHECK (length(trim(last_name)) > 0),
    CONSTRAINT customer_login_after_registration CHECK (
        last_login_at IS NULL OR last_login_at >= registered_at
    ),
    CONSTRAINT customer_external_reference_unique UNIQUE (
        organization_id,
        external_reference
    )
);

CREATE TABLE customer_address (
    customer_address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id) ON DELETE CASCADE,
    address_label varchar(80) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_label_nonempty CHECK (length(trim(address_label)) > 0),
    CONSTRAINT customer_address_country_code_valid CHECK (
        country_code = upper(country_code) AND length(country_code) = 2
    ),
    CONSTRAINT customer_address_postal_code_nonempty CHECK (length(trim(postal_code)) > 0)
);

CREATE TABLE warehouse (
    warehouse_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE CASCADE,
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_code_nonempty CHECK (length(trim(warehouse_code)) > 0),
    CONSTRAINT warehouse_name_nonempty CHECK (length(trim(warehouse_name)) > 0),
    CONSTRAINT warehouse_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_country_code_valid CHECK (
        country_code = upper(country_code) AND length(country_code) = 2
    ),
    CONSTRAINT warehouse_code_unique UNIQUE (organization_id, warehouse_code)
);

CREATE TABLE product (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE CASCADE,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(18, 4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(14, 3),
    active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_nonempty CHECK (length(trim(sku)) > 0),
    CONSTRAINT product_name_nonempty CHECK (length(trim(product_name)) > 0),
    CONSTRAINT product_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT product_weight_nonnegative CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT product_currency_valid CHECK (
        currency_code = upper(currency_code) AND length(currency_code) = 3
    ),
    CONSTRAINT product_sku_unique UNIQUE (organization_id, sku)
);

CREATE TABLE customer_order (
    customer_order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id) ON DELETE CASCADE,
    customer_id bigint NOT NULL REFERENCES customer (customer_id) ON DELETE RESTRICT,
    billing_address_id bigint REFERENCES customer_address (customer_address_id) ON DELETE RESTRICT,
    shipping_address_id bigint REFERENCES customer_address (customer_address_id) ON DELETE RESTRICT,
    order_number varchar(60) NOT NULL,
    status order_status NOT NULL DEFAULT 'draft',
    subtotal numeric(18, 4) NOT NULL DEFAULT 0,
    discount_total numeric(18, 4) NOT NULL DEFAULT 0,
    tax_total numeric(18, 4) NOT NULL DEFAULT 0,
    shipping_total numeric(18, 4) NOT NULL DEFAULT 0,
    grand_total numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    completed_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_number_nonempty CHECK (length(trim(order_number)) > 0),
    CONSTRAINT customer_order_subtotal_nonnegative CHECK (subtotal >= 0),
    CONSTRAINT customer_order_discount_nonnegative CHECK (discount_total >= 0),
    CONSTRAINT customer_order_tax_nonnegative CHECK (tax_total >= 0),
    CONSTRAINT customer_order_shipping_nonnegative CHECK (shipping_total >= 0),
    CONSTRAINT customer_order_grand_total_nonnegative CHECK (grand_total >= 0),
    CONSTRAINT customer_order_currency_valid CHECK (
        currency_code = upper(currency_code) AND length(currency_code) = 3
    ),
    CONSTRAINT customer_order_total_consistent CHECK (
        grand_total = subtotal - discount_total + tax_total + shipping_total
    ),
    CONSTRAINT customer_order_completion_consistent CHECK (
        completed_at IS NULL OR placed_at IS NOT NULL AND completed_at >= placed_at
    ),
    CONSTRAINT customer_order_number_unique UNIQUE (organization_id, order_number)
);

CREATE TABLE order_item (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_order_id bigint NOT NULL REFERENCES customer_order (customer_order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product (product_id) ON DELETE RESTRICT,
    item_sequence integer NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    quantity numeric(14, 3) NOT NULL,
    unit_price numeric(18, 4) NOT NULL,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    line_total numeric(18, 4) NOT NULL,
    metadata json,
    CONSTRAINT order_item_sequence_positive CHECK (item_sequence > 0),
    CONSTRAINT order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_item_line_total_nonnegative CHECK (line_total >= 0),
    CONSTRAINT order_item_sequence_unique UNIQUE (customer_order_id, item_sequence)
);

CREATE TABLE shipment (
    shipment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_order_id bigint NOT NULL REFERENCES customer_order (customer_order_id) ON DELETE CASCADE,
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id) ON DELETE RESTRICT,
    shipment_number varchar(70) NOT NULL UNIQUE,
    status shipment_status NOT NULL DEFAULT 'pending',
    carrier_name varchar(120),
    tracking_number varchar(160),
    dispatched_at timestamptz,
    delivered_at timestamptz,
    shipping_address_snapshot json NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_number_nonempty CHECK (length(trim(shipment_number)) > 0),
    CONSTRAINT shipment_tracking_consistency CHECK (
        tracking_number IS NULL OR length(trim(tracking_number)) > 0
    ),
    CONSTRAINT shipment_delivery_consistency CHECK (
        delivered_at IS NULL OR dispatched_at IS NOT NULL AND delivered_at >= dispatched_at
    )
);

CREATE TABLE shipment_item (
    shipment_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment (shipment_id) ON DELETE CASCADE,
    order_item_id bigint NOT NULL REFERENCES order_item (order_item_id) ON DELETE RESTRICT,
    quantity numeric(14, 3) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT shipment_item_unique UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment_transaction (
    payment_transaction_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_order_id bigint NOT NULL REFERENCES customer_order (customer_order_id) ON DELETE CASCADE,
    provider_name varchar(100) NOT NULL,
    provider_transaction_id varchar(180) NOT NULL,
    status payment_status NOT NULL DEFAULT 'initiated',
    amount numeric(18, 4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    response_payload json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_provider_nonempty CHECK (length(trim(provider_name)) > 0),
    CONSTRAINT payment_provider_transaction_nonempty CHECK (
        length(trim(provider_transaction_id)) > 0
    ),
    CONSTRAINT payment_amount_positive CHECK (amount > 0),
    CONSTRAINT payment_currency_valid CHECK (
        currency_code = upper(currency_code) AND length(currency_code) = 3
    ),
    CONSTRAINT payment_provider_transaction_unique UNIQUE (
        provider_name,
        provider_transaction_id
    )
);

CREATE TABLE audit_event (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organization_id bigint REFERENCES organization (organization_id) ON DELETE SET NULL,
    actor_name varchar(160) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(180),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_actor_nonempty CHECK (length(trim(actor_name)) > 0),
    CONSTRAINT audit_event_type_nonempty CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_entity_type_nonempty CHECK (length(trim(entity_type)) > 0)
);

CREATE TABLE app_setting (
    setting_key varchar(160) PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    updated_by varchar(160) NOT NULL,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_setting_key_nonempty CHECK (length(trim(setting_key)) > 0),
    CONSTRAINT app_setting_updated_by_nonempty CHECK (length(trim(updated_by)) > 0)
);

CREATE INDEX customer_organization_status_idx
    ON customer (organization_id, status);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email));

CREATE INDEX customer_address_customer_default_idx
    ON customer_address (customer_id, is_default);

CREATE INDEX warehouse_organization_active_idx
    ON warehouse (organization_id, active);

CREATE INDEX product_organization_active_idx
    ON product (organization_id, active);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_status_created_idx
    ON customer_order (organization_id, status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (customer_order_id, status);

CREATE INDEX payment_order_status_idx
    ON payment_transaction (customer_order_id, status);

CREATE INDEX audit_organization_occurred_idx
    ON audit_event (organization_id, occurred_at DESC);

REVOKE ALL ON TABLE organization, customer, customer_address, warehouse, product,
    customer_order, order_item, shipment, shipment_item, payment_transaction,
    audit_event, app_setting FROM PUBLIC;

GRANT USAGE ON TYPE customer_status, order_status, payment_status, shipment_status
    TO application_user;

GRANT SELECT, INSERT, UPDATE ON TABLE organization, customer, customer_address,
    warehouse, product, customer_order, order_item, shipment, shipment_item,
    payment_transaction, audit_event TO application_user;

GRANT SELECT ON TABLE organization, customer, customer_address, warehouse, product,
    customer_order, order_item, shipment, shipment_item, payment_transaction,
    audit_event TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_setting TO migration_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_owner;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM reporting_user;
REVOKE UPDATE, DELETE ON TABLE organization, customer, customer_address, warehouse,
    product, customer_order, order_item, shipment, shipment_item,
    payment_transaction FROM reporting_user;