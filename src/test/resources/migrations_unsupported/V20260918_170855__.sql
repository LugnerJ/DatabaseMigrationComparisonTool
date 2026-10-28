DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_items;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.product_tags;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.tags;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.organizations;

DROP ROLE IF EXISTS migration_app_readonly;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_owner;

CREATE ROLE migration_app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(64) NOT NULL,
    legal_name varchar(255) NOT NULL,
    display_name varchar(255) NOT NULL,
    billing_email varchar(320),
    website_url varchar(2048),
    industry varchar(120),
    employee_count integer,
    annual_revenue numeric(18,2),
    is_active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_employee_count_valid CHECK (
        employee_count IS NULL
        OR employee_count >= 0
    ),
    CONSTRAINT organizations_revenue_valid CHECK (
        annual_revenue IS NULL
        OR annual_revenue >= 0
    )
);

CREATE TABLE public.customers (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    date_of_birth date,
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    risk_score numeric(6,3),
    profile_data json,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customers_email_unique UNIQUE (organization_id, email),
    CONSTRAINT customers_status_valid CHECK (
        customer_status IN ('prospect', 'active', 'suspended', 'closed')
    ),
    CONSTRAINT customers_currency_valid CHECK (
        preferred_currency ~ '^[A-Z]{3}$'
    ),
    CONSTRAINT customers_risk_score_valid CHECK (
        risk_score IS NULL
        OR risk_score >= 0
        AND risk_score <= 100
    )
);

CREATE TABLE public.tags (
    tag_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    tag_name varchar(100) NOT NULL,
    tag_description varchar(500),
    tag_color varchar(7),
    is_system_tag boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT tags_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tags_name_unique UNIQUE (organization_id, tag_name),
    CONSTRAINT tags_color_valid CHECK (
        tag_color IS NULL
        OR tag_color ~ '^#[0-9A-Fa-f]{6}$'
    )
);

CREATE TABLE public.products (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(255) NOT NULL,
    product_description text,
    product_category varchar(120),
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_sku_unique UNIQUE (organization_id, sku),
    CONSTRAINT products_price_valid CHECK (
        unit_price >= 0
    ),
    CONSTRAINT products_tax_rate_valid CHECK (
        tax_rate >= 0
        AND tax_rate <= 100
    ),
    CONSTRAINT products_inventory_valid CHECK (
        inventory_quantity >= 0
        AND reorder_threshold >= 0
    )
);

