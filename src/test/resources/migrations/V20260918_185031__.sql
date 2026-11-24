DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.account_activity_summary;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.accounts;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS support_user;
DROP ROLE IF EXISTS application_readonly;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_admin;

CREATE ROLE application_admin
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_readonly
    NOLOGIN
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

CREATE ROLE support_user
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

CREATE TABLE public.accounts
(
    account_id bigint PRIMARY KEY,
    account_code varchar(40) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    billing_email varchar(320),
    account_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_status_allowed
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT accounts_credit_limit_nonnegative
        CHECK (credit_limit >= 0)
);

CREATE TABLE public.customers
(
    customer_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    external_reference varchar(100),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customers_account_fk
        FOREIGN KEY (account_id)
        REFERENCES public.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customers_status_allowed
        CHECK (customer_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customers_email_unique
        UNIQUE (account_id, email)
);

CREATE TABLE public.product_categories
(
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    category_path text NOT NULL,
    display_order integer NOT NULL DEFAULT 0,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE public.products
(
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    product_attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    available_from timestamptz,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid
        CHECK (cost_price >= 0),
    CONSTRAINT products_inventory_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_valid
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.orders
(
    order_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    shipping_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_account_fk
        FOREIGN KEY (account_id)
        REFERENCES public.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_currency_valid
        CHECK (order_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE public.order_items
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_position integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_position_valid
        CHECK (item_position > 0),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT order_items_order_position_unique
        UNIQUE (order_id, item_position)
);

CREATE TABLE public.audit_events
(
    audit_event_id bigint PRIMARY KEY,
    account_id bigint,
    customer_id bigint,
    order_id bigint,
    event_type varchar(80) NOT NULL,
    event_source varchar(120) NOT NULL,
    event_message text NOT NULL,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_account_fk
        FOREIGN KEY (account_id)
        REFERENCES public.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX accounts_status_created_idx
    ON public.accounts (account_status, created_at DESC);

CREATE INDEX customers_account_status_idx
    ON public.customers (account_id, customer_status);

CREATE INDEX products_category_active_idx
    ON public.products (category_id, is_active, product_name);

CREATE INDEX orders_account_created_idx
    ON public.orders (account_id, created_at DESC);

CREATE INDEX orders_customer_status_idx
    ON public.orders (customer_id, order_status);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX audit_events_account_occurred_idx
    ON public.audit_events (account_id, occurred_at DESC);

CREATE INDEX audit_events_event_type_occurred_idx
    ON public.audit_events (event_type, occurred_at DESC);

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id)::bigint AS order_count,
    COUNT(o.order_id) FILTER (WHERE o.order_status = 'fulfilled')::bigint AS fulfilled_order_count,
    COALESCE(SUM(o.total_amount), 0.00)::numeric(18,2) AS lifetime_order_value,
    MAX(o.placed_at) AS most_recent_order_at,
    CASE
        WHEN COUNT(o.order_id) = 0 THEN 'new'
        WHEN COUNT(o.order_id) FILTER (WHERE o.order_status = 'fulfilled') >= 10 THEN 'loyal'
        WHEN MAX(o.placed_at) >= CURRENT_TIMESTAMP - INTERVAL '180 days' THEN 'active'
        ELSE 'dormant'
    END AS engagement_segment
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email;

CREATE VIEW public.account_activity_summary AS
SELECT
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status,
    COUNT(DISTINCT c.customer_id)::bigint AS customer_count,
    COUNT(DISTINCT o.order_id)::bigint AS order_count,
    COALESCE(SUM(o.total_amount), 0.00)::numeric(18,2) AS gross_order_value,
    COALESCE(AVG(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0.00)::numeric(18,2) AS average_non_cancelled_order,
    MAX(o.created_at) AS latest_order_created_at,
    CASE
        WHEN a.account_status <> 'active' THEN 'not_operational'
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'no_orders'
        WHEN MAX(o.created_at) >= CURRENT_TIMESTAMP - INTERVAL '30 days' THEN 'high_activity'
        WHEN MAX(o.created_at) >= CURRENT_TIMESTAMP - INTERVAL '180 days' THEN 'moderate_activity'
        ELSE 'low_activity'
    END AS activity_classification
FROM public.accounts AS a
LEFT JOIN public.customers AS c
    ON c.account_id = a.account_id
LEFT JOIN public.orders AS o
    ON o.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status;

GRANT USAGE ON SCHEMA public
    TO application_admin,
       application_writer,
       application_readonly,
       application_user,
       support_user,
       reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.accounts,
       public.customers,
       public.product_categories,
       public.products,
       public.orders,
       public.order_items,
       public.audit_events
    TO application_writer;

GRANT SELECT
    ON public.accounts,
       public.customers,
       public.product_categories,
       public.products,
       public.orders,
       public.order_items,
       public.audit_events,
       public.customer_order_summary,
       public.account_activity_summary
    TO application_readonly;

GRANT SELECT
    ON public.accounts,
       public.customers,
       public.orders,
       public.order_items,
       public.customer_order_summary,
       public.account_activity_summary
    TO support_user;

GRANT SELECT
    ON public.accounts,
       public.orders,
       public.order_items,
       public.customer_order_summary,
       public.account_activity_summary
    TO reporting_user;

GRANT application_admin
    TO application_user;

GRANT application_writer
    TO application_user;

GRANT application_readonly
    TO support_user;

GRANT application_readonly
    TO reporting_user;

REVOKE ALL
    ON public.audit_events
    FROM application_readonly,
         reporting_user;

REVOKE ALL
    ON public.audit_events
    FROM support_user;

GRANT SELECT, INSERT
    ON public.audit_events
    TO application_writer;

GRANT SELECT
    ON public.audit_events
    TO application_admin;