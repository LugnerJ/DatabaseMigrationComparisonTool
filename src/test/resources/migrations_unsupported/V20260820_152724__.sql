DROP VIEW IF EXISTS public.v_customer_revenue;
DROP VIEW IF EXISTS public.v_order_summary;
DROP VIEW IF EXISTS public.v_product_inventory;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.warehouses;
DROP TABLE IF EXISTS public.suppliers;
DROP TABLE IF EXISTS public.accounts;

COMMIT;

DROP ROLE IF EXISTS migration_reporting;
DROP ROLE IF EXISTS migration_operator;
DROP ROLE IF EXISTS migration_application;

COMMIT;

CREATE ROLE migration_application NOLOGIN;
CREATE ROLE migration_operator NOLOGIN;
CREATE ROLE migration_reporting NOLOGIN;

CREATE USER migration_app_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE USER migration_operator_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE USER migration_reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

GRANT migration_application TO migration_app_user;
GRANT migration_operator TO migration_operator_user;
GRANT migration_reporting TO migration_reporting_user;

COMMIT;

CREATE TABLE public.accounts
(
    account_id bigint PRIMARY KEY,
    account_code varchar(40) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_status varchar(20) NOT NULL DEFAULT 'active',
    billing_email varchar(320),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed'))
);

CREATE TABLE public.customers
(
    customer_id bigint PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES public.accounts(account_id),
    external_reference varchar(120) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(20) NOT NULL DEFAULT 'active',
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_account_reference_unique
        UNIQUE (account_id, external_reference),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'blocked'))
);

CREATE TABLE public.suppliers
(
    supplier_id bigint PRIMARY KEY,
    supplier_code varchar(40) NOT NULL UNIQUE,
    supplier_name varchar(240) NOT NULL,
    contact_email varchar(320),
    supplier_status varchar(20) NOT NULL DEFAULT 'active',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT suppliers_status_valid
        CHECK (supplier_status IN ('active', 'inactive', 'blocked'))
);

CREATE TABLE public.warehouses
(
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(200) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    warehouse_status varchar(20) NOT NULL DEFAULT 'operational',
    CONSTRAINT warehouses_capacity_valid
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_status_valid
        CHECK (warehouse_status IN ('operational', 'maintenance', 'closed'))
);

CREATE TABLE public.product_categories
(
    category_id bigint PRIMARY KEY,
    parent_category_id bigint REFERENCES public.product_categories(category_id),
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(180) NOT NULL,
    category_description text,
    category_status varchar(20) NOT NULL DEFAULT 'active',
    CONSTRAINT product_categories_status_valid
        CHECK (category_status IN ('active', 'inactive'))
);

CREATE TABLE public.products
(
    product_id bigint PRIMARY KEY,
    supplier_id bigint NOT NULL REFERENCES public.suppliers(supplier_id),
    category_id bigint NOT NULL REFERENCES public.product_categories(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    product_status varchar(20) NOT NULL DEFAULT 'active',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_reorder_valid
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_status_valid
        CHECK (product_status IN ('active', 'inactive', 'retired'))
);

CREATE TABLE public.orders
(
    order_id bigint PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES public.accounts(account_id),
    customer_id bigint NOT NULL REFERENCES public.customers(customer_id),
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(16,2) NOT NULL DEFAULT 0,
    total_amount numeric(16,2) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamp with time zone,
    CONSTRAINT orders_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
            AND total_amount = subtotal_amount + tax_amount + shipping_amount
        ),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled'))
);

CREATE TABLE public.order_items
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.orders(order_id),
    product_id bigint NOT NULL REFERENCES public.products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(16,2) NOT NULL,
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_valid
        CHECK (unit_price >= 0 AND discount_amount >= 0),
    CONSTRAINT order_items_total_valid
        CHECK (line_total = (quantity * unit_price) - discount_amount),
    CONSTRAINT order_items_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.shipments
