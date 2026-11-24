DROP VIEW IF EXISTS public.audit_events;
DROP VIEW IF EXISTS public.invoice_items;
DROP VIEW IF EXISTS public.invoices;
DROP VIEW IF EXISTS public.products;
DROP VIEW IF EXISTS public.product_categories;
DROP VIEW IF EXISTS public.customer_addresses;
DROP VIEW IF EXISTS public.customers;
DROP VIEW IF EXISTS public.account_users;

DROP INDEX IF EXISTS public.account_users_active_idx;
DROP INDEX IF EXISTS public.account_users_created_at_idx;
DROP INDEX IF EXISTS public.customers_status_idx;
DROP INDEX IF EXISTS public.customers_contact_email_idx;
DROP INDEX IF EXISTS public.customer_addresses_customer_type_idx;
DROP INDEX IF EXISTS public.product_categories_parent_order_idx;
DROP INDEX IF EXISTS public.products_category_active_idx;
DROP INDEX IF EXISTS public.products_name_search_idx;
DROP INDEX IF EXISTS public.invoices_customer_date_idx;
DROP INDEX IF EXISTS public.invoices_status_due_date_idx;
DROP INDEX IF EXISTS public.invoice_items_invoice_idx;
DROP INDEX IF EXISTS public.invoice_items_product_idx;
DROP INDEX IF EXISTS public.audit_events_user_time_idx;
DROP INDEX IF EXISTS public.audit_events_entity_time_idx;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.account_users;

DROP ROLE IF EXISTS app_owner;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.account_users (
    account_user_id bigint PRIMARY KEY,
    username varchar(160) NOT NULL,
    normalized_username varchar(160) NOT NULL UNIQUE,
    email varchar(320) NOT NULL,
    normalized_email varchar(320) NOT NULL UNIQUE,
    password_digest varchar(512) NOT NULL,
    display_name varchar(240) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    is_verified boolean NOT NULL DEFAULT false,
    failed_login_attempts integer NOT NULL DEFAULT 0,
    last_login_at timestamp with time zone,
    password_changed_at timestamp with time zone NOT NULL DEFAULT now(),
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    metadata json
);

CREATE TABLE public.customers (
    customer_id bigint PRIMARY KEY,
    account_user_id bigint UNIQUE,
    external_reference varchar(120) UNIQUE,
    legal_name varchar(320) NOT NULL,
    trading_name varchar(320),
    tax_identifier varchar(120),
    contact_email varchar(320) NOT NULL,
    contact_phone varchar(80),
    status varchar(32) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    notes text,
    CONSTRAINT customers_account_user_fk
        FOREIGN KEY (account_user_id)
        REFERENCES public.account_users(account_user_id)
        ON DELETE RESTRICT
);

CREATE TABLE public.customer_addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(32) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(160) NOT NULL,
    region varchar(160),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id)
        ON DELETE RESTRICT
);

CREATE TABLE public.product_categories (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(80) NOT NULL UNIQUE,
    category_name varchar(240) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.product_categories(category_id)
        ON DELETE RESTRICT
);

CREATE TABLE public.products (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(120) NOT NULL UNIQUE,
    product_name varchar(320) NOT NULL,
    short_description varchar(600),
    long_description text,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2),
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity numeric(18,3) NOT NULL DEFAULT 0,
    reorder_threshold numeric(18,3) NOT NULL DEFAULT 0,
    weight_grams numeric(18,3),
    is_active boolean NOT NULL DEFAULT true,
    is_taxable boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.product_categories(category_id)
        ON DELETE RESTRICT
);

CREATE TABLE public.invoices (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    invoice_number varchar(100) NOT NULL UNIQUE,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT current_date,
    due_date date,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    billing_name varchar(320) NOT NULL,
    billing_email varchar(320),
    billing_address json,
    created_by bigint,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoices_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES public.account_users(account_user_id)
        ON DELETE RESTRICT
);