CREATE TABLE public.product_tags (
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_by varchar(320),
    assigned_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES public.tags (tag_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE public.invoices (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(64) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT current_date,
    due_date date,
    currency char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    extra_data json,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    updated_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')
    ),
    CONSTRAINT invoices_dates_valid CHECK (
        due_date IS NULL
        OR due_date >= issue_date
    ),
    CONSTRAINT invoices_amounts_valid CHECK (
        subtotal >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND total_amount >= 0
        AND paid_amount >= 0
        AND paid_amount <= total_amount
    ),
    CONSTRAINT invoices_currency_valid CHECK (
        currency ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE public.invoice_items (
    invoice_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_rate numeric(7,4) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_total numeric(18,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT current_timestamp,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_line_unique UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_line_number_valid CHECK (
        line_number > 0
    ),
    CONSTRAINT invoice_items_quantity_valid CHECK (
        quantity > 0
    ),
    CONSTRAINT invoice_items_price_valid CHECK (
        unit_price >= 0
    ),
    CONSTRAINT invoice_items_rates_valid CHECK (
        discount_rate >= 0
        AND discount_rate <= 100
        AND tax_rate >= 0
        AND tax_rate <= 100
    ),
    CONSTRAINT invoice_items_amounts_valid CHECK (
        line_subtotal >= 0
        AND line_total >= 0
    )
);

CREATE TABLE public.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint,
    actor_role varchar(128) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    event_timestamp timestamp with time zone NOT NULL DEFAULT current_timestamp,
    request_identifier varchar(128),
    source_ip_address varchar(45),
    event_summary text NOT NULL,
    event_payload json,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_events_event_type_valid CHECK (
        length(btrim(event_type)) > 0
    ),
    CONSTRAINT audit_events_entity_type_valid CHECK (
        length(btrim(entity_type)) > 0
    ),
    CONSTRAINT audit_events_summary_valid CHECK (
        length(btrim(event_summary)) > 0
    )
);

CREATE INDEX organizations_active_idx
    ON public.organizations (is_active, display_name);

CREATE INDEX customers_organization_status_idx
    ON public.customers (organization_id, customer_status);

CREATE INDEX customers_email_lower_idx
    ON public.customers (lower(email));

CREATE INDEX tags_organization_system_idx
    ON public.tags (organization_id, is_system_tag);

CREATE INDEX products_organization_category_idx
    ON public.products (organization_id, product_category, is_active);

CREATE INDEX product_tags_tag_idx
    ON public.product_tags (tag_id, product_id);

CREATE INDEX invoices_customer_status_idx
    ON public.invoices (customer_id, invoice_status, issue_date);

CREATE INDEX invoices_organization_due_date_idx
    ON public.invoices (organization_id, due_date, invoice_status);

CREATE INDEX invoice_items_product_idx
    ON public.invoice_items (product_id, invoice_id);

CREATE INDEX audit_events_organization_time_idx
    ON public.audit_events (organization_id, event_timestamp DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON public.audit_events (entity_type, entity_id, event_timestamp DESC);

REVOKE ALL ON TABLE
    public.organizations,
    public.customers,
    public.tags,
    public.products,
    public.product_tags,
    public.invoices,
    public.invoice_items,
    public.audit_events
FROM PUBLIC;

REVOKE ALL ON SEQUENCE
    public.organizations_organization_id_seq,
    public.customers_customer_id_seq,
    public.tags_tag_id_seq,
    public.products_product_id_seq,
    public.invoices_invoice_id_seq,
    public.invoice_items_invoice_item_id_seq,
    public.audit_events_audit_event_id_seq
FROM PUBLIC;

GRANT USAGE ON SCHEMA public
TO migration_app_owner,
   migration_app_writer,
   migration_app_readonly;

GRANT ALL PRIVILEGES ON TABLE
    public.organizations,
    public.customers,
    public.tags,
    public.products,
    public.product_tags,
    public.invoices,
    public.invoice_items,
    public.audit_events
TO migration_app_owner;

GRANT USAGE, SELECT ON SEQUENCE
    public.organizations_organization_id_seq,
    public.customers_customer_id_seq,
    public.tags_tag_id_seq,
    public.products_product_id_seq,
    public.invoices_invoice_id_seq,
    public.invoice_items_invoice_item_id_seq,
    public.audit_events_audit_event_id_seq
TO migration_app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.organizations,
    public.customers,
    public.tags,
    public.products,
    public.product_tags,
    public.invoices,
    public.invoice_items,
    public.audit_events
TO migration_app_writer;

GRANT USAGE, SELECT ON SEQUENCE
    public.organizations_organization_id_seq,
    public.customers_customer_id_seq,
    public.tags_tag_id_seq,
    public.products_product_id_seq,
    public.invoices_invoice_id_seq,
    public.invoice_items_invoice_item_id_seq,
    public.audit_events_audit_event_id_seq
TO migration_app_writer;

GRANT SELECT ON TABLE
    public.organizations,
    public.customers,
    public.tags,
    public.products,
    public.product_tags,
    public.invoices,
    public.invoice_items,
    public.audit_events
TO migration_app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO migration_app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT, INSERT, UPDATE ON TABLES TO migration_app_writer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT USAGE, SELECT ON SEQUENCES TO migration_app_writer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL PRIVILEGES ON TABLES TO migration_app_owner;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL PRIVILEGES ON SEQUENCES TO migration_app_owner;