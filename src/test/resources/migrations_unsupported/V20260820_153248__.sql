DROP VIEW IF EXISTS public.v_customer_account_summary;
DROP VIEW IF EXISTS public.v_order_financial_summary;
DROP VIEW IF EXISTS public.v_product_inventory_status;

DROP TABLE IF EXISTS public.order_line;
DROP TABLE IF EXISTS public.sales_order;
DROP TABLE IF EXISTS public.product_inventory;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer_account;
DROP TABLE IF EXISTS public.audit_event;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS migration_operator;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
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

CREATE TABLE public.customer_account (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    preferred_name varchar(160),
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    account_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customer_account_status_ck
        CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_account_credit_ck
        CHECK (credit_limit >= 0)
);

CREATE TABLE public.customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES public.customer_account(customer_id),
    CONSTRAINT customer_address_type_ck
        CHECK (address_type IN ('billing', 'shipping', 'registered')),
    CONSTRAINT customer_address_country_ck
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.product (
    product_id bigint PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0.0000,
    is_active boolean NOT NULL DEFAULT true,
    launch_date date,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_ck
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT product_lifecycle_ck
        CHECK (discontinued_at IS NULL OR is_active = false)
);

CREATE TABLE public.product_inventory (
    product_id bigint PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    reorder_quantity integer NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    inventory_version bigint NOT NULL DEFAULT 1,
    CONSTRAINT product_inventory_product_fk
        FOREIGN KEY (product_id) REFERENCES public.product(product_id),
    CONSTRAINT product_inventory_quantity_ck
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT product_inventory_reserved_ck
        CHECK (quantity_reserved >= 0 AND quantity_reserved <= quantity_on_hand),
    CONSTRAINT product_inventory_reorder_ck
        CHECK (reorder_threshold >= 0 AND reorder_quantity >= 0)
);

