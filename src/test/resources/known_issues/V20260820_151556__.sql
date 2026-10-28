DROP VIEW IF EXISTS public.customer_order_summary;
DROP FUNCTION IF EXISTS public.calculate_order_total(bigint);
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.application_settings;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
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

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.customers
(
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    external_reference varchar(120) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    birth_date date,
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_external_reference_unique UNIQUE (external_reference),
    CONSTRAINT customers_email_unique UNIQUE (email),
    CONSTRAINT customers_credit_limit_positive CHECK (credit_limit >= 0),
    CONSTRAINT customers_status_valid CHECK (account_status IN ('active', 'suspended', 'closed'))
);

CREATE TABLE public.categories
(
    category_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    parent_category_id bigint,
    category_name varchar(160) NOT NULL,
    category_slug varchar(180) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_visible boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_name_unique UNIQUE (category_name),
    CONSTRAINT categories_slug_unique UNIQUE (category_slug),
    CONSTRAINT categories_display_order_valid CHECK (display_order >= 0),
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.categories (category_id)
);

CREATE TABLE public.product_categories
(
    product_category_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id bigint NOT NULL,
    category_code varchar(80) NOT NULL,
    category_name varchar(160) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    is_active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_code_unique UNIQUE (category_code),
    CONSTRAINT product_categories_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE public.products
(
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    is_active boolean NOT NULL DEFAULT true,
    searchable_text text,
    specifications json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_unique UNIQUE (sku),
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.categories (category_id),
    CONSTRAINT products_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_valid CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_valid CHECK (reorder_threshold >= 0),
    CONSTRAINT products_weight_valid CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE public.orders
(
    order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(40) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    billing_address json,
    shipping_address json,
    notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_number_unique UNIQUE (order_number),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id),
    CONSTRAINT orders_status_valid CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_status_valid CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded')),
    CONSTRAINT orders_fulfillment_status_valid CHECK (fulfillment_status IN ('unfulfilled', 'processing', 'shipped', 'delivered')),
    CONSTRAINT orders_amounts_nonnegative CHECK (
        subtotal >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    )
);

CREATE TABLE public.order_items
(
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_position integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    product_snapshot json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_position_unique UNIQUE (order_id, item_position),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id),
    CONSTRAINT order_items_position_valid CHECK (item_position > 0),
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_valid CHECK (line_total >= 0)
);

CREATE TABLE public.audit_events
(
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_identifier uuid NOT NULL DEFAULT gen_random_uuid(),
    actor_name varchar(160),
    event_type varchar(100) NOT NULL,
    entity_name varchar(160),
    entity_identifier varchar(160),
    event_payload json,
    source_ip_text varchar(80),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_identifier_unique UNIQUE (event_identifier)
);

CREATE TABLE public.application_settings
(
    setting_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    setting_key varchar(180) NOT NULL,
    setting_value text,
    value_type varchar(30) NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    is_editable boolean NOT NULL DEFAULT true,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_key_unique UNIQUE (setting_key),
    CONSTRAINT application_settings_type_valid CHECK (value_type IN ('text', 'integer', 'decimal', 'boolean', 'json'))
);

ALTER TABLE public.customers OWNER TO migration_owner;
ALTER TABLE public.categories OWNER TO migration_owner;
ALTER TABLE public.product_categories OWNER TO migration_owner;
ALTER TABLE public.products OWNER TO migration_owner;
ALTER TABLE public.orders OWNER TO migration_owner;
ALTER TABLE public.order_items OWNER TO migration_owner;
ALTER TABLE public.audit_events OWNER TO migration_owner;
ALTER TABLE public.application_settings OWNER TO migration_owner;

CREATE INDEX customers_last_name_email_idx
    ON public.customers (last_name, first_name, email);

CREATE INDEX customers_active_idx
    ON public.customers (customer_id)
    WHERE account_status = 'active';

CREATE INDEX categories_parent_display_idx
    ON public.categories (parent_category_id, display_order);

CREATE INDEX products_category_active_idx
    ON public.products (category_id, is_active);

CREATE INDEX products_name_search_idx
    ON public.products
    USING btree (lower(product_name));

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON public.orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX audit_events_entity_time_idx
    ON public.audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE UNIQUE INDEX application_settings_editable_key_idx
    ON public.application_settings (setting_key, is_editable);

CREATE OR REPLACE FUNCTION public.calculate_order_total(input_order_id bigint)
RETURNS numeric(14,2)
LANGUAGE SQL
STABLE
AS $function$
    SELECT COALESCE(
        ROUND(
            SUM(
                (oi.quantity::numeric * oi.unit_price)
                - oi.discount_amount
                + oi.tax_amount
            ),
            2
        ),
        0.00
    )
    FROM public.order_items AS oi
    WHERE oi.order_id = input_order_id;
$function$;

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id)::bigint AS order_count,
    COALESCE(SUM(o.total_amount), 0.00)::numeric(14,2) AS lifetime_order_value,
    MAX(o.created_at) AS latest_order_at,
    COALESCE(
        SUM(
            CASE
                WHEN o.order_status = 'completed' THEN o.total_amount
                ELSE 0.00
            END
        ),
        0.00
    )::numeric(14,2) AS completed_order_value
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON public.customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.product_categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.products TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.order_items TO application_user;
GRANT INSERT, SELECT ON public.audit_events TO application_user;
GRANT SELECT ON public.application_settings TO application_user;

GRANT SELECT ON public.customers TO reporting_user;
GRANT SELECT ON public.categories TO reporting_user;
GRANT SELECT ON public.product_categories TO reporting_user;
GRANT SELECT ON public.products TO reporting_user;
GRANT SELECT ON public.orders TO reporting_user;
GRANT SELECT ON public.order_items TO reporting_user;
GRANT SELECT ON public.audit_events TO reporting_user;
GRANT SELECT ON public.application_settings TO reporting_user;
GRANT SELECT ON public.customer_order_summary TO reporting_user;

GRANT EXECUTE ON FUNCTION public.calculate_order_total(bigint) TO application_user;
GRANT EXECUTE ON FUNCTION public.calculate_order_total(bigint) TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
REVOKE INSERT, UPDATE, DELETE ON public.audit_events FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON public.application_settings FROM application_user;

ALTER DEFAULT PRIVILEGES FOR ROLE migration_owner IN SCHEMA public
    GRANT SELECT ON TABLES TO reporting_user;

ALTER DEFAULT PRIVILEGES FOR ROLE migration_owner IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE ON TABLES TO application_user;

ALTER DEFAULT PRIVILEGES FOR ROLE migration_owner IN SCHEMA public
    GRANT USAGE, SELECT ON SEQUENCES TO application_user;