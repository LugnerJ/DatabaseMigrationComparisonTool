DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_contact;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_writer
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_reader
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_setting
(
    setting_key varchar(120) PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_key_format
        CHECK (length(trim(setting_key)) >= 2),
    CONSTRAINT application_setting_value_format
        CHECK (length(setting_value) <= 10000)
);

CREATE TABLE customer
(
    customer_id bigint PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    legal_name varchar(250) NOT NULL,
    display_name varchar(250) NOT NULL,
    email_address varchar(320),
    telephone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    is_business boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    metadata text,
    CONSTRAINT customer_status_valid
        CHECK (status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_currency_valid
        CHECK (preferred_currency = upper(preferred_currency)),
    CONSTRAINT customer_credit_limit_valid
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_name_valid
        CHECK (length(trim(legal_name)) >= 2),
    CONSTRAINT customer_email_valid
        CHECK (
            email_address IS NULL
            OR position('@' IN email_address) > 1
        )
);

CREATE TABLE customer_contact
(
    contact_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    contact_type varchar(30) NOT NULL,
    contact_value varchar(320) NOT NULL,
    contact_label varchar(100),
    is_primary boolean NOT NULL DEFAULT false,
    is_verified boolean NOT NULL DEFAULT false,
    verified_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contact_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT customer_contact_type_valid
        CHECK (contact_type IN ('email', 'phone', 'mobile', 'fax', 'other')),
    CONSTRAINT customer_contact_value_valid
        CHECK (length(trim(contact_value)) >= 3),
    CONSTRAINT customer_contact_verification_valid
        CHECK (
            (is_verified = false AND verified_at IS NULL)
            OR
            (is_verified = true AND verified_at IS NOT NULL)
        ),
    CONSTRAINT customer_contact_unique_value
        UNIQUE (customer_id, contact_type, contact_value)
);

CREATE TABLE product
(
    product_id bigint PRIMARY KEY,
    product_code varchar(80) NOT NULL UNIQUE,
    product_name varchar(250) NOT NULL,
    product_description text,
    category_name varchar(120),
    unit_of_measure varchar(30) NOT NULL DEFAULT 'unit',
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0.0000,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0.0000,
    status varchar(30) NOT NULL DEFAULT 'active',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_inventory_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_threshold_valid
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_status_valid
        CHECK (status IN ('draft', 'active', 'inactive', 'retired')),
    CONSTRAINT product_code_valid
        CHECK (length(trim(product_code)) >= 2)
);

CREATE TABLE invoice
(
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(18,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(18,2) NOT NULL DEFAULT 0.00,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT invoice_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_currency_valid
        CHECK (currency_code = upper(currency_code)),
    CONSTRAINT invoice_dates_valid
        CHECK (due_date >= issue_date),
    CONSTRAINT invoice_subtotal_valid
        CHECK (subtotal >= 0),
    CONSTRAINT invoice_tax_valid
        CHECK (tax_total >= 0),
    CONSTRAINT invoice_discount_valid
        CHECK (discount_total >= 0),
    CONSTRAINT invoice_total_valid
        CHECK (grand_total >= 0),
    CONSTRAINT invoice_paid_valid
        CHECK (amount_paid >= 0 AND amount_paid <= grand_total)
);

CREATE TABLE invoice_line
(
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice (invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id),
    CONSTRAINT invoice_line_number_valid
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_valid
        CHECK (discount_rate >= 0 AND discount_rate <= 100),
    CONSTRAINT invoice_line_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_subtotal_valid
        CHECK (line_subtotal >= 0),
    CONSTRAINT invoice_line_tax_total_valid
        CHECK (line_tax >= 0),
    CONSTRAINT invoice_line_total_valid
        CHECK (line_total >= 0),
    CONSTRAINT invoice_line_number_unique
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE audit_event
(
    audit_event_id bigint PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(150) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(200),
    operation_status varchar(30) NOT NULL DEFAULT 'success',
    request_identifier varchar(150),
    source_address varchar(100),
    event_message text,
    old_values text,
    new_values text,
    CONSTRAINT audit_event_status_valid
        CHECK (operation_status IN ('success', 'failure', 'warning')),
    CONSTRAINT audit_event_type_valid
        CHECK (length(trim(event_type)) >= 2),
    CONSTRAINT audit_event_entity_valid
        CHECK (length(trim(entity_name)) >= 2)
);

CREATE INDEX customer_status_idx
    ON customer (status);

CREATE INDEX customer_registered_at_idx
    ON customer (registered_at);

CREATE INDEX customer_contact_customer_idx
    ON customer_contact (customer_id);

CREATE INDEX product_category_status_idx
    ON product (category_name, status);

CREATE INDEX product_inventory_reorder_idx
    ON product (inventory_quantity, reorder_threshold);

CREATE INDEX invoice_customer_status_idx
    ON invoice (customer_id, invoice_status);

CREATE INDEX invoice_due_date_idx
    ON invoice (due_date);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id);

CREATE INDEX audit_event_timestamp_idx
    ON audit_event (event_timestamp);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier);

REVOKE ALL PRIVILEGES
    ON TABLE application_setting,
              customer,
              customer_contact,
              product,
              invoice,
              invoice_line,
              audit_event
    FROM PUBLIC;

GRANT USAGE
    ON SCHEMA public
    TO app_owner;

GRANT USAGE
    ON SCHEMA public
    TO app_writer;

GRANT USAGE
    ON SCHEMA public
    TO app_reader;

GRANT ALL PRIVILEGES
    ON TABLE application_setting,
              customer,
              customer_contact,
              product,
              invoice,
              invoice_line,
              audit_event
    TO app_owner;

GRANT SELECT, INSERT, UPDATE
    ON TABLE customer,
              customer_contact,
              product,
              invoice,
              invoice_line,
              audit_event
    TO app_writer;

GRANT SELECT
    ON TABLE application_setting,
              customer,
              customer_contact,
              product,
              invoice,
              invoice_line,
              audit_event
    TO app_reader;

GRANT SELECT, INSERT, UPDATE
    ON TABLE application_setting
    TO app_writer;

GRANT INSERT
    ON TABLE audit_event
    TO app_reader;

GRANT SELECT
    ON TABLE customer
    TO app_writer;

GRANT SELECT
    ON TABLE product
    TO app_writer;

GRANT SELECT
    ON TABLE invoice
    TO app_writer;

GRANT SELECT
    ON TABLE invoice_line
    TO app_writer;