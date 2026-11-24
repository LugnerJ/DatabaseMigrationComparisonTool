DROP VIEW IF EXISTS public.v_customer_account_summary;
DROP VIEW IF EXISTS public.v_order_fulfillment_dashboard;
DROP VIEW IF EXISTS public.v_monthly_revenue_summary;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_accounts;
DROP TABLE IF EXISTS public.organizations;
DROP ROLE IF EXISTS migration_app_owner;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;

CREATE ROLE migration_app_owner NOLOGIN;
CREATE ROLE migration_app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.organizations (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(300),
    industry_code varchar(20),
    country_code char(2) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    annual_revenue numeric(18,2) NOT NULL DEFAULT 0.00,
    employee_count integer NOT NULL DEFAULT 0,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_revenue_nonnegative
        CHECK (annual_revenue >= 0),
    CONSTRAINT organizations_employee_count_nonnegative
        CHECK (employee_count >= 0),
    CONSTRAINT organizations_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.customer_accounts (
    customer_account_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_customer_reference varchar(100) NOT NULL,
    account_name varchar(200) NOT NULL,
    billing_email varchar(320),
    account_status varchar(30) NOT NULL DEFAULT 'prospect',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    current_balance numeric(18,2) NOT NULL DEFAULT 0.00,
    risk_score numeric(6,3),
    last_contacted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_accounts_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT customer_accounts_reference_unique
        UNIQUE (organization_id, external_customer_reference),
    CONSTRAINT customer_accounts_status_valid
        CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_accounts_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_accounts_risk_score_range
        CHECK (risk_score IS NULL OR risk_score BETWEEN 0 AND 100)
);

CREATE TABLE public.products (
    product_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(250) NOT NULL,
    product_description text,
    product_category varchar(100),
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0.0000,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0.0000,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_range
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_nonnegative
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE public.orders (
    order_id bigint PRIMARY KEY,
    customer_account_id bigint NOT NULL,
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    submitted_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_account_fk
        FOREIGN KEY (customer_account_id)
        REFERENCES public.customer_accounts (customer_account_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('draft', 'submitted', 'approved', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_reconciliation
        CHECK (
            total_amount = subtotal - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE public.order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    item_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id),
    CONSTRAINT order_items_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_reconciliation
        CHECK (
            line_total = (quantity * unit_price) - discount_amount + tax_amount
        )
);

CREATE TABLE public.audit_events (
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint,
    customer_account_id bigint,
    order_id bigint,
    actor_identifier varchar(200) NOT NULL,
    event_type varchar(100) NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier uuid,
    source_system varchar(100),
    before_state json,
    after_state json,
    event_message text,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT audit_events_customer_fk
        FOREIGN KEY (customer_account_id)
        REFERENCES public.customer_accounts (customer_account_id),
    CONSTRAINT audit_events_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id),
    CONSTRAINT audit_events_event_type_nonempty
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_actor_nonempty
        CHECK (length(trim(actor_identifier)) > 0)
);

CREATE INDEX organizations_active_country_idx
    ON public.organizations (country_code, is_active);

CREATE INDEX customer_accounts_status_updated_idx
    ON public.customer_accounts (account_status, updated_at DESC);

CREATE INDEX products_category_availability_idx
    ON public.products (product_category, is_discontinued, inventory_quantity);

CREATE INDEX orders_customer_status_date_idx
    ON public.orders (customer_account_id, order_status, ordered_at DESC);

CREATE INDEX orders_submitted_date_idx
    ON public.orders (submitted_at DESC)
    WHERE submitted_at IS NOT NULL;

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX audit_events_order_timestamp_idx
    ON public.audit_events (order_id, event_timestamp DESC);

CREATE INDEX audit_events_event_type_timestamp_idx
    ON public.audit_events (event_type, event_timestamp DESC);

CREATE VIEW public.v_customer_account_summary AS
SELECT
    ca.customer_account_id,
    ca.organization_id,
    o.organization_code,
    o.organization_name,
    ca.external_customer_reference,
    ca.account_name,
    ca.billing_email,
    ca.account_status,
    ca.credit_limit,
    ca.current_balance,
    ca.credit_limit - ca.current_balance AS available_credit,
    CASE
        WHEN ca.credit_limit = 0 THEN 0::numeric
        ELSE round((ca.current_balance / ca.credit_limit) * 100, 2)
    END AS utilization_percentage,
    CASE
        WHEN ca.account_status = 'closed' THEN 'inactive'
        WHEN ca.current_balance > ca.credit_limit THEN 'over_limit'
        WHEN ca.risk_score IS NOT NULL AND ca.risk_score >= 75 THEN 'high_risk'
        WHEN ca.risk_score IS NOT NULL AND ca.risk_score >= 45 THEN 'medium_risk'
        ELSE 'standard'
    END AS account_health,
    coalesce(ca.last_contacted_at, ca.created_at) AS most_recent_engagement,
    ca.created_at,
    ca.updated_at
FROM public.customer_accounts AS ca
JOIN public.organizations AS o
    ON o.organization_id = ca.organization_id;

CREATE VIEW public.v_order_fulfillment_dashboard AS
SELECT
    ord.order_id,
    ord.order_number,
    ord.order_status,
    ord.currency_code,
    ord.ordered_at,
    ord.submitted_at,
    ord.fulfilled_at,
    ca.customer_account_id,
    ca.account_name,
    o.organization_id,
    o.organization_code,
    o.organization_name,
    count(oi.order_item_id) AS item_count,
    coalesce(sum(oi.quantity), 0::numeric) AS total_quantity,
    coalesce(sum(oi.line_total), 0::numeric) AS calculated_line_total,
    ord.subtotal,
    ord.discount_amount,
    ord.tax_amount,
    ord.shipping_amount,
    ord.total_amount,
    CASE
        WHEN ord.order_status = 'cancelled' THEN 'cancelled'
        WHEN ord.fulfilled_at IS NOT NULL THEN 'complete'
        WHEN ord.submitted_at IS NULL THEN 'awaiting_submission'
        WHEN current_timestamp - ord.submitted_at > interval '7 days' THEN 'delayed'
        ELSE 'in_progress'
    END AS fulfillment_condition,
    CASE
        WHEN ord.total_amount = 0 THEN 0::numeric
        ELSE round((ord.discount_amount / ord.total_amount) * 100, 2)
    END AS discount_percentage
FROM public.orders AS ord
JOIN public.customer_accounts AS ca
    ON ca.customer_account_id = ord.customer_account_id
JOIN public.organizations AS o
    ON o.organization_id = ca.organization_id
LEFT JOIN public.order_items AS oi
    ON oi.order_id = ord.order_id
GROUP BY
    ord.order_id,
    ord.order_number,
    ord.order_status,
    ord.currency_code,
    ord.ordered_at,
    ord.submitted_at,
    ord.fulfilled_at,
    ca.customer_account_id,
    ca.account_name,
    o.organization_id,
    o.organization_code,
    o.organization_name,
    ord.subtotal,
    ord.discount_amount,
    ord.tax_amount,
    ord.shipping_amount,
    ord.total_amount;

CREATE VIEW public.v_monthly_revenue_summary AS
SELECT
    o.organization_id,
    o.organization_code,
    date_trunc('month', ord.ordered_at)::date AS revenue_month,
    count(DISTINCT ord.order_id) AS order_count,
    count(DISTINCT ca.customer_account_id) AS customer_count,
    sum(ord.subtotal) AS gross_subtotal,
    sum(ord.discount_amount) AS total_discounts,
    sum(ord.tax_amount) AS total_tax,
    sum(ord.shipping_amount) AS total_shipping,
    sum(ord.total_amount) AS recognized_revenue,
    round(
        CASE
            WHEN sum(ord.subtotal) = 0 THEN 0::numeric
            ELSE (sum(ord.discount_amount) / sum(ord.subtotal)) * 100
        END,
        2
    ) AS effective_discount_rate,
    round(
        CASE
            WHEN count(DISTINCT ord.order_id) = 0 THEN 0::numeric
            ELSE sum(ord.total_amount) / count(DISTINCT ord.order_id)
        END,
        2
    ) AS average_order_value
FROM public.orders AS ord
JOIN public.customer_accounts AS ca
    ON ca.customer_account_id = ord.customer_account_id
JOIN public.organizations AS o
    ON o.organization_id = ca.organization_id
WHERE ord.order_status IN ('approved', 'fulfilled')
GROUP BY
    o.organization_id,
    o.organization_code,
    date_trunc('month', ord.ordered_at)::date;

REVOKE ALL ON TABLE public.organizations FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_accounts FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;
REVOKE ALL ON TABLE public.v_customer_account_summary FROM PUBLIC;
REVOKE ALL ON TABLE public.v_order_fulfillment_dashboard FROM PUBLIC;
REVOKE ALL ON TABLE public.v_monthly_revenue_summary FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE public.organizations TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.customer_accounts TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.products TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.orders TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.order_items TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.audit_events TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.v_customer_account_summary TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.v_order_fulfillment_dashboard TO migration_app_owner;
GRANT ALL PRIVILEGES ON TABLE public.v_monthly_revenue_summary TO migration_app_owner;

GRANT SELECT ON TABLE public.organizations TO migration_app_reader;
GRANT SELECT ON TABLE public.customer_accounts TO migration_app_reader;
GRANT SELECT ON TABLE public.products TO migration_app_reader;
GRANT SELECT ON TABLE public.orders TO migration_app_reader;
GRANT SELECT ON TABLE public.order_items TO migration_app_reader;
GRANT SELECT ON TABLE public.audit_events TO migration_app_reader;
GRANT SELECT ON TABLE public.v_customer_account_summary TO migration_app_reader;
GRANT SELECT ON TABLE public.v_order_fulfillment_dashboard TO migration_app_reader;
GRANT SELECT ON TABLE public.v_monthly_revenue_summary TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE public.organizations TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_accounts TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.products TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.orders TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_items TO migration_app_writer;
GRANT INSERT ON TABLE public.audit_events TO migration_app_writer;
GRANT SELECT ON TABLE public.v_customer_account_summary TO migration_app_writer;
GRANT SELECT ON TABLE public.v_order_fulfillment_dashboard TO migration_app_writer;
GRANT SELECT ON TABLE public.v_monthly_revenue_summary TO migration_app_writer;

GRANT USAGE ON SCHEMA public TO migration_app_owner;
GRANT USAGE ON SCHEMA public TO migration_app_reader;
GRANT USAGE ON SCHEMA public TO migration_app_writer;

GRANT migration_app_reader TO migration_app_writer;
GRANT migration_app_writer TO migration_app_owner;