(
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.orders(order_id),
    warehouse_id bigint NOT NULL REFERENCES public.warehouses(warehouse_id),
    tracking_number varchar(140) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'queued',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('queued', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_sequence_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE public.payment_transactions
(
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.orders(order_id),
    transaction_reference varchar(140) NOT NULL UNIQUE,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    amount numeric(16,2) NOT NULL,
    processed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payments_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payments_status_valid
        CHECK (payment_status IN ('authorized', 'captured', 'failed', 'refunded'))
);

CREATE TABLE public.audit_events
(
    audit_event_id bigint PRIMARY KEY,
    account_id bigint REFERENCES public.accounts(account_id),
    actor_name varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    event_payload text,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_valid
        CHECK (length(trim(event_type)) > 0)
);

COMMIT;

CREATE INDEX customers_email_address_idx
    ON public.customers (lower(email_address));

CREATE INDEX products_category_status_idx
    ON public.products (category_id, product_status);

CREATE INDEX products_supplier_idx
    ON public.products (supplier_id);

CREATE INDEX orders_account_placed_idx
    ON public.orders (account_id, placed_at DESC);

CREATE INDEX orders_customer_status_idx
    ON public.orders (customer_id, order_status);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON public.shipments (order_id, shipment_status);

CREATE INDEX payments_order_status_idx
    ON public.payment_transactions (order_id, payment_status);

CREATE INDEX audit_events_account_time_idx
    ON public.audit_events (account_id, occurred_at DESC);

CREATE VIEW public.v_product_inventory AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    pc.category_name,
    s.supplier_name,
    p.unit_price,
    p.product_status,
    p.reorder_threshold,
    COALESCE(
        (
            SELECT SUM(oi.quantity)
            FROM public.order_items oi
            INNER JOIN public.orders o
                ON o.order_id = oi.order_id
            WHERE oi.product_id = p.product_id
              AND o.order_status IN ('confirmed', 'processing', 'shipped')
        ),
        0
    ) AS committed_units
FROM public.products p
INNER JOIN public.product_categories pc
    ON pc.category_id = p.category_id
INNER JOIN public.suppliers s
    ON s.supplier_id = p.supplier_id;

CREATE VIEW public.v_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    a.account_code,
    a.account_name,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_status,
    o.currency_code,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    MAX(pt.processed_at) AS last_payment_at,
    MAX(sh.shipped_at) AS shipped_at
FROM public.orders o
INNER JOIN public.accounts a
    ON a.account_id = o.account_id
INNER JOIN public.customers c
    ON c.customer_id = o.customer_id
LEFT JOIN public.order_items oi
    ON oi.order_id = o.order_id
LEFT JOIN public.payment_transactions pt
    ON pt.order_id = o.order_id
LEFT JOIN public.shipments sh
    ON sh.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    a.account_code,
    a.account_name,
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_status,
    o.currency_code,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount;

CREATE VIEW public.v_customer_revenue AS
SELECT
    c.customer_id,
    c.account_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email_address,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT CASE WHEN o.order_status = 'completed' THEN o.order_id END) AS completed_order_count,
    COALESCE(SUM(CASE WHEN o.order_status <> 'cancelled' THEN o.total_amount ELSE 0 END), 0) AS gross_revenue,
    COALESCE(SUM(CASE WHEN o.order_status = 'completed' THEN o.total_amount ELSE 0 END), 0) AS completed_revenue,
    MAX(o.placed_at) AS latest_order_at
FROM public.customers c
LEFT JOIN public.orders o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.first_name,
    c.last_name,
    c.email_address;

COMMIT;

REVOKE ALL ON TABLE
    public.accounts,
    public.customers,
    public.suppliers,
    public.warehouses,
    public.product_categories,
    public.products,
    public.orders,
    public.order_items,
    public.shipments,
    public.payment_transactions,
    public.audit_events
FROM PUBLIC;

REVOKE ALL ON TABLE
    public.v_product_inventory,
    public.v_order_summary,
    public.v_customer_revenue
FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.accounts,
    public.customers,
    public.orders,
    public.order_items,
    public.payment_transactions
TO migration_application;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    public.accounts,
    public.customers,
    public.suppliers,
    public.warehouses,
    public.product_categories,
    public.products,
    public.orders,
    public.order_items,
    public.shipments,
    public.payment_transactions,
    public.audit_events
TO migration_operator;

GRANT SELECT ON TABLE
    public.v_product_inventory,
    public.v_order_summary,
    public.v_customer_revenue
TO migration_reporting;

GRANT SELECT ON TABLE
    public.accounts,
    public.customers,
    public.products,
    public.orders,
    public.order_items,
    public.shipments,
    public.payment_transactions
TO migration_reporting;

GRANT USAGE ON SCHEMA public
TO migration_application,
   migration_operator,
   migration_reporting;

COMMIT;