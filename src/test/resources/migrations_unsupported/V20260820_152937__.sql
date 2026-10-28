DROP VIEW IF EXISTS public.audit_events;
DROP VIEW IF EXISTS public.order_summary;
DROP VIEW IF EXISTS public.customer_contacts;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.product_tags;
DROP TABLE IF EXISTS public.tags;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.organizations;
DROP TABLE IF EXISTS public.app_settings;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(300),
    contact_email varchar(320),
    is_active boolean NOT NULL DEFAULT true,
    metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_format
        CHECK (organization_code ~ '^[A-Z0-9_-]+$'),
    CONSTRAINT organizations_name_not_blank
        CHECK (length(btrim(organization_name)) > 0)
);

CREATE TABLE public.customers (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id),
    external_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(50),
    status varchar(30) NOT NULL DEFAULT 'active',
    preferred_locale varchar(20) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_value
        CHECK (status IN ('active', 'inactive', 'blocked', 'prospect')),
    CONSTRAINT customers_email_not_blank
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customers_name_not_blank
        CHECK (length(btrim(first_name)) > 0
            AND length(btrim(last_name)) > 0),
    CONSTRAINT customers_organization_external_unique
        UNIQUE (organization_id, external_reference)
);

CREATE TABLE public.addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES public.customers (customer_id),
    address_type varchar(20) NOT NULL DEFAULT 'primary',
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_type_value
        CHECK (address_type IN ('primary', 'billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT addresses_line_not_blank
        CHECK (length(btrim(address_line_1)) > 0)
);

CREATE TABLE public.customer_addresses (
    customer_id bigint NOT NULL
        REFERENCES public.customers (customer_id),
    address_id bigint NOT NULL
        REFERENCES public.addresses (address_id),
    address_label varchar(80),
    added_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id, address_id)
);

CREATE TABLE public.products (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id),
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.tags (
    tag_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id),
    tag_name varchar(80) NOT NULL,
    tag_color varchar(20),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_name_unique
        UNIQUE (organization_id, tag_name),
    CONSTRAINT tags_name_not_blank
        CHECK (length(btrim(tag_name)) > 0)
);

CREATE TABLE public.product_tags (
    product_id bigint NOT NULL
        REFERENCES public.products (product_id),
    tag_id bigint NOT NULL
        REFERENCES public.tags (tag_id),
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE public.orders (
    order_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id),
    customer_id bigint NOT NULL
        REFERENCES public.customers (customer_id),
    order_number varchar(50) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    billing_address_id bigint
        REFERENCES public.addresses (address_id),
    shipping_address_id bigint
        REFERENCES public.addresses (address_id),
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_number_unique
        UNIQUE (organization_id, order_number),
    CONSTRAINT orders_status_value
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (subtotal >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0),
    CONSTRAINT orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES public.orders (order_id),
    product_id bigint NOT NULL
        REFERENCES public.products (product_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_description varchar(300),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative
        CHECK (unit_price >= 0
            AND discount_amount >= 0
            AND line_total >= 0)
);

CREATE TABLE public.app_settings (
    setting_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES public.organizations (organization_id),
    setting_key varchar(150) NOT NULL,
    setting_value text,
    value_type varchar(20) NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_settings_key_unique
        UNIQUE (organization_id, setting_key),
    CONSTRAINT app_settings_type_value
        CHECK (value_type IN ('text', 'integer', 'numeric', 'boolean', 'timestamp'))
);

CREATE TABLE public.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES public.organizations (organization_id),
    actor_name varchar(200),
    event_type varchar(80) NOT NULL,
    entity_type varchar(80),
    entity_id bigint,
    event_payload text,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(120),
    CONSTRAINT audit_events_type_not_blank
        CHECK (length(btrim(event_type)) > 0)
);

CREATE INDEX organizations_active_idx
    ON public.organizations (is_active, organization_name);

CREATE INDEX customers_organization_status_idx
    ON public.customers (organization_id, status, last_name, first_name);

CREATE INDEX customers_email_idx
    ON public.customers (lower(email));

CREATE INDEX addresses_customer_type_idx
    ON public.addresses (customer_id, address_type);

CREATE INDEX products_organization_active_idx
    ON public.products (organization_id, is_active, product_name);

CREATE INDEX products_sku_search_idx
    ON public.products (lower(sku));

CREATE INDEX tags_organization_name_idx
    ON public.tags (organization_id, lower(tag_name));

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_organization_status_idx
    ON public.orders (organization_id, order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id, created_at DESC);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_type, entity_id, event_timestamp DESC);

CREATE INDEX audit_events_organization_time_idx
    ON public.audit_events (organization_id, event_timestamp DESC);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE
    public.organizations,
    public.customers,
    public.addresses,
    public.customer_addresses,
    public.products,
    public.tags,
    public.product_tags,
    public.orders,
    public.order_items,
    public.app_settings,
    public.audit_events
TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.organizations,
    public.customers,
    public.addresses,
    public.customer_addresses,
    public.products,
    public.tags,
    public.product_tags,
    public.orders,
    public.order_items,
    public.app_settings,
    public.audit_events
TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON TABLE
    public.organizations,
    public.customers,
    public.addresses,
    public.customer_addresses,
    public.products,
    public.tags,
    public.product_tags,
    public.orders,
    public.order_items,
    public.app_settings,
    public.audit_events
TO app_reader;

REVOKE DELETE ON TABLE
    public.organizations,
    public.customers,
    public.addresses,
    public.customer_addresses,
    public.products,
    public.tags,
    public.product_tags,
    public.orders,
    public.order_items,
    public.app_settings,
    public.audit_events
FROM app_writer;

REVOKE ALL PRIVILEGES ON TABLE
    public.app_settings
FROM app_reader;

GRANT SELECT (
    setting_id,
    organization_id,
    setting_key,
    value_type,
    is_secret,
    created_at,
    updated_at
)
ON public.app_settings
TO app_reader;