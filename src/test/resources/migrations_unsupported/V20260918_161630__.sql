DROP VIEW IF EXISTS audit_event;
DROP VIEW IF EXISTS shipment_tracking;
DROP VIEW IF EXISTS invoice_summary;
DROP MATERIALIZED VIEW IF EXISTS audit_event;
DROP MATERIALIZED VIEW IF EXISTS shipment_tracking;
DROP MATERIALIZED VIEW IF EXISTS invoice_summary;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS sales_region;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS fulfillment_user;
DROP ROLE IF EXISTS application_user;

CREATE USER application_user
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT
NOREPLICATION
NOBYPASSRLS;

CREATE USER fulfillment_user
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT
NOREPLICATION
NOBYPASSRLS;

CREATE USER reporting_user
WITH PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT
NOREPLICATION
NOBYPASSRLS;

CREATE TABLE sales_region (
    region_id bigint PRIMARY KEY,
    region_code varchar(32) NOT NULL UNIQUE,
    region_name varchar(160) NOT NULL,
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_region_code_nonempty
        CHECK (length(btrim(region_code)) > 0),
    CONSTRAINT sales_region_name_nonempty
        CHECK (length(btrim(region_name)) > 0)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    region_id bigint NOT NULL REFERENCES sales_region(region_id),
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    locality varchar(120) NOT NULL,
    postal_code varchar(24) NOT NULL,
    capacity_units integer NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_positive
        CHECK (capacity_units > 0),
    CONSTRAINT warehouse_code_nonempty
        CHECK (length(btrim(warehouse_code)) > 0)
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    region_id bigint REFERENCES sales_region(region_id),
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(220) NOT NULL,
    display_name varchar(180) NOT NULL,
    email_address varchar(320) NOT NULL,
    telephone_number varchar(40),
    tax_identifier varchar(80),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_allowed
        CHECK (customer_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_email_nonempty
        CHECK (length(btrim(email_address)) > 3)
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type varchar(24) NOT NULL,
    recipient_name varchar(180) NOT NULL,
    street_address varchar(240) NOT NULL,
    locality varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_allowed
        CHECK (address_type IN ('billing', 'shipping', 'registered')),
    CONSTRAINT customer_address_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(220) NOT NULL,
    description text,
    unit_of_measure varchar(24) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_reorder_level_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT product_sku_nonempty
        CHECK (length(btrim(sku)) > 0)
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    billing_address_id bigint REFERENCES customer_address(address_id),
    invoice_number varchar(48) NOT NULL UNIQUE,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(16,2) NOT NULL DEFAULT 0,
    tax_total numeric(16,2) NOT NULL DEFAULT 0,
    discount_total numeric(16,2) NOT NULL DEFAULT 0,
    grand_total numeric(16,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_status_allowed
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_amounts_nonnegative
        CHECK (
            subtotal >= 0
            AND tax_total >= 0
            AND discount_total >= 0
            AND grand_total >= 0
        ),
    CONSTRAINT invoice_dates_ordered
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at)
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    line_number integer NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(16,2) NOT NULL,
    line_description varchar(240),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoice_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT invoice_line_invoice_number_unique
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    invoice_id bigint REFERENCES invoice(invoice_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    tracking_reference varchar(96) UNIQUE,
    shipment_status varchar(24) NOT NULL DEFAULT 'pending',
    carrier_name varchar(120),
    service_level varchar(80),
    package_count integer NOT NULL DEFAULT 1,
    total_weight_kg numeric(12,3) NOT NULL DEFAULT 0,
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_allowed
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipment_package_count_positive
        CHECK (package_count > 0),
    CONSTRAINT shipment_weight_nonnegative
        CHECK (total_weight_kg >= 0),
    CONSTRAINT shipment_delivery_after_shipping
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_item (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity numeric(14,3) NOT NULL,
    picked_at timestamptz,
    packed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT shipment_item_packing_order
        CHECK (packed_at IS NULL OR picked_at IS NULL OR packed_at >= picked_at),
    CONSTRAINT shipment_item_product_unique
        UNIQUE (shipment_id, product_id)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(160) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    action_name varchar(80) NOT NULL,
    request_identifier varchar(120),
    source_address varchar(120),
    event_payload json,
    severity varchar(16) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_event_severity_allowed
        CHECK (severity IN ('debug', 'info', 'warning', 'error', 'critical')),
    CONSTRAINT audit_event_actor_nonempty
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_event_action_nonempty
        CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX idx_warehouse_region_id
    ON warehouse (region_id);

CREATE INDEX idx_customer_region_status
    ON customer (region_id, customer_status);

CREATE INDEX idx_customer_address_customer_type
    ON customer_address (customer_id, address_type);

CREATE INDEX idx_product_active_name
    ON product (active, product_name);

CREATE INDEX idx_invoice_customer_status_date
    ON invoice (customer_id, invoice_status, issued_at);

CREATE INDEX idx_invoice_line_product_id
    ON invoice_line (product_id);

CREATE INDEX idx_shipment_customer_status
    ON shipment (customer_id, shipment_status);

CREATE INDEX idx_shipment_warehouse_status
    ON shipment (warehouse_id, shipment_status);

CREATE INDEX idx_shipment_item_product_id
    ON shipment_item (product_id);

CREATE INDEX idx_audit_event_entity_timestamp
    ON audit_event (entity_type, entity_identifier, event_timestamp DESC);

REVOKE ALL ON TABLE sales_region FROM PUBLIC;
REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO fulfillment_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO application_user;
GRANT SELECT ON TABLE sales_region TO application_user;
GRANT SELECT ON TABLE product TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_line TO application_user;
GRANT SELECT ON TABLE shipment TO application_user;
GRANT SELECT ON TABLE shipment_item TO application_user;
GRANT INSERT ON TABLE audit_event TO application_user;

GRANT SELECT ON TABLE sales_region TO fulfillment_user;
GRANT SELECT ON TABLE warehouse TO fulfillment_user;
GRANT SELECT ON TABLE customer TO fulfillment_user;
GRANT SELECT ON TABLE customer_address TO fulfillment_user;
GRANT SELECT ON TABLE product TO fulfillment_user;
GRANT SELECT ON TABLE invoice TO fulfillment_user;
GRANT SELECT ON TABLE invoice_line TO fulfillment_user;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment TO fulfillment_user;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_item TO fulfillment_user;
GRANT INSERT ON TABLE audit_event TO fulfillment_user;

GRANT SELECT ON TABLE sales_region TO reporting_user;
GRANT SELECT ON TABLE warehouse TO reporting_user;
GRANT SELECT ON TABLE customer TO reporting_user;
GRANT SELECT ON TABLE customer_address TO reporting_user;
GRANT SELECT ON TABLE product TO reporting_user;
GRANT SELECT ON TABLE invoice TO reporting_user;
GRANT SELECT ON TABLE invoice_line TO reporting_user;
GRANT SELECT ON TABLE shipment TO reporting_user;
GRANT SELECT ON TABLE shipment_item TO reporting_user;
GRANT SELECT ON TABLE audit_event TO reporting_user;

GRANT SELECT (
    customer_id,
    external_reference,
    legal_name,
    display_name,
    customer_status,
    created_at
) ON TABLE customer TO reporting_user;

GRANT SELECT (
    invoice_id,
    customer_id,
    invoice_number,
    invoice_status,
    issued_at,
    due_at,
    currency_code,
    subtotal,
    tax_total,
    discount_total,
    grand_total
) ON TABLE invoice TO reporting_user;

GRANT SELECT (
    shipment_id,
    invoice_id,
    warehouse_id,
    customer_id,
    tracking_reference,
    shipment_status,
    shipped_at,
    delivered_at
) ON TABLE shipment TO reporting_user;

GRANT INSERT (
    audit_event_id,
    actor_name,
    entity_type,
    entity_identifier,
    action_name,
    request_identifier,
    source_address,
    event_payload,
    severity
) ON TABLE audit_event TO application_user;

GRANT INSERT (
    audit_event_id,
    actor_name,
    entity_type,
    entity_identifier,
    action_name,
    request_identifier,
    source_address,
    event_payload,
    severity
) ON TABLE audit_event TO fulfillment_user;

GRANT UPDATE (
    shipment_status,
    tracking_reference,
    carrier_name,
    service_level,
    package_count,
    total_weight_kg,
    shipped_at,
    delivered_at,
    updated_at
) ON TABLE shipment TO fulfillment_user;

GRANT UPDATE (
    picked_at,
    packed_at
) ON TABLE shipment_item TO fulfillment_user;