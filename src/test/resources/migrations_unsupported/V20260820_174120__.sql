DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS inventory_reservation;
DROP TABLE IF EXISTS sales_order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS inventory_item;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS audit_event;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE application_setting (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(180) NOT NULL,
    setting_value text NOT NULL,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_key_unique UNIQUE (setting_key),
    CONSTRAINT application_setting_key_nonempty
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_setting_value_nonempty
        CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    opened_on date NOT NULL DEFAULT CURRENT_DATE,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_code_unique UNIQUE (warehouse_code),
    CONSTRAINT warehouse_name_unique UNIQUE (warehouse_name),
    CONSTRAINT warehouse_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    customer_number varchar(32) NOT NULL,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    CONSTRAINT customer_number_unique UNIQUE (customer_number),
    CONSTRAINT customer_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_currency_valid
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_email_nonempty
        CHECK (length(btrim(email)) > 3)
);

CREATE UNIQUE INDEX customer_email_unique
    ON customer (lower(email));

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    address_type varchar(24) NOT NULL,
    recipient_name varchar(180) NOT NULL,
    street_line_one varchar(240) NOT NULL,
    street_line_two varchar(240),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_address_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_recipient_nonempty
        CHECK (length(btrim(recipient_name)) > 0)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL,
    product_name varchar(220) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_of_measure varchar(20) NOT NULL DEFAULT 'each',
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_unique UNIQUE (sku),
    CONSTRAINT product_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_reorder_level_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT product_name_nonempty
        CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE inventory_item (
    inventory_item_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL
        REFERENCES warehouse(warehouse_id),
    product_id bigint NOT NULL
        REFERENCES product(product_id),
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    quantity_damaged integer NOT NULL DEFAULT 0,
    bin_code varchar(60),
    last_counted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_item_location_unique
        UNIQUE (warehouse_id, product_id),
    CONSTRAINT inventory_quantity_on_hand_valid
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_quantity_reserved_valid
        CHECK (quantity_reserved >= 0),
    CONSTRAINT inventory_quantity_damaged_valid
        CHECK (quantity_damaged >= 0),
    CONSTRAINT inventory_reserved_capacity_valid
        CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_damaged_capacity_valid
        CHECK (quantity_damaged <= quantity_on_hand)
);

