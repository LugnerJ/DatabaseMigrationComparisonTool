DROP VIEW IF EXISTS public.v_customer_order_summary;
DROP VIEW IF EXISTS public.v_product_inventory;
DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.payment_transaction;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.sales_order;
DROP TABLE IF EXISTS public.product_category;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer_account;
DROP TABLE IF EXISTS public.warehouse;
DROP TABLE IF EXISTS public.app_setting;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS reporting_app;
DROP ROLE IF EXISTS warehouse_app;

CREATE ROLE migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE reporting_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE warehouse_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE public.customer_account (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    display_name varchar(180) NOT NULL,
    phone_number varchar(40),
    account_status varchar(24) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0.00,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    last_login_at timestamptz
);

CREATE TABLE public.customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES public.customer_account(customer_id) ON DELETE CASCADE,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(180) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    locality varchar(120) NOT NULL,
    region_code varchar(40),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE public.product_category (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES public.product_category(category_id),
    category_code varchar(40) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_visible boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.product (
    product_id bigserial PRIMARY KEY,
    category_id bigint REFERENCES public.product_category(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2),
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    available_quantity integer NOT NULL DEFAULT 0,
    reserved_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_id bigint REFERENCES public.customer_address(address_id),
    capacity_units integer NOT NULL DEFAULT 0,
    operating_timezone varchar(80) NOT NULL DEFAULT 'UTC',
    is_operational boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.sales_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES public.customer_account(customer_id),
    shipping_address_id bigint REFERENCES public.customer_address(address_id),
    billing_address_id bigint REFERENCES public.customer_address(address_id),
    order_number varchar(50) NOT NULL UNIQUE,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.sales_order(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES public.product(product_id),
    warehouse_id bigint REFERENCES public.warehouse(warehouse_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    fulfillment_status varchar(24) NOT NULL DEFAULT 'unallocated',
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (order_id, line_number)
);

CREATE TABLE public.payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.sales_order(order_id) ON DELETE CASCADE,
    customer_id bigint NOT NULL REFERENCES public.customer_account(customer_id),
    transaction_reference varchar(100) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    provider_transaction_id varchar(160),
    payment_method varchar(32) NOT NULL,
    payment_status varchar(24) NOT NULL DEFAULT 'initiated',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL,
    failure_code varchar(80),
    failure_message text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE TABLE public.audit_event (
    audit_event_id bigserial PRIMARY KEY,
    actor_role varchar(128) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    request_identifier varchar(160),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    source_ip_text varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.app_setting (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    value_type varchar(30) NOT NULL DEFAULT 'text',
    environment_name varchar(40) NOT NULL DEFAULT 'production',
    is_sensitive boolean NOT NULL DEFAULT false,
    description text,
    updated_by varchar(128) NOT NULL,
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX idx_customer_account_status
    ON public.customer_account (account_status);

CREATE INDEX idx_customer_account_created_at
    ON public.customer_account (created_at DESC);

CREATE INDEX idx_customer_address_customer
    ON public.customer_address (customer_id);

CREATE INDEX idx_product_category_parent
    ON public.product_category (parent_category_id);

CREATE INDEX idx_product_active_category
    ON public.product (category_id, is_active);

CREATE INDEX idx_product_inventory_level
    ON public.product (available_quantity, reserved_quantity);

CREATE INDEX idx_sales_order_customer_created
    ON public.sales_order (customer_id, created_at DESC);

CREATE INDEX idx_sales_order_status_created
    ON public.sales_order (order_status, created_at DESC);

CREATE INDEX idx_order_item_product
    ON public.order_item (product_id);

CREATE INDEX idx_payment_transaction_order
    ON public.payment_transaction (order_id);

CREATE INDEX idx_payment_transaction_status
    ON public.payment_transaction (payment_status, created_at DESC);

CREATE INDEX idx_audit_event_entity_time
    ON public.audit_event (entity_name, entity_identifier, occurred_at DESC);

CREATE INDEX idx_audit_event_payload
    ON public.audit_event USING gin (event_payload);

CREATE INDEX idx_customer_metadata
    ON public.customer_account USING gin (metadata);

CREATE INDEX idx_product_attributes
    ON public.product USING gin (attributes);

CREATE VIEW public.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email_address,
    c.display_name,
    count(DISTINCT o.order_id) AS order_count,
    count(oi.order_item_id) AS item_line_count,
    coalesce(sum(oi.quantity), 0)::bigint AS total_units_ordered,
    coalesce(sum(o.total_amount), 0.00)::numeric(18,2) AS gross_order_value,
    coalesce(sum(
        CASE
            WHEN o.order_status IN ('cancelled', 'refunded') THEN 0.00
            ELSE o.total_amount
        END
    ), 0.00)::numeric(18,2) AS realized_order_value,
    max(o.created_at) AS most_recent_order_at,
    min(o.created_at) AS first_order_at
FROM public.customer_account AS c
LEFT JOIN public.sales_order AS o
    ON o.customer_id = c.customer_id
LEFT JOIN public.order_item AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.email_address,
    c.display_name;

CREATE VIEW public.v_product_inventory AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    coalesce(pc.category_name, 'Uncategorized') AS category_name,
    p.available_quantity,
    p.reserved_quantity,
    p.available_quantity - p.reserved_quantity AS free_quantity,
    p.reorder_threshold,
    CASE
        WHEN p.available_quantity - p.reserved_quantity <= p.reorder_threshold
            THEN true
        ELSE false
    END AS requires_reorder,
    round(
        (
            (p.available_quantity - p.reserved_quantity)::numeric
            * coalesce(p.cost_price, 0.00)
        ),
        2
    )::numeric(18,2) AS inventory_cost_value
FROM public.product AS p
LEFT JOIN public.product_category AS pc
    ON pc.category_id = p.category_id
WHERE p.is_active = true;

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO reporting_app;
GRANT USAGE ON SCHEMA public TO warehouse_app;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.customer_account,
       public.customer_address,
       public.product_category,
       public.product,
       public.warehouse,
       public.sales_order,
       public.order_item,
       public.payment_transaction,
       public.audit_event,
       public.app_setting
    TO migration_app;

GRANT SELECT
    ON public.customer_account,
       public.customer_address,
       public.product_category,
       public.product,
       public.warehouse,
       public.sales_order,
       public.order_item,
       public.payment_transaction,
       public.v_customer_order_summary,
       public.v_product_inventory
    TO reporting_app;

GRANT SELECT, INSERT, UPDATE
    ON public.product,
       public.warehouse,
       public.order_item,
       public.audit_event
    TO warehouse_app;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_app;

GRANT USAGE, SELECT
    ON SEQUENCE public.product_product_id_seq
    TO warehouse_app;

REVOKE UPDATE, DELETE
    ON public.customer_account,
       public.customer_address,
       public.sales_order,
       public.payment_transaction
    FROM reporting_app;

REVOKE INSERT, DELETE
    ON public.product,
       public.warehouse
    FROM reporting_app;

REVOKE ALL
    ON public.app_setting
    FROM reporting_app, warehouse_app;

GRANT SELECT
    ON public.app_setting
    TO migration_app;

GRANT INSERT
    ON public.audit_event
    TO reporting_app;

GRANT SELECT
    ON public.audit_event
    TO warehouse_app;