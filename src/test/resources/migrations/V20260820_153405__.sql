DROP VIEW IF EXISTS public.v_order_summary;
DROP FUNCTION IF EXISTS public.get_customer_order_summary(bigint);
DROP TABLE IF EXISTS public.audit_log;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;

CREATE ROLE migration_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.customers (
    customer_id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_account_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_currency_valid
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE public.products (
    product_id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0)
);

CREATE TABLE public.orders (
    order_id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    customer_id bigint NOT NULL,
    order_reference varchar(80) NOT NULL UNIQUE,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'paid', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (total_amount = subtotal - discount_amount + tax_amount + shipping_amount)
);

CREATE TABLE public.order_items (
    order_item_id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES public.orders(order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES public.products(product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (line_discount >= 0),
    CONSTRAINT order_items_total_consistent
        CHECK (line_total = (quantity * unit_price) - line_discount),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.payments (
    payment_id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    order_id bigint NOT NULL,
    payment_reference varchar(100) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(24) NOT NULL DEFAULT 'initiated',
    amount numeric(14,2) NOT NULL,
    processor_code varchar(100),
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_order_fk
        FOREIGN KEY (order_id) REFERENCES public.orders(order_id),
    CONSTRAINT payments_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payments_status_valid
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0)
);

CREATE TABLE public.audit_log (
    audit_id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    entity_name varchar(120) NOT NULL,
    entity_id bigint NOT NULL,
    action_name varchar(40) NOT NULL,
    actor_name varchar(160) NOT NULL DEFAULT CURRENT_USER,
    change_summary text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_log_action_valid
        CHECK (action_name IN ('insert', 'update', 'delete', 'status_change', 'export'))
);

CREATE INDEX customers_status_registered_idx
    ON public.customers (account_status, registered_at DESC);

CREATE INDEX products_active_name_idx
    ON public.products (is_active, product_name);

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_placed_idx
    ON public.orders (order_status, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX payments_order_status_idx
    ON public.payments (order_id, payment_status);

CREATE INDEX audit_log_entity_time_idx
    ON public.audit_log (entity_name, entity_id, occurred_at DESC);

CREATE VIEW public.v_order_summary AS
SELECT
    o.order_id,
    o.order_reference,
    o.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    o.order_status,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    CASE
        WHEN o.order_status = 'cancelled' THEN 'not_revenue'
        WHEN o.order_status IN ('paid', 'fulfilled') THEN 'recognized'
        ELSE 'pending_recognition'
    END AS revenue_classification,
    CASE
        WHEN o.total_amount = 0 THEN 0::numeric
        ELSE ROUND(
            (
                (o.total_amount - o.discount_amount)
                / NULLIF(o.total_amount, 0)
            ) * 100,
            2
        )
    END AS net_value_percentage,
    o.placed_at,
    o.created_at,
    o.updated_at
FROM public.orders AS o
INNER JOIN public.customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN public.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_reference,
    o.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    o.order_status,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    o.placed_at,
    o.created_at,
    o.updated_at;

CREATE FUNCTION public.get_customer_order_summary(p_customer_id bigint)
RETURNS TABLE (
    order_id bigint,
    order_reference varchar,
    order_status varchar,
    item_count bigint,
    total_units numeric,
    total_amount numeric,
    placed_at timestamptz
)
LANGUAGE sql
STABLE
AS $function$
    SELECT
        v.order_id,
        v.order_reference,
        v.order_status,
        v.item_count,
        v.total_units,
        v.total_amount,
        v.placed_at
    FROM public.v_order_summary AS v
    WHERE v.customer_id = p_customer_id
    ORDER BY
        v.placed_at DESC NULLS LAST,
        v.order_id DESC
$function$;

REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.payments FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_log FROM PUBLIC;
REVOKE ALL ON TABLE public.v_order_summary FROM PUBLIC;
REVOKE ALL ON FUNCTION public.get_customer_order_summary(bigint) FROM PUBLIC;

GRANT SELECT ON TABLE public.customers TO migration_reader;
GRANT SELECT ON TABLE public.products TO migration_reader;
GRANT SELECT ON TABLE public.orders TO migration_reader;
GRANT SELECT ON TABLE public.order_items TO migration_reader;
GRANT SELECT ON TABLE public.payments TO migration_reader;
GRANT SELECT ON TABLE public.audit_log TO migration_reader;
GRANT SELECT ON TABLE public.v_order_summary TO migration_reader;
GRANT EXECUTE ON FUNCTION public.get_customer_order_summary(bigint) TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE public.customers TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.products TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.orders TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_items TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.payments TO migration_writer;
GRANT SELECT, INSERT ON TABLE public.audit_log TO migration_writer;
GRANT SELECT ON TABLE public.v_order_summary TO migration_writer;
GRANT EXECUTE ON FUNCTION public.get_customer_order_summary(bigint) TO migration_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;