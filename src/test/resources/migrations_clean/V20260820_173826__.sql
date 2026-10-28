DROP VIEW IF EXISTS public.v_customer_account_summary;
DROP VIEW IF EXISTS public.v_order_fulfillment_metrics;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipment_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_accounts;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.warehouses;
DROP TABLE IF EXISTS public.suppliers;
DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_auditor;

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

CREATE ROLE migration_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.suppliers (
    supplier_id bigint PRIMARY KEY,
    supplier_code varchar(40) NOT NULL UNIQUE,
    supplier_name varchar(200) NOT NULL,
    contact_email varchar(320),
    contact_phone varchar(40),
    country_code char(2) NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.warehouses (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30),
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0)
);

CREATE TABLE public.customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    CONSTRAINT customers_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed', 'pending'))
);

CREATE TABLE public.customer_accounts (
    account_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL UNIQUE,
    account_number varchar(50) NOT NULL UNIQUE,
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    current_balance numeric(14,2) NOT NULL DEFAULT 0,
    loyalty_points integer NOT NULL DEFAULT 0,
    risk_level varchar(16) NOT NULL DEFAULT 'standard',
    opened_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamptz,
    CONSTRAINT customer_accounts_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT customer_accounts_credit_limit_valid
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_accounts_points_valid
        CHECK (loyalty_points >= 0),
    CONSTRAINT customer_accounts_risk_valid
        CHECK (risk_level IN ('standard', 'elevated', 'restricted'))
);

CREATE TABLE public.products (
    product_id bigint PRIMARY KEY,
    supplier_id bigint NOT NULL,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    reorder_level integer NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    attributes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_supplier_fk
        FOREIGN KEY (supplier_id)
        REFERENCES public.suppliers (supplier_id)
        ON UPDATE CASCADE,
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_weight_valid
        CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT products_reorder_level_valid
        CHECK (reorder_level >= 0)
);

CREATE TABLE public.orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    payment_status varchar(24) NOT NULL DEFAULT 'unpaid',
    shipping_method varchar(60) NOT NULL,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    confirmed_at timestamptz,
    fulfilled_at timestamptz,
    notes text,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT orders_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES public.warehouses (warehouse_id)
        ON UPDATE CASCADE,
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_amounts_valid
        CHECK (
            subtotal >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE public.order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_status varchar(20) NOT NULL DEFAULT 'open',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_valid
        CHECK (unit_price >= 0 AND discount_amount >= 0 AND line_total >= 0),
    CONSTRAINT order_items_status_valid
        CHECK (item_status IN ('open', 'backordered', 'fulfilled', 'cancelled'))
);

CREATE TABLE public.shipment_events (
    shipment_event_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    event_code varchar(32) NOT NULL,
    event_description text,
    carrier_name varchar(120),
    tracking_reference varchar(120),
    event_location varchar(240),
    event_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by varchar(120) NOT NULL,
    CONSTRAINT shipment_events_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE,
    CONSTRAINT shipment_events_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES public.warehouses (warehouse_id)
        ON UPDATE CASCADE
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    transaction_reference varchar(120) NOT NULL UNIQUE,
    transaction_type varchar(24) NOT NULL,
    transaction_status varchar(24) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_name varchar(80) NOT NULL,
    provider_response text,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE,
    CONSTRAINT payment_transactions_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('pending', 'approved', 'declined', 'settled', 'reversed')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount > 0)
);

CREATE INDEX idx_products_supplier_active
    ON public.products (supplier_id, discontinued, product_name);

CREATE INDEX idx_customers_status_registration
    ON public.customers (account_status, registered_at DESC);

CREATE INDEX idx_orders_customer_date
    ON public.orders (customer_id, ordered_at DESC);

CREATE INDEX idx_orders_warehouse_status
    ON public.orders (warehouse_id, order_status, ordered_at);

CREATE INDEX idx_order_items_order_product
    ON public.order_items (order_id, product_id);

CREATE INDEX idx_shipment_events_order_time
    ON public.shipment_events (order_id, event_at DESC);

CREATE INDEX idx_payment_transactions_customer_time
    ON public.payment_transactions (customer_id, processed_at DESC);

CREATE INDEX idx_payment_transactions_order_status
    ON public.payment_transactions (order_id, transaction_status);

CREATE VIEW public.v_customer_account_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.account_status,
    COALESCE(a.account_number, 'UNASSIGNED') AS account_number,
    COALESCE(a.credit_limit, 0::numeric) AS credit_limit,
    COALESCE(a.current_balance, 0::numeric) AS current_balance,
    COALESCE(a.loyalty_points, 0) AS loyalty_points,
    COUNT(o.order_id) AS order_count,
    COALESCE(SUM(
        CASE
            WHEN o.order_status <> 'cancelled' THEN o.total_amount
            ELSE 0::numeric
        END
    ), 0::numeric) AS lifetime_order_value,
    MAX(o.ordered_at) AS most_recent_order_at
FROM public.customers AS c
LEFT JOIN public.customer_accounts AS a
    ON a.customer_id = c.customer_id
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.account_status,
    a.account_number,
    a.credit_limit,
    a.current_balance,
    a.loyalty_points;

CREATE VIEW public.v_order_fulfillment_metrics AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    o.warehouse_id,
    o.order_status,
    o.payment_status,
    o.ordered_at,
    o.confirmed_at,
    o.fulfilled_at,
    CASE
        WHEN o.confirmed_at IS NULL THEN NULL::interval
        ELSE o.confirmed_at - o.ordered_at
    END AS confirmation_duration,
    CASE
        WHEN o.fulfilled_at IS NULL OR o.confirmed_at IS NULL THEN NULL::interval
        ELSE o.fulfilled_at - o.confirmed_at
    END AS fulfillment_duration,
    COUNT(DISTINCT oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.line_total), 0::numeric) AS calculated_item_value,
    COUNT(DISTINCT se.shipment_event_id) AS shipment_event_count,
    MAX(se.event_at) AS latest_shipment_event_at
FROM public.orders AS o
LEFT JOIN public.order_items AS oi
    ON oi.order_id = o.order_id
LEFT JOIN public.shipment_events AS se
    ON se.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    o.warehouse_id,
    o.order_status,
    o.payment_status,
    o.ordered_at,
    o.confirmed_at,
    o.fulfilled_at;

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_auditor;

GRANT SELECT ON
    public.suppliers,
    public.warehouses,
    public.customers,
    public.customer_accounts,
    public.products,
    public.orders,
    public.order_items,
    public.shipment_events,
    public.payment_transactions,
    public.v_customer_account_summary,
    public.v_order_fulfillment_metrics
TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON
    public.suppliers,
    public.warehouses,
    public.customers,
    public.customer_accounts,
    public.products,
    public.orders,
    public.order_items,
    public.shipment_events,
    public.payment_transactions
TO migration_writer;

GRANT SELECT ON
    public.v_customer_account_summary,
    public.v_order_fulfillment_metrics
TO migration_writer;

GRANT SELECT ON
    public.v_customer_account_summary,
    public.v_order_fulfillment_metrics,
    public.shipment_events,
    public.payment_transactions
TO migration_auditor;