CREATE TABLE sales_order (
    sales_order_id bigserial PRIMARY KEY,
    order_number varchar(40) NOT NULL,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    billing_address_id bigint
        REFERENCES customer_address(address_id),
    shipping_address_id bigint
        REFERENCES customer_address(address_id),
    order_status varchar(24) NOT NULL DEFAULT 'draft',
    payment_status varchar(24) NOT NULL DEFAULT 'unpaid',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_total numeric(14,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(14,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_number_unique UNIQUE (order_number),
    CONSTRAINT sales_order_status_valid
        CHECK (order_status IN
            ('draft', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT sales_order_payment_status_valid
        CHECK (payment_status IN
            ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT sales_order_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT sales_order_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT sales_order_discount_nonnegative
        CHECK (discount_total >= 0),
    CONSTRAINT sales_order_tax_nonnegative
        CHECK (tax_total >= 0),
    CONSTRAINT sales_order_shipping_nonnegative
        CHECK (shipping_total >= 0),
    CONSTRAINT sales_order_grand_total_nonnegative
        CHECK (grand_total >= 0),
    CONSTRAINT sales_order_total_formula
        CHECK (
            grand_total =
            subtotal - discount_total + tax_total + shipping_total
        )
);

CREATE TABLE sales_order_item (
    sales_order_item_id bigserial PRIMARY KEY,
    sales_order_id bigint NOT NULL
        REFERENCES sales_order(sales_order_id),
    product_id bigint NOT NULL
        REFERENCES product(product_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_item_line_unique
        UNIQUE (sales_order_id, line_number),
    CONSTRAINT sales_order_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT sales_order_item_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT sales_order_item_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT sales_order_item_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT sales_order_item_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT sales_order_item_total_formula
        CHECK (
            line_total =
            (quantity * unit_price) - discount_amount + tax_amount
        )
);

CREATE TABLE inventory_reservation (
    reservation_id bigserial PRIMARY KEY,
    inventory_item_id bigint NOT NULL
        REFERENCES inventory_item(inventory_item_id),
    sales_order_item_id bigint
        REFERENCES sales_order_item(sales_order_item_id),
    reservation_reference varchar(80) NOT NULL,
    quantity integer NOT NULL,
    status varchar(24) NOT NULL DEFAULT 'reserved',
    reserved_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    released_at timestamptz,
    CONSTRAINT inventory_reservation_reference_unique
        UNIQUE (reservation_reference),
    CONSTRAINT inventory_reservation_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT inventory_reservation_status_valid
        CHECK (status IN ('reserved', 'released', 'fulfilled', 'expired')),
    CONSTRAINT inventory_reservation_release_consistency
        CHECK (
            (status = 'reserved' AND released_at IS NULL)
            OR
            (status IN ('released', 'fulfilled', 'expired')
             AND released_at IS NOT NULL)
        )
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    shipment_number varchar(48) NOT NULL,
    sales_order_id bigint NOT NULL
        REFERENCES sales_order(sales_order_id),
    warehouse_id bigint NOT NULL
        REFERENCES warehouse(warehouse_id),
    carrier_name varchar(120),
    service_level varchar(80),
    tracking_number varchar(160),
    shipment_status varchar(24) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_number_unique
        UNIQUE (shipment_number),
    CONSTRAINT shipment_tracking_unique
        UNIQUE (tracking_number),
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN
            ('pending', 'packed', 'shipped', 'delivered', 'returned', 'cancelled')),
    CONSTRAINT shipment_delivery_sequence
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL
        REFERENCES shipment(shipment_id),
    sales_order_item_id bigint NOT NULL
        REFERENCES sales_order_item(sales_order_item_id),
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT shipment_item_unique
        UNIQUE (shipment_id, sales_order_item_id)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(180) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_id varchar(120),
    request_reference varchar(120),
    event_summary text NOT NULL,
    event_payload text,
    severity varchar(16) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_event_severity_valid
        CHECK (severity IN
            ('debug', 'info', 'notice', 'warning', 'error', 'critical')),
    CONSTRAINT audit_event_actor_nonempty
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_summary_nonempty
        CHECK (length(btrim(event_summary)) > 0)
);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type, is_primary);

CREATE INDEX product_category_active_idx
    ON product (category_name, is_active, product_name);

CREATE INDEX inventory_item_product_idx
    ON inventory_item (product_id, warehouse_id);

CREATE INDEX inventory_reservation_status_idx
    ON inventory_reservation (status, reserved_at);

CREATE INDEX sales_order_customer_status_idx
    ON sales_order (customer_id, order_status, created_at);

CREATE INDEX sales_order_item_product_idx
    ON sales_order_item (product_id, sales_order_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (sales_order_id, shipment_status, created_at);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_id, event_time DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT ON application_setting TO app_reader;
GRANT SELECT ON warehouse TO app_reader;
GRANT SELECT ON customer TO app_reader;
GRANT SELECT ON customer_address TO app_reader;
GRANT SELECT ON product TO app_reader;
GRANT SELECT ON inventory_item TO app_reader;
GRANT SELECT ON inventory_reservation TO app_reader;
GRANT SELECT ON sales_order TO app_reader;
GRANT SELECT ON sales_order_item TO app_reader;
GRANT SELECT ON shipment TO app_reader;
GRANT SELECT ON shipment_item TO app_reader;
GRANT SELECT ON audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON application_setting TO app_writer;
GRANT SELECT, INSERT, UPDATE ON warehouse TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON inventory_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON inventory_reservation TO app_writer;
GRANT SELECT, INSERT, UPDATE ON sales_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON sales_order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_item TO app_writer;
GRANT INSERT ON audit_event TO app_writer;

GRANT SELECT ON customer TO app_reporting;
GRANT SELECT ON customer_address TO app_reporting;
GRANT SELECT ON product TO app_reporting;
GRANT SELECT ON inventory_item TO app_reporting;
GRANT SELECT ON inventory_reservation TO app_reporting;
GRANT SELECT ON sales_order TO app_reporting;
GRANT SELECT ON sales_order_item TO app_reporting;
GRANT SELECT ON shipment TO app_reporting;
GRANT SELECT ON shipment_item TO app_reporting;
GRANT SELECT ON warehouse TO app_reporting;
GRANT SELECT ON audit_event TO app_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporting;