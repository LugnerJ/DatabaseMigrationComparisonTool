DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.product_tags;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.departments;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS reporting_user;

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

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE public.departments
(
    department_id BIGINT PRIMARY KEY,
    department_code VARCHAR(32) NOT NULL UNIQUE,
    department_name VARCHAR(160) NOT NULL,
    description TEXT,
    manager_name VARCHAR(200),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.customers
(
    customer_id BIGINT PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    street_address VARCHAR(240),
    city VARCHAR(120),
    region VARCHAR(120),
    postal_code VARCHAR(24),
    country_code CHAR(2) NOT NULL,
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_status VARCHAR(32) NOT NULL DEFAULT 'active',
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at TIMESTAMPTZ
);

CREATE TABLE public.products
(
    product_id BIGINT PRIMARY KEY,
    department_id BIGINT NOT NULL
        REFERENCES public.departments(department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.product_tags
(
    product_id BIGINT NOT NULL
        REFERENCES public.products(product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    tag_name VARCHAR(80) NOT NULL,
    tag_value VARCHAR(240),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY
    (
        product_id,
        tag_name
    )
);

CREATE TABLE public.orders
(
    order_id BIGINT PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES public.customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    order_reference VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    billing_address TEXT,
    shipping_address TEXT,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ
);

CREATE TABLE public.invoice_items
(
    invoice_item_id BIGINT PRIMARY KEY,
    order_id BIGINT NOT NULL
        REFERENCES public.orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    product_id BIGINT
        REFERENCES public.products(product_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    description VARCHAR(400) NOT NULL,
    quantity NUMERIC(12, 3) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.invoices
(
    invoice_id BIGINT PRIMARY KEY,
    order_id BIGINT NOT NULL UNIQUE
        REFERENCES public.orders(order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    invoice_number VARCHAR(80) NOT NULL UNIQUE,
    invoice_status VARCHAR(32) NOT NULL DEFAULT 'issued',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    net_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    gross_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    notes TEXT
);

CREATE TABLE public.audit_events
(
    audit_event_id BIGINT PRIMARY KEY,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(200),
    event_category VARCHAR(80) NOT NULL,
    event_action VARCHAR(120) NOT NULL,
    entity_type VARCHAR(120),
    entity_id VARCHAR(160),
    source_address INET,
    request_identifier UUID,
    event_details JSON,
    successful BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE INDEX departments_active_name_idx
    ON public.departments
    (
        is_active,
        department_name
    );

CREATE INDEX customers_name_idx
    ON public.customers
    (
        last_name,
        first_name
    );

CREATE INDEX customers_registered_at_idx
    ON public.customers
    (
        registered_at DESC
    );

CREATE INDEX products_department_availability_idx
    ON public.products
    (
        department_id,
        is_available
    );

CREATE INDEX products_name_search_idx
    ON public.products
    (
        product_name
    );

CREATE INDEX product_tags_tag_lookup_idx
    ON public.product_tags
    (
        tag_name,
        tag_value
    );

CREATE INDEX orders_customer_status_idx
    ON public.orders
    (
        customer_id,
        order_status,
        placed_at DESC
    );

CREATE INDEX orders_placed_at_idx
    ON public.orders
    (
        placed_at DESC
    );

CREATE INDEX invoice_items_order_idx
    ON public.invoice_items
    (
        order_id
    );

CREATE INDEX invoices_status_due_idx
    ON public.invoices
    (
        invoice_status,
        due_at
    );

CREATE INDEX audit_events_entity_idx
    ON public.audit_events
    (
        entity_type,
        entity_id,
        event_timestamp DESC
    );

CREATE INDEX audit_events_category_time_idx
    ON public.audit_events
    (
        event_category,
        event_timestamp DESC
    );

REVOKE ALL PRIVILEGES
    ON TABLE public.departments,
       public.customers,
       public.products,
       public.product_tags,
       public.orders,
       public.invoice_items,
       public.invoices,
       public.audit_events
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON SCHEMA public
    FROM PUBLIC;

GRANT USAGE
    ON SCHEMA public
    TO app_reader,
       app_writer,
       reporting_user;

GRANT SELECT
    ON TABLE public.departments,
       public.customers,
       public.products,
       public.product_tags,
       public.orders,
       public.invoice_items,
       public.invoices,
       public.audit_events
    TO app_reader;

GRANT SELECT,
      INSERT,
      UPDATE
    ON TABLE public.departments,
       public.customers,
       public.products,
       public.product_tags,
       public.orders,
       public.invoice_items,
       public.invoices
    TO app_writer;

GRANT SELECT,
      INSERT
    ON TABLE public.audit_events
    TO app_writer;

GRANT SELECT
    ON TABLE public.customers,
       public.products,
       public.orders,
       public.invoice_items,
       public.invoices,
       public.audit_events
    TO reporting_user;

GRANT SELECT
    ON TABLE public.departments,
       public.product_tags
    TO reporting_user;

ALTER TABLE public.audit_events
    OWNER TO app_writer;

GRANT REFERENCES
    ON TABLE public.departments,
       public.customers,
       public.products,
       public.orders
    TO app_writer;

GRANT TRUNCATE
    ON TABLE public.audit_events
    TO app_writer;

REVOKE UPDATE,
        DELETE
    ON TABLE public.audit_events
    FROM app_reader,
         reporting_user;

REVOKE INSERT,
        UPDATE,
        DELETE,
        TRUNCATE
    ON TABLE public.departments,
       public.customers,
       public.products,
       public.product_tags,
       public.orders,
       public.invoice_items,
       public.invoices
    FROM reporting_user;