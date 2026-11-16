DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.account_activity_summary;
DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.payment_transaction;
DROP TABLE IF EXISTS public.shipment_item;
DROP TABLE IF EXISTS public.shipment;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.sales_order;
DROP TABLE IF EXISTS public.product_category;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer;
DROP TABLE IF EXISTS public.account;
DROP TABLE IF EXISTS public.currency;
DROP TABLE IF EXISTS public.region;

DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_application;
DROP ROLE IF EXISTS migration_reporting;

CREATE ROLE migration_readonly NOLOGIN;
CREATE ROLE migration_application LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.region (
    region_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    region_code character varying(16) NOT NULL UNIQUE,
    region_name character varying(120) NOT NULL UNIQUE,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.currency (
    currency_code character(3) PRIMARY KEY,
    currency_name character varying(80) NOT NULL UNIQUE,
    decimal_places smallint NOT NULL DEFAULT 2,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT currency_decimal_places_valid CHECK (decimal_places BETWEEN 0 AND 6)
);

CREATE TABLE public.account (
    account_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_code character varying(40) NOT NULL UNIQUE,
    account_name character varying(180) NOT NULL,
    account_status character varying(24) NOT NULL DEFAULT 'active',
    default_currency_code character(3) NOT NULL,
    region_id bigint NOT NULL,
    opened_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamp with time zone,
    metadata_text text,
    CONSTRAINT account_status_valid CHECK (account_status IN ('pending', 'active', 'suspended', 'closed')),
    CONSTRAINT account_dates_valid CHECK (closed_at IS NULL OR closed_at >= opened_at),
    CONSTRAINT account_currency_fk FOREIGN KEY (default_currency_code)
        REFERENCES public.currency (currency_code),
    CONSTRAINT account_region_fk FOREIGN KEY (region_id)
        REFERENCES public.region (region_id)
);

CREATE TABLE public.customer (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint NOT NULL,
    external_reference character varying(80) NOT NULL,
    first_name character varying(100) NOT NULL,
    last_name character varying(100) NOT NULL,
    email_address character varying(320) NOT NULL,
    phone_number character varying(40),
    customer_status character varying(24) NOT NULL DEFAULT 'active',
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamp with time zone,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    CONSTRAINT customer_external_reference_unique UNIQUE (account_id, external_reference),
    CONSTRAINT customer_email_unique UNIQUE (account_id, email_address),
    CONSTRAINT customer_status_valid CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT customer_last_seen_valid CHECK (last_seen_at IS NULL OR last_seen_at >= registered_at),
    CONSTRAINT customer_account_fk FOREIGN KEY (account_id)
        REFERENCES public.account (account_id)
        ON DELETE CASCADE
);

CREATE TABLE public.customer_address (
    address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type character varying(20) NOT NULL,
    line_one character varying(180) NOT NULL,
    line_two character varying(180),
    city character varying(100) NOT NULL,
    state_province character varying(100),
    postal_code character varying(32) NOT NULL,
    country_code character(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_customer_fk FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id)
        ON DELETE CASCADE
);

CREATE TABLE public.product_category (
    category_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    parent_category_id bigint,
    category_code character varying(40) NOT NULL UNIQUE,
    category_name character varying(160) NOT NULL,
    category_description text,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_parent_fk FOREIGN KEY (parent_category_id)
        REFERENCES public.product_category (category_id)
        ON DELETE SET NULL
);

CREATE TABLE public.product (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id bigint NOT NULL,
    sku character varying(64) NOT NULL UNIQUE,
    product_name character varying(200) NOT NULL,
    product_description text,
    unit_price numeric(18, 4) NOT NULL,
    tax_rate numeric(8, 5) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_available boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT product_inventory_valid CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_threshold_valid CHECK (reorder_threshold >= 0),
    CONSTRAINT product_category_fk FOREIGN KEY (category_id)
        REFERENCES public.product_category (category_id)
);

CREATE TABLE public.sales_order (
    order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number character varying(48) NOT NULL UNIQUE,
    order_status character varying(24) NOT NULL DEFAULT 'draft',
    currency_code character(3) NOT NULL,
    subtotal_amount numeric(18, 4) NOT NULL DEFAULT 0,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18, 4) NOT NULL DEFAULT 0,
    total_amount numeric(18, 4) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_status_valid CHECK (order_status IN ('draft', 'placed', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT sales_order_amounts_valid CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
    ),
    CONSTRAINT sales_order_dates_valid CHECK (fulfilled_at IS NULL OR placed_at IS NOT NULL AND fulfilled_at >= placed_at),
    CONSTRAINT sales_order_account_fk FOREIGN KEY (account_id)
        REFERENCES public.account (account_id),
    CONSTRAINT sales_order_customer_fk FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT sales_order_currency_fk FOREIGN KEY (currency_code)
        REFERENCES public.currency (currency_code)
);

CREATE TABLE public.order_item (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18, 4) NOT NULL,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    line_total numeric(18, 4) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_line_unique UNIQUE (order_id, line_number),
    CONSTRAINT order_item_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_valid CHECK (line_total = quantity * unit_price - discount_amount + tax_amount),
    CONSTRAINT order_item_order_fk FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk FOREIGN KEY (product_id)
        REFERENCES public.product (product_id)
);

