DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.product_inventory_summary;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.application_settings;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_reader;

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

CREATE ROLE migration_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

GRANT migration_reader TO reporting_user;

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    date_of_birth DATE,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_email_not_blank
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customers_name_not_blank
        CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0)
);

CREATE TABLE public.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id),
    address_type VARCHAR(20) NOT NULL DEFAULT 'shipping',
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_type_allowed
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT addresses_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT addresses_postal_code_not_blank
        CHECK (length(btrim(postal_code)) > 0)
);

CREATE TABLE public.product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES public.product_categories(category_id),
    category_code VARCHAR(60) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0),
    CONSTRAINT product_categories_name_not_blank
        CHECK (length(btrim(category_name)) > 0)
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES public.product_categories(category_id),
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_nonnegative
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT products_reorder_level_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT products_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT products_name_not_blank
        CHECK (length(btrim(product_name)) > 0)
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id),
    billing_address_id BIGINT REFERENCES public.addresses(address_id),
    shipping_address_id BIGINT REFERENCES public.addresses(address_id),
    order_number VARCHAR(40) NOT NULL UNIQUE,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(24) NOT NULL DEFAULT 'unpaid',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_allowed
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.orders(order_id),
    product_id BIGINT NOT NULL REFERENCES public.products(product_id),
    line_number INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(160) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160),
    event_description TEXT NOT NULL,
    event_payload JSON,
    source_ip INET,
    correlation_id UUID,
    CONSTRAINT audit_events_actor_not_blank
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_events_type_not_blank
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_not_blank
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE TABLE public.application_settings (
    setting_id BIGSERIAL PRIMARY KEY,
    setting_key VARCHAR(160) NOT NULL UNIQUE,
    setting_value TEXT,
    value_type VARCHAR(24) NOT NULL DEFAULT 'string',
    is_secret BOOLEAN NOT NULL DEFAULT FALSE,
    description TEXT,
    updated_by VARCHAR(160),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_value_type_allowed
        CHECK (value_type IN ('string', 'integer', 'numeric', 'boolean', 'date', 'timestamp')),
    CONSTRAINT application_settings_key_not_blank
        CHECK (length(btrim(setting_key)) > 0)
);

CREATE UNIQUE INDEX addresses_one_primary_per_customer_type
    ON public.addresses (customer_id, address_type)
    WHERE is_primary = TRUE;

CREATE INDEX addresses_customer_id_idx
    ON public.addresses (customer_id);

CREATE INDEX product_categories_parent_category_id_idx
    ON public.product_categories (parent_category_id);

CREATE INDEX products_category_id_idx
    ON public.products (category_id);

CREATE INDEX products_active_name_idx
    ON public.products (is_active, product_name);

CREATE INDEX orders_customer_created_at_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_at_idx
    ON public.orders (order_status, created_at DESC);

CREATE INDEX order_items_product_id_idx
    ON public.order_items (product_id);

CREATE INDEX audit_events_entity_time_idx
    ON public.audit_events (entity_name, event_time DESC);

CREATE INDEX audit_events_actor_time_idx
    ON public.audit_events (actor_name, event_time DESC);

CREATE INDEX application_settings_value_type_idx
    ON public.application_settings (value_type);

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    count(o.order_id) AS order_count,
    COALESCE(sum(o.total_amount), 0::NUMERIC) AS lifetime_order_value,
    max(o.created_at) AS last_order_at
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

CREATE VIEW public.product_inventory_summary AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    pc.category_name,
    p.quantity_on_hand,
    p.reorder_level,
    CASE
        WHEN p.quantity_on_hand = 0 THEN 'out_of_stock'
        WHEN p.quantity_on_hand <= p.reorder_level THEN 'reorder'
        ELSE 'sufficient'
    END AS inventory_status,
    COALESCE(sum(oi.quantity), 0::BIGINT) AS units_ordered
FROM public.products AS p
JOIN public.product_categories AS pc
    ON pc.category_id = p.category_id
LEFT JOIN public.order_items AS oi
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    pc.category_name,
    p.quantity_on_hand,
    p.reorder_level;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON public.customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.addresses TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.product_categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.products TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.order_items TO application_user;
GRANT SELECT, INSERT ON public.audit_events TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.application_settings TO application_user;
GRANT SELECT ON public.customer_order_summary TO reporting_user;
GRANT SELECT ON public.product_inventory_summary TO reporting_user;
GRANT SELECT ON public.customer_order_summary TO migration_reader;
GRANT SELECT ON public.product_inventory_summary TO migration_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;
REVOKE INSERT, UPDATE, DELETE ON public.customer_order_summary FROM PUBLIC;
REVOKE INSERT, UPDATE, DELETE ON public.product_inventory_summary FROM PUBLIC;
REVOKE ALL ON public.audit_events FROM reporting_user;
REVOKE ALL ON public.application_settings FROM reporting_user;
REVOKE ALL ON public.customers FROM reporting_user;
REVOKE ALL ON public.addresses FROM reporting_user;
REVOKE ALL ON public.products FROM reporting_user;
REVOKE ALL ON public.orders FROM reporting_user;
REVOKE ALL ON public.order_items FROM reporting_user;
REVOKE ALL ON public.product_categories FROM reporting_user;