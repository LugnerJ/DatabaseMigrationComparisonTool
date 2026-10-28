DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_lines;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;

CREATE ROLE migration_reader NOLOGIN;
CREATE ROLE migration_writer NOLOGIN;
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    email_address varchar(320) NOT NULL,
    telephone_number varchar(40),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    tax_identifier varchar(80),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT customers_status_valid CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect'))
);

CREATE TABLE public.addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city_name varchar(160) NOT NULL,
    region_name varchar(160),
    postal_code varchar(40) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES public.customers (customer_id),
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'other')),
    CONSTRAINT addresses_country_code_valid
        CHECK (char_length(country_code) = 2)
);

CREATE TABLE public.product_categories (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(80) NOT NULL UNIQUE,
    category_name varchar(180) NOT NULL,
    category_description text,
    category_path text NOT NULL,
    display_order integer NOT NULL DEFAULT 0,
    is_visible boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES public.product_categories (category_id),
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE public.products (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(100) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_of_measure varchar(30) NOT NULL DEFAULT 'unit',
    unit_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4) NOT NULL DEFAULT 0.0000,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0.0000,
    reorder_level numeric(18,4) NOT NULL DEFAULT 0.0000,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    available_from date,
    discontinued_at date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id) REFERENCES public.product_categories (category_id),
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid
        CHECK (cost_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_quantity_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_level_valid
        CHECK (reorder_level >= 0)
);

CREATE TABLE public.invoices (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0.00,
    notes text,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id) REFERENCES public.customers (customer_id),
    CONSTRAINT invoices_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES public.addresses (address_id),
    CONSTRAINT invoices_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES public.addresses (address_id),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_subtotal_valid
        CHECK (subtotal_amount >= 0),
    CONSTRAINT invoices_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT invoices_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT invoices_shipping_valid
        CHECK (shipping_amount >= 0),
    CONSTRAINT invoices_total_valid
        CHECK (total_amount >= 0),
    CONSTRAINT invoices_amount_paid_valid
        CHECK (amount_paid >= 0),
    CONSTRAINT invoices_currency_code_valid
        CHECK (char_length(currency_code) = 3)
);

CREATE TABLE public.invoice_lines (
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
    line_discount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_tax numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES public.invoices (invoice_id),
    CONSTRAINT invoice_lines_product_fk
        FOREIGN KEY (product_id) REFERENCES public.products (product_id),
    CONSTRAINT invoice_lines_invoice_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_line_number_valid
        CHECK (line_number > 0),
    CONSTRAINT invoice_lines_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_discount_rate_valid
        CHECK (discount_rate >= 0 AND discount_rate <= 100),
    CONSTRAINT invoice_lines_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_lines_amounts_valid
        CHECK (line_subtotal >= 0 AND line_discount >= 0 AND line_tax >= 0 AND line_total >= 0)
);

CREATE TABLE public.audit_events (
    audit_event_id bigint PRIMARY KEY,
    event_identifier uuid NOT NULL UNIQUE,
    actor_role varchar(160),
    event_action varchar(100) NOT NULL,
    entity_name varchar(160) NOT NULL,
    entity_identifier varchar(200),
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(160),
    source_ip_address varchar(80),
    event_payload json,
    previous_values json,
    resulting_values json,
    severity_level varchar(20) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_events_severity_valid
        CHECK (severity_level IN ('debug', 'info', 'notice', 'warning', 'error', 'critical'))
);

CREATE INDEX customers_status_idx
    ON public.customers (customer_status);
CREATE INDEX customers_email_idx
    ON public.customers (lower(email_address));
CREATE INDEX addresses_customer_type_idx
    ON public.addresses (customer_id, address_type);
CREATE INDEX product_categories_parent_idx
    ON public.product_categories (parent_category_id);
CREATE INDEX products_category_active_idx
    ON public.products (category_id, is_active);
CREATE INDEX products_name_search_idx
    ON public.products (lower(product_name));
CREATE INDEX invoices_customer_status_idx
    ON public.invoices (customer_id, invoice_status);
CREATE INDEX invoices_due_status_idx
    ON public.invoices (due_at, invoice_status);
CREATE INDEX invoice_lines_invoice_idx
    ON public.invoice_lines (invoice_id);
CREATE INDEX invoice_lines_product_idx
    ON public.invoice_lines (product_id);
CREATE INDEX audit_events_entity_time_idx
    ON public.audit_events (entity_name, entity_identifier, event_timestamp);
CREATE INDEX audit_events_action_time_idx
    ON public.audit_events (event_action, event_timestamp);

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON TABLE
    public.customers,
    public.addresses,
    public.product_categories,
    public.products,
    public.invoices,
    public.invoice_lines,
    public.audit_events
TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customers,
    public.addresses,
    public.product_categories,
    public.products,
    public.invoices,
    public.invoice_lines,
    public.audit_events
TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    public.customers,
    public.addresses,
    public.product_categories,
    public.products,
    public.invoices,
    public.invoice_lines
TO application_user;

GRANT INSERT ON TABLE
    public.audit_events
TO application_user;

GRANT SELECT ON TABLE
    public.customers,
    public.product_categories,
    public.products,
    public.invoices,
    public.invoice_lines
TO reporting_user;

GRANT migration_reader TO reporting_user;
GRANT migration_writer TO application_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;