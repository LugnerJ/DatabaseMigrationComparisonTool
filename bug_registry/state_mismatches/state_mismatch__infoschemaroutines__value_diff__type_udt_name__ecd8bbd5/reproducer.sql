-- Reproducer for state_mismatch__infoschemaroutines__value_diff__type_udt_name__ecd8bbd5
-- Signature: STATE_MISMATCH|infoSchemaRoutines|VALUE_DIFF|type_udt_name
-- Reduced from V20260820_153405__.sql: 54 -> 5 statements, 549 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE public.customers (
    customer_id bigint,
    first_name varchar(120),
    last_name varchar(120),
    email varchar(320)
);

CREATE TABLE public.orders (
    order_id bigint,
    customer_id bigint,
    order_reference varchar(80),
    order_status varchar(24),
    subtotal numeric(14,2),
    discount_amount numeric(14,2),
    tax_amount numeric(14,2),
    shipping_amount numeric(14,2),
    total_amount numeric(14,2),
    placed_at timestamptz,
    created_at timestamptz,
    updated_at timestamptz
);

CREATE TABLE public.order_items (
    order_item_id bigint,
    order_id bigint,
    quantity integer
);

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
