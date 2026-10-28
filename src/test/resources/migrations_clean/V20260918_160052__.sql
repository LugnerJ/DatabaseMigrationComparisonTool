DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_line;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS organization;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_user;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_admin NOLOGIN;
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    display_name varchar(200) NOT NULL,
    tax_identifier varchar(80),
    default_currency char(3) NOT NULL DEFAULT 'USD',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_format
        CHECK (organization_code ~ '^[A-Z0-9][A-Z0-9_-]{2,39}$'),
    CONSTRAINT organization_currency_format
        CHECK (default_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    external_reference varchar(100) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(20) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    CONSTRAINT customer_external_reference_unique
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customer_status_allowed
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_email_format
        CHECK (position('@' IN email_address) > 1),
    CONSTRAINT customer_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    address_type varchar(20) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    CONSTRAINT customer_address_type_allowed
        CHECK (address_type IN ('billing', 'shipping', 'mailing', 'other')),
    CONSTRAINT customer_address_country_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_date_range
        CHECK (valid_until IS NULL OR valid_until >= valid_from)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    manager_email varchar(320),
    capacity_units bigint NOT NULL DEFAULT 0,
    is_operational boolean NOT NULL DEFAULT true,
    opened_at date,
    CONSTRAINT warehouse_code_unique
        UNIQUE (organization_id, warehouse_code),
    CONSTRAINT warehouse_country_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT warehouse_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_manager_email_format
        CHECK (manager_email IS NULL OR position('@' IN manager_email) > 1)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    product_description text,
    category_name varchar(120),
    unit_of_measure varchar(20) NOT NULL DEFAULT 'unit',
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    reorder_level bigint NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT product_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_range
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_reorder_level_nonnegative
        CHECK (reorder_level >= 0)
);

CREATE TABLE customer_order (
    order_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    CONSTRAINT customer_order_number_unique
        UNIQUE (organization_id, order_number),
    CONSTRAINT customer_order_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT customer_order_currency_format
        CHECK (order_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_total_consistency
        CHECK (
            total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE order_line (
    order_line_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    warehouse_id bigint REFERENCES warehouse (warehouse_id),
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    requested_ship_date date,
    CONSTRAINT order_line_number_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT order_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_line_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_line_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_line_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_line_fulfillment_status_allowed
        CHECK (fulfillment_status IN ('unfulfilled', 'allocated', 'packed', 'shipped', 'backordered'))
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse (warehouse_id),
    tracking_number varchar(120),
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'created',
    shipping_method varchar(80),
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0.00,
    recipient_name varchar(200) NOT NULL,
    recipient_address text NOT NULL,
    CONSTRAINT shipment_status_allowed
        CHECK (shipment_status IN ('created', 'packed', 'shipped', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipment_shipping_cost_nonnegative
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_delivery_sequence
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE payment (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_name varchar(100),
    provider_transaction_id varchar(160),
    authorized_at timestamptz,
    captured_at timestamptz,
    refunded_at timestamptz,
    CONSTRAINT payment_method_allowed
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'wallet')),
    CONSTRAINT payment_status_allowed
        CHECK (payment_status IN ('authorized', 'captured', 'partially_refunded', 'refunded', 'failed')),
    CONSTRAINT payment_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    order_id bigint REFERENCES customer_order (order_id),
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'issued',
    invoice_currency char(3) NOT NULL DEFAULT 'USD',
    issued_on date NOT NULL DEFAULT CURRENT_DATE,
    due_on date NOT NULL,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    billing_address text NOT NULL,
    CONSTRAINT invoice_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_status_allowed
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoice_due_date_valid
        CHECK (due_on >= issued_on),
    CONSTRAINT invoice_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND paid_amount >= 0
        ),
    CONSTRAINT invoice_total_consistency
        CHECK (total_amount = subtotal_amount + tax_amount),
    CONSTRAINT invoice_paid_amount_limit
        CHECK (paid_amount <= total_amount)
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice (invoice_id),
    product_id bigint REFERENCES product (product_id),
    line_number integer NOT NULL,
    description varchar(300) NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT invoice_line_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint REFERENCES organization (organization_id),
    actor_role varchar(120) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(120),
    source_ip_address varchar(64),
    event_summary varchar(500) NOT NULL,
    event_details text,
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_entity_type_nonempty
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT audit_actor_role_nonempty
        CHECK (length(trim(actor_role)) > 0)
);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO migration_user;

GRANT SELECT ON organization TO app_readonly;
GRANT SELECT ON customer TO app_readonly;
GRANT SELECT ON customer_address TO app_readonly;
GRANT SELECT ON warehouse TO app_readonly;
GRANT SELECT ON product TO app_readonly;
GRANT SELECT ON customer_order TO app_readonly;
GRANT SELECT ON order_line TO app_readonly;
GRANT SELECT ON shipment TO app_readonly;
GRANT SELECT ON payment TO app_readonly;
GRANT SELECT ON invoice TO app_readonly;
GRANT SELECT ON invoice_line TO app_readonly;
GRANT SELECT ON audit_event TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON organization TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON warehouse TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_line TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_line TO app_writer;
GRANT SELECT, INSERT, UPDATE ON audit_event TO app_writer;

GRANT ALL PRIVILEGES ON organization TO app_admin;
GRANT ALL PRIVILEGES ON customer TO app_admin;
GRANT ALL PRIVILEGES ON customer_address TO app_admin;
GRANT ALL PRIVILEGES ON warehouse TO app_admin;
GRANT ALL PRIVILEGES ON product TO app_admin;
GRANT ALL PRIVILEGES ON customer_order TO app_admin;
GRANT ALL PRIVILEGES ON order_line TO app_admin;
GRANT ALL PRIVILEGES ON shipment TO app_admin;
GRANT ALL PRIVILEGES ON payment TO app_admin;
GRANT ALL PRIVILEGES ON invoice TO app_admin;
GRANT ALL PRIVILEGES ON invoice_line TO app_admin;
GRANT ALL PRIVILEGES ON audit_event TO app_admin;

GRANT app_readonly TO reporting_user;
GRANT app_writer TO application_user;
GRANT app_admin TO migration_user;

REVOKE INSERT, UPDATE, DELETE ON audit_event FROM app_readonly;
REVOKE DELETE ON organization FROM app_writer;
REVOKE DELETE ON customer FROM app_writer;
REVOKE DELETE ON product FROM app_writer;
REVOKE DELETE ON customer_order FROM app_writer;
REVOKE DELETE ON invoice FROM app_writer;