CREATE TABLE public.invoice_items (
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description varchar(600) NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT now(),
    updated_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices(invoice_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products(product_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_invoice_line_unique
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE public.audit_events (
    audit_event_id bigint PRIMARY KEY,
    account_user_id bigint,
    customer_id bigint,
    event_type varchar(120) NOT NULL,
    entity_type varchar(120) NOT NULL,
    entity_identifier varchar(240) NOT NULL,
    request_identifier varchar(160),
    source_ip varchar(64),
    user_agent varchar(1000),
    event_payload json,
    occurred_at timestamp with time zone NOT NULL DEFAULT now(),
    CONSTRAINT audit_events_account_user_fk
        FOREIGN KEY (account_user_id)
        REFERENCES public.account_users(account_user_id)
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id)
        ON DELETE RESTRICT
);

CREATE INDEX account_users_active_idx
    ON public.account_users (is_active, normalized_username);

CREATE INDEX account_users_created_at_idx
    ON public.account_users (created_at DESC);

CREATE INDEX customers_status_idx
    ON public.customers (status, created_at DESC);

CREATE INDEX customers_contact_email_idx
    ON public.customers (contact_email);

CREATE INDEX customer_addresses_customer_type_idx
    ON public.customer_addresses (customer_id, address_type, is_primary);

CREATE INDEX product_categories_parent_order_idx
    ON public.product_categories (parent_category_id, display_order);

CREATE INDEX products_category_active_idx
    ON public.products (category_id, is_active);

CREATE INDEX products_name_search_idx
    ON public.products (lower(product_name));

CREATE INDEX invoices_customer_date_idx
    ON public.invoices (customer_id, issue_date DESC);

CREATE INDEX invoices_status_due_date_idx
    ON public.invoices (invoice_status, due_date);

CREATE INDEX invoice_items_invoice_idx
    ON public.invoice_items (invoice_id, line_number);

CREATE INDEX invoice_items_product_idx
    ON public.invoice_items (product_id);

CREATE INDEX audit_events_user_time_idx
    ON public.audit_events (account_user_id, occurred_at DESC);

CREATE INDEX audit_events_entity_time_idx
    ON public.audit_events (entity_type, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON public.account_users TO app_reader;
GRANT SELECT ON public.customers TO app_reader;
GRANT SELECT ON public.customer_addresses TO app_reader;
GRANT SELECT ON public.product_categories TO app_reader;
GRANT SELECT ON public.products TO app_reader;
GRANT SELECT ON public.invoices TO app_reader;
GRANT SELECT ON public.invoice_items TO app_reader;
GRANT SELECT ON public.audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON public.account_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.invoice_items TO app_writer;
GRANT SELECT, INSERT ON public.audit_events TO app_writer;

GRANT ALL PRIVILEGES ON public.account_users TO app_owner;
GRANT ALL PRIVILEGES ON public.customers TO app_owner;
GRANT ALL PRIVILEGES ON public.customer_addresses TO app_owner;
GRANT ALL PRIVILEGES ON public.product_categories TO app_owner;
GRANT ALL PRIVILEGES ON public.products TO app_owner;
GRANT ALL PRIVILEGES ON public.invoices TO app_owner;
GRANT ALL PRIVILEGES ON public.invoice_items TO app_owner;
GRANT ALL PRIVILEGES ON public.audit_events TO app_owner;

GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO app_reader;
GRANT SELECT, USAGE, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;

REVOKE DELETE ON public.account_users FROM app_reader;
REVOKE DELETE ON public.customers FROM app_reader;
REVOKE DELETE ON public.invoices FROM app_reader;
REVOKE DELETE ON public.products FROM app_reader;

REVOKE ALL PRIVILEGES ON public.audit_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.account_users FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.customer_addresses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.product_categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.invoices FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.invoice_items FROM PUBLIC;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_owner;
GRANT app_writer TO app_owner;