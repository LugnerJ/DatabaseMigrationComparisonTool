DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS support_user;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE support_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customers
(
    customer_id bigint PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(14, 2) NOT NULL DEFAULT 0.00,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata json,
    CONSTRAINT customers_credit_limit_positive
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_email_not_blank
        CHECK (length(trim(email)) > 3)
);

CREATE TABLE addresses
(
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_valid
        CHECK (country_code = upper(country_code)),
    CONSTRAINT addresses_postal_code_not_blank
        CHECK (length(trim(postal_code)) > 0)
);

CREATE TABLE products
(
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    description text,
    unit_price numeric(14, 2) NOT NULL,
    tax_rate numeric(6, 3) NOT NULL DEFAULT 0.000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_name_not_blank
        CHECK (length(trim(product_name)) > 0)
);

CREATE TABLE tags
(
    tag_id bigint PRIMARY KEY,
    tag_name varchar(80) NOT NULL UNIQUE,
    tag_description text,
    color_code varchar(12),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_name_not_blank
        CHECK (length(trim(tag_name)) > 0),
    CONSTRAINT tags_color_code_valid
        CHECK (color_code IS NULL OR color_code ~ '^#[0-9A-Fa-f]{6}$')
);

CREATE TABLE product_tags
(
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_by varchar(160) NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES tags (tag_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_tags_assigned_by_not_blank
        CHECK (length(trim(assigned_by)) > 0)
);

CREATE TABLE invoices
(
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    invoice_number varchar(60) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14, 2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14, 2) NOT NULL DEFAULT 0.00,
    discount_total numeric(14, 2) NOT NULL DEFAULT 0.00,
    grand_total numeric(14, 2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_currency_valid
        CHECK (currency_code = upper(currency_code)),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK
        (
            subtotal >= 0
            AND tax_total >= 0
            AND discount_total >= 0
            AND grand_total >= 0
        ),
    CONSTRAINT invoices_dates_valid
        CHECK
        (
            due_at IS NULL
            OR issued_at IS NULL
            OR due_at >= issued_at
        )
);

CREATE TABLE invoice_items
(
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description varchar(300) NOT NULL,
    quantity numeric(12, 3) NOT NULL,
    unit_price numeric(14, 2) NOT NULL,
    tax_rate numeric(6, 3) NOT NULL DEFAULT 0.000,
    discount_amount numeric(14, 2) NOT NULL DEFAULT 0.00,
    line_total numeric(14, 2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_line_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_items_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT invoice_items_description_not_blank
        CHECK (length(trim(description)) > 0)
);

CREATE TABLE audit_log
(
    audit_id bigint PRIMARY KEY,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    operation_name varchar(30) NOT NULL,
    actor_name varchar(160) NOT NULL,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    client_address text,
    previous_values json,
    new_values json,
    request_identifier uuid,
    CONSTRAINT audit_log_operation_valid
        CHECK (operation_name IN ('insert', 'update', 'delete', 'login', 'export')),
    CONSTRAINT audit_log_entity_name_not_blank
        CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_log_actor_name_not_blank
        CHECK (length(trim(actor_name)) > 0)
);

CREATE INDEX customers_status_idx
    ON customers (account_status);

CREATE INDEX customers_registered_at_idx
    ON customers (registered_at);

CREATE INDEX addresses_customer_type_idx
    ON addresses (customer_id, address_type);

CREATE INDEX products_active_name_idx
    ON products (is_active, product_name);

CREATE INDEX products_inventory_reorder_idx
    ON products (inventory_quantity, reorder_threshold);

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status);

CREATE INDEX invoices_issued_at_idx
    ON invoices (issued_at);

CREATE INDEX invoice_items_product_idx
    ON invoice_items (product_id);

CREATE INDEX audit_log_entity_time_idx
    ON audit_log (entity_name, entity_identifier, occurred_at);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE addresses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE tags FROM PUBLIC;
REVOKE ALL ON TABLE product_tags FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO support_user;

GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE tags TO reporting_user;
GRANT SELECT ON TABLE invoices TO reporting_user;
GRANT SELECT ON TABLE invoice_items TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;

GRANT SELECT, INSERT, UPDATE
    ON TABLE customers
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON TABLE addresses
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON TABLE products
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON TABLE tags
    TO application_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE product_tags
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON TABLE invoices
    TO application_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE invoice_items
    TO application_user;

GRANT INSERT
    ON TABLE audit_log
    TO application_user;

GRANT SELECT, UPDATE
    ON TABLE customers
    TO support_user;

GRANT SELECT, UPDATE
    ON TABLE addresses
    TO support_user;

GRANT SELECT
    ON TABLE products
    TO support_user;

GRANT SELECT
    ON TABLE tags
    TO support_user;

GRANT SELECT
    ON TABLE invoices
    TO support_user;

GRANT SELECT
    ON TABLE invoice_items
    TO support_user;

GRANT SELECT, INSERT
    ON TABLE audit_log
    TO support_user;