CREATE TABLE public.sales_order (
    order_id bigint PRIMARY KEY,
    order_number varchar(48) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    order_status varchar(24) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES public.customer_account(customer_id),
    CONSTRAINT sales_order_status_ck
        CHECK (order_status IN ('draft', 'placed', 'paid', 'fulfilling', 'fulfilled', 'cancelled')),
    CONSTRAINT sales_order_amounts_ck
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT sales_order_currency_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.order_line (
    order_line_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    extended_amount numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_line_order_fk
        FOREIGN KEY (order_id) REFERENCES public.sales_order(order_id),
    CONSTRAINT order_line_product_fk
        FOREIGN KEY (product_id) REFERENCES public.product(product_id),
    CONSTRAINT order_line_order_number_uq
        UNIQUE (order_id, line_number),
    CONSTRAINT order_line_quantity_ck
        CHECK (quantity > 0),
    CONSTRAINT order_line_price_ck
        CHECK (unit_price >= 0 AND discount_amount >= 0 AND tax_amount >= 0),
    CONSTRAINT order_line_extended_ck
        CHECK (extended_amount >= 0)
);

CREATE TABLE public.audit_event (
    event_id bigint PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    event_message text NOT NULL,
    source_address varchar(120),
    severity varchar(16) NOT NULL DEFAULT 'info',
    CONSTRAINT audit_event_severity_ck
        CHECK (severity IN ('debug', 'info', 'notice', 'warning', 'error', 'critical'))
);

CREATE INDEX customer_account_status_idx
    ON public.customer_account (account_status, registered_at);

CREATE INDEX customer_address_customer_type_idx
    ON public.customer_address (customer_id, address_type, is_primary);

CREATE INDEX product_category_active_idx
    ON public.product (product_category, is_active, product_name);

CREATE INDEX product_inventory_reorder_idx
    ON public.product_inventory (warehouse_code, quantity_on_hand, reorder_threshold);

CREATE INDEX sales_order_customer_status_idx
    ON public.sales_order (customer_id, order_status, created_at);

CREATE INDEX sales_order_placed_at_idx
    ON public.sales_order (placed_at, order_status);

CREATE INDEX order_line_product_idx
    ON public.order_line (product_id, order_id);

CREATE INDEX audit_event_entity_idx
    ON public.audit_event (entity_name, entity_identifier, event_timestamp);

CREATE VIEW public.v_customer_account_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.preferred_name,
    c.email_address,
    c.account_status,
    c.credit_limit,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0.00) AS lifetime_order_value,
    MAX(o.placed_at) AS most_recent_order_at,
    COUNT(DISTINCT a.address_id) AS address_count,
    CASE
        WHEN c.account_status = 'closed' THEN 'inactive'
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'new'
        WHEN COALESCE(SUM(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0.00) >= 10000
            THEN 'strategic'
        WHEN COALESCE(SUM(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0.00) >= 1000
            THEN 'established'
        ELSE 'standard'
    END AS customer_segment
FROM public.customer_account AS c
LEFT JOIN public.sales_order AS o
    ON o.customer_id = c.customer_id
LEFT JOIN public.customer_address AS a
    ON a.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.preferred_name,
    c.email_address,
    c.account_status,
    c.credit_limit;

CREATE VIEW public.v_order_financial_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.legal_name AS customer_name,
    o.order_status,
    o.currency_code,
    COUNT(l.order_line_id) AS line_count,
    COALESCE(SUM(l.quantity), 0) AS item_count,
    COALESCE(SUM(l.extended_amount), 0.00) AS calculated_line_value,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    CASE
        WHEN o.order_status = 'cancelled' THEN 'excluded'
        WHEN o.total_amount = 0 THEN 'zero_value'
        WHEN o.discount_amount > o.subtotal_amount * 0.25 THEN 'high_discount'
        WHEN o.tax_amount > o.subtotal_amount * 0.30 THEN 'high_tax'
        ELSE 'normal'
    END AS financial_review_status
FROM public.sales_order AS o
JOIN public.customer_account AS c
    ON c.customer_id = o.customer_id
LEFT JOIN public.order_line AS l
    ON l.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.legal_name,
    o.order_status,
    o.currency_code,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount;

CREATE VIEW public.v_product_inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.product_category,
    p.unit_price,
    p.is_active,
    i.warehouse_code,
    i.quantity_on_hand,
    i.quantity_reserved,
    i.quantity_on_hand - i.quantity_reserved AS quantity_available,
    i.reorder_threshold,
    i.reorder_quantity,
    CASE
        WHEN p.is_active = false THEN 'inactive'
        WHEN i.quantity_on_hand - i.quantity_reserved <= 0 THEN 'out_of_stock'
        WHEN i.quantity_on_hand - i.quantity_reserved <= i.reorder_threshold THEN 'reorder_required'
        ELSE 'adequate'
    END AS inventory_status,
    CASE
        WHEN i.quantity_on_hand = 0 THEN 1.00
        ELSE ROUND(
            i.quantity_reserved::numeric / NULLIF(i.quantity_on_hand::numeric, 0),
            4
        )
    END AS reservation_ratio
FROM public.product AS p
JOIN public.product_inventory AS i
    ON i.product_id = p.product_id;

REVOKE ALL ON TABLE public.customer_account FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_address FROM PUBLIC;
REVOKE ALL ON TABLE public.product FROM PUBLIC;
REVOKE ALL ON TABLE public.product_inventory FROM PUBLIC;
REVOKE ALL ON TABLE public.sales_order FROM PUBLIC;
REVOKE ALL ON TABLE public.order_line FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_event FROM PUBLIC;
REVOKE ALL ON TABLE public.v_customer_account_summary FROM PUBLIC;
REVOKE ALL ON TABLE public.v_order_financial_summary FROM PUBLIC;
REVOKE ALL ON TABLE public.v_product_inventory_status FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO migration_operator;

GRANT SELECT ON public.customer_account TO application_reader;
GRANT SELECT ON public.customer_address TO application_reader;
GRANT SELECT ON public.product TO application_reader;
GRANT SELECT ON public.product_inventory TO application_reader;
GRANT SELECT ON public.sales_order TO application_reader;
GRANT SELECT ON public.order_line TO application_reader;

GRANT SELECT, INSERT, UPDATE ON public.customer_account TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.customer_address TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.product TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.product_inventory TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.sales_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON public.order_line TO application_user;
GRANT INSERT ON public.audit_event TO application_user;

GRANT SELECT ON public.v_customer_account_summary TO reporting_user;
GRANT SELECT ON public.v_order_financial_summary TO reporting_user;
GRANT SELECT ON public.v_product_inventory_status TO reporting_user;
GRANT SELECT ON public.audit_event TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON public.customer_account TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.customer_address TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.product TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.product_inventory TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.sales_order TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.order_line TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.audit_event TO migration_operator;
GRANT SELECT ON public.v_customer_account_summary TO migration_operator;
GRANT SELECT ON public.v_order_financial_summary TO migration_operator;
GRANT SELECT ON public.v_product_inventory_status TO migration_operator;

GRANT application_reader TO application_user;
GRANT application_reader TO reporting_user;

COMMENT ON TABLE public.customer_account IS 'Primary customer identity and commercial account records';
COMMENT ON TABLE public.customer_address IS 'Customer billing, shipping, and registered addresses';
COMMENT ON TABLE public.product IS 'Sellable product catalog';
COMMENT ON TABLE public.product_inventory IS 'Warehouse-level inventory balances and replenishment thresholds';
COMMENT ON TABLE public.sales_order IS 'Customer order headers and financial totals';
COMMENT ON TABLE public.order_line IS 'Individual products and quantities belonging to an order';
COMMENT ON TABLE public.audit_event IS 'Operational and security audit trail';