CREATE TABLE public.shipment (
    shipment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number character varying(120),
    carrier_name character varying(100),
    shipment_status character varying(24) NOT NULL DEFAULT 'pending',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    destination_address_id bigint NOT NULL,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipment_dates_valid CHECK (delivered_at IS NULL OR shipped_at IS NOT NULL AND delivered_at >= shipped_at),
    CONSTRAINT shipment_order_fk FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_address_fk FOREIGN KEY (destination_address_id)
        REFERENCES public.customer_address (address_id)
);

CREATE TABLE public.shipment_item (
    shipment_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_quantity_valid CHECK (quantity > 0),
    CONSTRAINT shipment_item_unique UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_item_shipment_fk FOREIGN KEY (shipment_id)
        REFERENCES public.shipment (shipment_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_item_order_item_fk FOREIGN KEY (order_item_id)
        REFERENCES public.order_item (order_item_id)
);

CREATE TABLE public.payment_transaction (
    payment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference character varying(100) NOT NULL UNIQUE,
    payment_method character varying(32) NOT NULL,
    payment_status character varying(24) NOT NULL DEFAULT 'authorized',
    amount numeric(18, 4) NOT NULL,
    processed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    failure_reason text,
    CONSTRAINT payment_method_valid CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_status_valid CHECK (payment_status IN ('authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_amount_valid CHECK (amount > 0),
    CONSTRAINT payment_transaction_order_fk FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id)
        ON DELETE CASCADE
);

CREATE TABLE public.audit_event (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint,
    event_type character varying(80) NOT NULL,
    entity_name character varying(80) NOT NULL,
    entity_identifier character varying(120) NOT NULL,
    actor_name character varying(160) NOT NULL,
    event_payload text,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_account_fk FOREIGN KEY (account_id)
        REFERENCES public.account (account_id)
        ON DELETE SET NULL
);

CREATE INDEX customer_account_status_idx
    ON public.customer (account_id, customer_status);

CREATE INDEX product_category_available_idx
    ON public.product (category_id, is_available);

CREATE INDEX sales_order_customer_created_idx
    ON public.sales_order (customer_id, created_at DESC);

CREATE INDEX sales_order_status_created_idx
    ON public.sales_order (order_status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON public.order_item (product_id);

CREATE INDEX payment_transaction_order_status_idx
    ON public.payment_transaction (order_id, payment_status);

CREATE INDEX audit_event_entity_idx
    ON public.audit_event (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email_address,
    count(DISTINCT so.order_id) AS order_count,
    coalesce(sum(so.total_amount) FILTER (WHERE so.order_status <> 'cancelled'), 0::numeric) AS lifetime_order_value,
    max(so.created_at) AS most_recent_order_at
FROM public.customer AS c
LEFT JOIN public.sales_order AS so
    ON so.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW public.account_activity_summary AS
SELECT
    a.account_id,
    a.account_code,
    a.account_name,
    r.region_name,
    count(DISTINCT c.customer_id) AS customer_count,
    count(DISTINCT so.order_id) AS order_count,
    coalesce(sum(so.total_amount) FILTER (WHERE so.order_status IN ('paid', 'fulfilled')), 0::numeric) AS recognized_revenue,
    max(so.created_at) AS last_order_at
FROM public.account AS a
JOIN public.region AS r
    ON r.region_id = a.region_id
LEFT JOIN public.customer AS c
    ON c.account_id = a.account_id
LEFT JOIN public.sales_order AS so
    ON so.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.account_name,
    r.region_name;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_application;
GRANT USAGE ON SCHEMA public TO migration_reporting;

GRANT SELECT ON public.region TO migration_readonly;
GRANT SELECT ON public.currency TO migration_readonly;
GRANT SELECT ON public.account TO migration_readonly;
GRANT SELECT ON public.customer TO migration_readonly;
GRANT SELECT ON public.customer_address TO migration_readonly;
GRANT SELECT ON public.product_category TO migration_readonly;
GRANT SELECT ON public.product TO migration_readonly;
GRANT SELECT ON public.sales_order TO migration_readonly;
GRANT SELECT ON public.order_item TO migration_readonly;
GRANT SELECT ON public.shipment TO migration_readonly;
GRANT SELECT ON public.shipment_item TO migration_readonly;
GRANT SELECT ON public.payment_transaction TO migration_readonly;
GRANT SELECT ON public.audit_event TO migration_readonly;
GRANT SELECT ON public.customer_order_summary TO migration_readonly;
GRANT SELECT ON public.account_activity_summary TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON public.account TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.customer TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.customer_address TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.product TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.sales_order TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.order_item TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.shipment TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.shipment_item TO migration_application;
GRANT SELECT, INSERT, UPDATE ON public.payment_transaction TO migration_application;
GRANT SELECT, INSERT ON public.audit_event TO migration_application;
GRANT SELECT ON public.region TO migration_application;
GRANT SELECT ON public.currency TO migration_application;
GRANT SELECT ON public.product_category TO migration_application;

GRANT SELECT ON public.account TO migration_reporting;
GRANT SELECT ON public.customer TO migration_reporting;
GRANT SELECT ON public.sales_order TO migration_reporting;
GRANT SELECT ON public.order_item TO migration_reporting;
GRANT SELECT ON public.payment_transaction TO migration_reporting;
GRANT SELECT ON public.customer_order_summary TO migration_reporting;
GRANT SELECT ON public.account_activity_summary TO migration_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_application;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reporting;

GRANT migration_readonly TO migration_reporting;
GRANT migration_readonly TO migration_application;