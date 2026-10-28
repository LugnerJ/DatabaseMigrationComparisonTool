DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS invoice_items_id_seq;
DROP SEQUENCE IF EXISTS invoices_id_seq;
DROP SEQUENCE IF EXISTS product_categories_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS customer_addresses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE application_writer
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE reporting_reader
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customer_addresses_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE product_categories_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE invoices_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE invoice_items_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    date_of_birth date,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    is_active boolean NOT NULL DEFAULT true,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    metadata json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_key UNIQUE (email),
    CONSTRAINT customers_currency_length CHECK (length(preferred_currency) = 3),
    CONSTRAINT customers_name_length CHECK (
        length(btrim(first_name)) > 0
        AND length(btrim(last_name)) > 0
    )
);

CREATE TABLE customer_addresses (
    address_id bigint NOT NULL DEFAULT nextval('customer_addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT customer_addresses_type_check CHECK (
        address_type IN ('billing', 'shipping', 'other')
    ),
    CONSTRAINT customer_addresses_country_check CHECK (
        length(country_code) = 2
    )
);

CREATE TABLE product_categories (
    category_id bigint NOT NULL DEFAULT nextval('product_categories_id_seq'),
    parent_category_id bigint,
    category_code varchar(50) NOT NULL,
    category_name varchar(160) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_pkey PRIMARY KEY (category_id),
    CONSTRAINT product_categories_code_key UNIQUE (category_code),
    CONSTRAINT product_categories_name_key UNIQUE (category_name),
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES product_categories (category_id),
    CONSTRAINT product_categories_order_check CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    weight_grams numeric(12,3),
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (sku),
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id) REFERENCES product_categories (category_id),
    CONSTRAINT products_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_tax_check CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_quantity_check CHECK (
        available_quantity >= 0
        AND reorder_threshold >= 0
    ),
    CONSTRAINT products_weight_check CHECK (
        weight_grams IS NULL OR weight_grams > 0
    )
);

CREATE TABLE invoices (
    invoice_id bigint NOT NULL DEFAULT nextval('invoices_id_seq'),
    customer_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issued_at timestamp with time zone,
    due_at timestamp with time zone,
    paid_at timestamp with time zone,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(14,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(14,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT invoices_number_key UNIQUE (invoice_number),
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT invoices_status_check CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')
    ),
    CONSTRAINT invoices_currency_check CHECK (length(currency_code) = 3),
    CONSTRAINT invoices_amounts_check CHECK (
        subtotal >= 0
        AND tax_total >= 0
        AND discount_total >= 0
        AND grand_total >= 0
        AND grand_total = subtotal + tax_total - discount_total
    ),
    CONSTRAINT invoices_dates_check CHECK (
        due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at
    )
);

CREATE TABLE invoice_items (
    invoice_item_id bigint NOT NULL DEFAULT nextval('invoice_items_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_description varchar(300) NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_pkey PRIMARY KEY (invoice_item_id),
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT invoice_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT invoice_items_price_check CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_check CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT invoice_items_total_check CHECK (
        line_total >= 0
        AND line_total = round((quantity * unit_price) - discount_amount, 2)
    )
);

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    event_time timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_role varchar(128) NOT NULL DEFAULT CURRENT_USER,
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(160),
    event_type varchar(40) NOT NULL,
    event_payload json,
    request_identifier varchar(120),
    source_address varchar(80),
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_type_check CHECK (
        event_type IN ('insert', 'update', 'delete', 'login', 'export', 'other')
    )
);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses (customer_id, address_type);

CREATE INDEX product_categories_parent_idx
    ON product_categories (parent_category_id);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_discontinued);

CREATE INDEX products_name_search_idx
    ON products (lower(product_name));

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, created_at);

CREATE INDEX invoices_due_date_idx
    ON invoices (due_at)
    WHERE invoice_status IN ('issued', 'partially_paid');

CREATE INDEX invoice_items_invoice_idx
    ON invoice_items (invoice_id);

CREATE INDEX invoice_items_product_idx
    ON invoice_items (product_id);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, event_time DESC);

CREATE INDEX audit_events_event_time_idx
    ON audit_events (event_time DESC);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

REVOKE ALL ON SEQUENCE customers_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE customer_addresses_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_categories_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE products_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE invoices_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE invoice_items_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE audit_events_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON TABLE customers, customer_addresses, product_categories, products,
             invoices, invoice_items
    TO application_writer;

GRANT INSERT
    ON TABLE audit_events
    TO application_writer;

GRANT SELECT
    ON TABLE audit_events
    TO reporting_reader;

GRANT SELECT
    ON TABLE customers, customer_addresses, product_categories, products,
             invoices, invoice_items
    TO reporting_reader;

GRANT USAGE, SELECT
    ON SEQUENCE customers_id_seq, customer_addresses_id_seq,
               product_categories_id_seq, products_id_seq,
               invoices_id_seq, invoice_items_id_seq,
               audit_events_id_seq
    TO application_writer;

GRANT USAGE, SELECT
    ON SEQUENCE audit_events_id_seq
    TO reporting_reader;

GRANT SELECT
    ON SEQUENCE customers_id_seq, customer_addresses_id_seq,
               product_categories_id_seq, products_id_seq,
               invoices_id_seq, invoice_items_id_seq
    TO reporting_reader;

GRANT ALL PRIVILEGES
    ON TABLE customers, customer_addresses, product_categories, products,
             invoices, invoice_items, audit_events
    TO migration_owner;

GRANT ALL PRIVILEGES
    ON SEQUENCE customers_id_seq, customer_addresses_id_seq,
               product_categories_id_seq, products_id_seq,
               invoices_id_seq, invoice_items_id_seq,
               audit_events_id_seq
    TO migration_owner;