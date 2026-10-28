DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS sales_region;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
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

CREATE TABLE sales_region (
    region_id bigserial PRIMARY KEY,
    region_code varchar(20) NOT NULL UNIQUE,
    region_name varchar(120) NOT NULL,
    manager_name varchar(160),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_region_code_nonempty
        CHECK (length(btrim(region_code)) > 0),
    CONSTRAINT sales_region_name_nonempty
        CHECK (length(btrim(region_name)) > 0)
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    region_id bigint NOT NULL REFERENCES sales_region(region_id),
    warehouse_code varchar(30) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    street_address text NOT NULL,
    city varchar(100) NOT NULL,
    postal_code varchar(30) NOT NULL,
    capacity_units numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_code_nonempty
        CHECK (length(btrim(warehouse_code)) > 0)
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    customer_number varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    display_name varchar(200) NOT NULL,
    email_address varchar(320),
    telephone_number varchar(60),
    tax_identifier varchar(80),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_number_nonempty
        CHECK (length(btrim(customer_number)) > 0),
    CONSTRAINT customer_name_nonempty
        CHECK (length(btrim(legal_name)) > 0)
);

CREATE TABLE customer_address (
    customer_address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type varchar(30) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    street_line_one varchar(240) NOT NULL,
    street_line_two varchar(240),
    city varchar(120) NOT NULL,
    state_or_province varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_valid
        CHECK (length(btrim(country_code)) = 2)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    product_category varchar(120) NOT NULL,
    unit_of_measure varchar(30) NOT NULL DEFAULT 'each',
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_sku_nonempty
        CHECK (length(btrim(sku)) > 0)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    shipment_number varchar(50) NOT NULL UNIQUE,
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    carrier_name varchar(120),
    tracking_number varchar(160),
    requested_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0,
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipment_shipping_cost_nonnegative
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_delivery_sequence_valid
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    warehouse_bin varchar(80),
    picked_at timestamptz,
    packed_at timestamptz,
    CONSTRAINT shipment_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT shipment_item_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT shipment_item_packing_sequence_valid
        CHECK (
            packed_at IS NULL
            OR picked_at IS NULL
            OR packed_at >= picked_at
        ),
    CONSTRAINT shipment_item_unique_product
        UNIQUE (shipment_id, product_id)
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    invoice_number varchar(60) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'open',
    issued_on date NOT NULL DEFAULT CURRENT_DATE,
    due_on date NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    discount_total numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_status_valid
        CHECK (invoice_status IN ('draft', 'open', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_due_date_valid
        CHECK (due_on >= issued_on),
    CONSTRAINT invoice_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT invoice_tax_total_nonnegative
        CHECK (tax_total >= 0),
    CONSTRAINT invoice_discount_total_nonnegative
        CHECK (discount_total >= 0),
    CONSTRAINT invoice_total_nonnegative
        CHECK (total_amount >= 0)
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    line_number integer NOT NULL,
    description varchar(300) NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_subtotal_nonnegative
        CHECK (line_subtotal >= 0),
    CONSTRAINT invoice_line_tax_nonnegative
        CHECK (line_tax >= 0),
    CONSTRAINT invoice_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_unique_number
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE payment (
    payment_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    payment_reference varchar(100) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'received',
    amount numeric(18,2) NOT NULL,
    received_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cleared_at timestamptz,
    payer_note text,
    CONSTRAINT payment_method_valid
        CHECK (payment_method IN ('bank_transfer', 'card', 'cash', 'check', 'credit')),
    CONSTRAINT payment_status_valid
        CHECK (payment_status IN ('pending', 'received', 'cleared', 'reversed')),
    CONSTRAINT payment_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_cleared_sequence_valid
        CHECK (
            cleared_at IS NULL
            OR cleared_at >= received_at
        )
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(100) NOT NULL,
    entity_id bigint,
    action_name varchar(40) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    summary text NOT NULL,
    previous_value text,
    new_value text,
    CONSTRAINT audit_event_action_valid
        CHECK (action_name IN ('create', 'update', 'delete', 'approve', 'cancel', 'login')),
    CONSTRAINT audit_event_entity_nonempty
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_event_summary_nonempty
        CHECK (length(btrim(summary)) > 0)
);

CREATE INDEX customer_address_customer_idx
    ON customer_address(customer_id);

CREATE INDEX shipment_customer_status_idx
    ON shipment(customer_id, shipment_status);

CREATE INDEX shipment_item_product_idx
    ON shipment_item(product_id);

CREATE INDEX invoice_customer_status_idx
    ON invoice(customer_id, invoice_status);

CREATE INDEX invoice_due_date_idx
    ON invoice(due_on);

CREATE INDEX payment_invoice_status_idx
    ON payment(invoice_id, payment_status);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event(entity_name, entity_id, event_time);

REVOKE ALL PRIVILEGES ON TABLE
    sales_region,
    warehouse,
    customer,
    customer_address,
    product,
    shipment,
    shipment_item,
    invoice,
    invoice_line,
    payment,
    audit_event
FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE
    sales_region,
    warehouse,
    customer,
    customer_address,
    product,
    shipment,
    shipment_item,
    invoice,
    invoice_line,
    payment,
    audit_event
TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    sales_region,
    warehouse,
    customer,
    customer_address,
    product,
    shipment,
    shipment_item,
    invoice,
    invoice_line,
    payment,
    audit_event
TO app_writer;

GRANT SELECT ON TABLE
    sales_region,
    warehouse,
    customer,
    customer_address,
    product,
    shipment,
    shipment_item,
    invoice,
    invoice_line,
    payment,
    audit_event
TO app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;