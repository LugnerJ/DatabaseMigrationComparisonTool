DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS sales_region;
DROP TABLE IF EXISTS currency_rate;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE currency_rate (
    currency_code character varying(3) NOT NULL,
    effective_on date NOT NULL,
    rate_to_base numeric(20,8) NOT NULL,
    source_name character varying(120) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (currency_code, effective_on),
    CONSTRAINT currency_rate_code_not_blank
        CHECK (length(btrim(currency_code)) = 3),
    CONSTRAINT currency_rate_positive
        CHECK (rate_to_base > 0)
);

CREATE TABLE sales_region (
    region_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    region_code character varying(20) NOT NULL UNIQUE,
    region_name character varying(120) NOT NULL,
    manager_name character varying(160),
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_region_code_not_blank
        CHECK (length(btrim(region_code)) > 0),
    CONSTRAINT sales_region_name_not_blank
        CHECK (length(btrim(region_name)) > 0)
);

CREATE TABLE customer (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    external_reference character varying(80) NOT NULL UNIQUE,
    legal_name character varying(240) NOT NULL,
    display_name character varying(180) NOT NULL,
    email_address character varying(320),
    phone_number character varying(40),
    region_id bigint REFERENCES sales_region(region_id),
    preferred_currency character varying(3) NOT NULL DEFAULT 'USD',
    status character varying(20) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    metadata jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_external_reference_not_blank
        CHECK (length(btrim(external_reference)) > 0),
    CONSTRAINT customer_legal_name_not_blank
        CHECK (length(btrim(legal_name)) > 0),
    CONSTRAINT customer_display_name_not_blank
        CHECK (length(btrim(display_name)) > 0),
    CONSTRAINT customer_status_valid
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_currency_valid
        CHECK (length(btrim(preferred_currency)) = 3),
    CONSTRAINT customer_email_valid
        CHECK (
            email_address IS NULL
            OR (
                position('@' IN email_address) > 1
                AND position('.' IN substring(email_address FROM position('@' IN email_address) + 1)) > 1
            )
        )
);

CREATE TABLE customer_address (
    address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type character varying(20) NOT NULL,
    address_line_1 character varying(200) NOT NULL,
    address_line_2 character varying(200),
    city character varying(100) NOT NULL,
    state_province character varying(100),
    postal_code character varying(30) NOT NULL,
    country_code character varying(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_address_line_not_blank
        CHECK (length(btrim(address_line_1)) > 0),
    CONSTRAINT customer_address_city_not_blank
        CHECK (length(btrim(city)) > 0),
    CONSTRAINT customer_address_country_valid
        CHECK (length(btrim(country_code)) = 2),
    CONSTRAINT customer_address_date_range_valid
        CHECK (valid_until IS NULL OR valid_until >= valid_from)
);

CREATE TABLE product (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku character varying(60) NOT NULL UNIQUE,
    product_name character varying(240) NOT NULL,
    description text,
    category_name character varying(120) NOT NULL,
    unit_of_measure character varying(20) NOT NULL DEFAULT 'each',
    list_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    available_quantity numeric(18,3) NOT NULL DEFAULT 0,
    reorder_level numeric(18,3) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_not_blank
        CHECK (length(btrim(sku)) > 0),
    CONSTRAINT product_name_not_blank
        CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT product_list_price_nonnegative
        CHECK (list_price >= 0),
    CONSTRAINT product_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_quantity_nonnegative
        CHECK (available_quantity >= 0 AND reorder_level >= 0)
);

CREATE TABLE shipment (
    shipment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    tracking_reference character varying(120) UNIQUE,
    carrier_name character varying(120),
    shipment_status character varying(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0,
    destination_address_id bigint REFERENCES customer_address(address_id),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipment_shipping_cost_nonnegative
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_delivery_sequence_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE invoice (
    invoice_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_number character varying(50) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    currency_code character varying(3) NOT NULL,
    invoice_status character varying(25) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipment_id bigint REFERENCES shipment(shipment_id),
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_number_not_blank
        CHECK (length(btrim(invoice_number)) > 0),
    CONSTRAINT invoice_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoice_currency_valid
        CHECK (length(btrim(currency_code)) = 3),
    CONSTRAINT invoice_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND paid_amount >= 0
        ),
    CONSTRAINT invoice_total_formula_valid
        CHECK (total_amount = subtotal_amount - discount_amount + tax_amount),
    CONSTRAINT invoice_paid_not_above_total
        CHECK (paid_amount <= total_amount),
    CONSTRAINT invoice_date_sequence_valid
        CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on)
);

CREATE TABLE invoice_line (
    invoice_line_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    line_number integer NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_rate numeric(7,4) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_description character varying(300),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_line_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_rate_valid
        CHECK (discount_rate >= 0 AND discount_rate <= 100),
    CONSTRAINT invoice_line_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE payment (
    payment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    payment_reference character varying(100) NOT NULL UNIQUE,
    payment_method character varying(30) NOT NULL,
    payment_status character varying(25) NOT NULL DEFAULT 'received',
    amount numeric(18,2) NOT NULL,
    currency_code character varying(3) NOT NULL,
    received_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cleared_at timestamp with time zone,
    external_payload jsonb,
    CONSTRAINT payment_reference_not_blank
        CHECK (length(btrim(payment_reference)) > 0),
    CONSTRAINT payment_method_valid
        CHECK (payment_method IN ('bank_transfer', 'card', 'cash', 'check', 'direct_debit', 'other')),
    CONSTRAINT payment_status_valid
        CHECK (payment_status IN ('pending', 'received', 'cleared', 'reversed', 'failed')),
    CONSTRAINT payment_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_currency_valid
        CHECK (length(btrim(currency_code)) = 3),
    CONSTRAINT payment_clear_sequence_valid
        CHECK (cleared_at IS NULL OR cleared_at >= received_at)
);

CREATE TABLE audit_event (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    entity_name character varying(100) NOT NULL,
    entity_identifier character varying(120) NOT NULL,
    action_name character varying(40) NOT NULL,
    actor_name character varying(160) NOT NULL,
    event_time timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier character varying(120),
    previous_values jsonb,
    current_values jsonb,
    CONSTRAINT audit_entity_name_not_blank
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_entity_identifier_not_blank
        CHECK (length(btrim(entity_identifier)) > 0),
    CONSTRAINT audit_action_name_not_blank
        CHECK (length(btrim(action_name)) > 0),
    CONSTRAINT audit_actor_name_not_blank
        CHECK (length(btrim(actor_name)) > 0)
);

CREATE UNIQUE INDEX customer_primary_address_idx
    ON customer_address (customer_id)
    WHERE is_primary = true;

CREATE INDEX customer_region_status_idx
    ON customer (region_id, status);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email_address));

CREATE INDEX product_category_active_idx
    ON product (category_name, active);

CREATE INDEX shipment_customer_status_idx
    ON shipment (customer_id, shipment_status);

CREATE INDEX invoice_customer_status_date_idx
    ON invoice (customer_id, invoice_status, issued_on);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id);

CREATE INDEX payment_invoice_status_idx
    ON payment (invoice_id, payment_status);

CREATE INDEX audit_entity_time_idx
    ON audit_event (entity_name, entity_identifier, event_time DESC);

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON currency_rate, sales_region, customer, customer_address, product,
       shipment, invoice, invoice_line, payment, audit_event
    TO application_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_writer;

GRANT SELECT
    ON currency_rate, sales_region, customer, customer_address, product,
       shipment, invoice, invoice_line, payment, audit_event
    TO reporting_reader;