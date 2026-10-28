DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.product_inventory_status;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.inventory_movements;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.warehouses;
DROP TABLE IF EXISTS public.audit_events;
DROP ROLE IF EXISTS commerce_admin;
DROP ROLE IF EXISTS commerce_writer;
DROP ROLE IF EXISTS commerce_reader;

CREATE ROLE commerce_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE commerce_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE commerce_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL,
    normalized_email VARCHAR(320) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(40),
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    lifetime_value NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    metadata JSON,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_email_format_rule CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_currency_format_rule CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_status_rule CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_loyalty_points_rule CHECK (loyalty_points >= 0),
    CONSTRAINT customers_lifetime_value_rule CHECK (lifetime_value >= 0)
);

CREATE TABLE public.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id) ON DELETE RESTRICT,
    address_kind VARCHAR(24) NOT NULL,
    recipient_name VARCHAR(240) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    validation_status VARCHAR(24) NOT NULL DEFAULT 'unverified',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_kind_rule CHECK (address_kind IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_rule CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT addresses_validation_rule CHECK (validation_status IN ('unverified', 'pending', 'validated', 'rejected'))
);

CREATE TABLE public.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(32) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    operational_status VARCHAR(24) NOT NULL DEFAULT 'open',
    capacity_units INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_country_rule CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT warehouses_status_rule CHECK (operational_status IN ('open', 'paused', 'closed')),
    CONSTRAINT warehouses_capacity_rule CHECK (capacity_units >= 0)
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    product_category VARCHAR(120) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    weight_grams INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    discontinued_at TIMESTAMPTZ,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_rule CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_rule CHECK (cost_price >= 0),
    CONSTRAINT products_tax_rate_rule CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_weight_rule CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT products_discontinued_rule CHECK (is_active OR discontinued_at IS NOT NULL)
);

CREATE TABLE public.inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL REFERENCES public.warehouses(warehouse_id) ON DELETE RESTRICT,
    product_id BIGINT NOT NULL REFERENCES public.products(product_id) ON DELETE RESTRICT,
    movement_type VARCHAR(24) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_cost NUMERIC(14,2),
    reference_code VARCHAR(120),
    notes TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by VARCHAR(120) NOT NULL,
    CONSTRAINT inventory_movement_type_rule CHECK (movement_type IN ('receipt', 'sale', 'return', 'adjustment', 'transfer_in', 'transfer_out')),
    CONSTRAINT inventory_quantity_rule CHECK (quantity <> 0),
    CONSTRAINT inventory_unit_cost_rule CHECK (unit_cost IS NULL OR unit_cost >= 0)
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES public.customers(customer_id) ON DELETE RESTRICT,
    billing_address_id BIGINT REFERENCES public.addresses(address_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES public.addresses(address_id) ON DELETE RESTRICT,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(24) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(24) NOT NULL DEFAULT 'unfulfilled',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    promotion_code VARCHAR(80),
    customer_note TEXT,
    internal_note TEXT,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    paid_at TIMESTAMPTZ,
    shipped_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_currency_rule CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_status_rule CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled', 'refunded')),
    CONSTRAINT orders_payment_rule CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'failed', 'refunded')),
    CONSTRAINT orders_fulfillment_rule CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT orders_amounts_rule CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
    ),
    CONSTRAINT orders_completion_rule CHECK (
        (order_status <> 'completed' OR completed_at IS NOT NULL)
        AND (order_status <> 'cancelled' OR cancelled_at IS NOT NULL)
    )
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES public.orders(order_id) ON DELETE RESTRICT,
    product_id BIGINT NOT NULL REFERENCES public.products(product_id) ON DELETE RESTRICT,
    warehouse_id BIGINT REFERENCES public.warehouses(warehouse_id) ON DELETE RESTRICT,
    sku_snapshot VARCHAR(80) NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_rule CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_rule CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_rule CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_rule CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_rule CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount),
    CONSTRAINT order_items_discount_limit_rule CHECK (discount_amount <= quantity * unit_price)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(120) NOT NULL,
    entity_id VARCHAR(120) NOT NULL,
    event_action VARCHAR(40) NOT NULL,
    actor_identifier VARCHAR(160) NOT NULL,
    request_identifier VARCHAR(160),
    before_state JSON,
    after_state JSON,
    event_message TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_action_rule CHECK (event_action IN ('insert', 'update', 'delete', 'login', 'export', 'permission_change'))
);

CREATE INDEX customers_status_seen_idx ON public.customers (account_status, last_seen_at DESC);
CREATE INDEX addresses_customer_kind_idx ON public.addresses (customer_id, address_kind, is_default);
CREATE INDEX products_category_active_idx ON public.products (product_category, is_active);
CREATE INDEX products_price_range_idx ON public.products (unit_price, cost_price);
CREATE INDEX inventory_product_warehouse_time_idx ON public.inventory_movements (product_id, warehouse_id, occurred_at DESC);
CREATE INDEX inventory_reference_code_idx ON public.inventory_movements (reference_code) WHERE reference_code IS NOT NULL;
CREATE INDEX orders_customer_created_idx ON public.orders (customer_id, created_at DESC);
CREATE INDEX orders_status_payment_idx ON public.orders (order_status, payment_status, fulfillment_status);
CREATE INDEX orders_placed_at_idx ON public.orders (placed_at DESC);
CREATE INDEX order_items_order_product_idx ON public.order_items (order_id, product_id);
CREATE INDEX audit_entity_time_idx ON public.audit_events (entity_name, entity_id, occurred_at DESC);

CREATE VIEW public.product_inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.product_category,
    p.is_active,
    COALESCE(SUM(CASE WHEN im.movement_type IN ('receipt', 'return', 'adjustment', 'transfer_in') THEN im.quantity ELSE 0 END), 0)
    - COALESCE(SUM(CASE WHEN im.movement_type IN ('sale', 'transfer_out') THEN im.quantity ELSE 0 END), 0) AS available_units,
    COUNT(DISTINCT im.warehouse_id) AS warehouse_count,
    MAX(im.occurred_at) AS last_inventory_event_at
FROM public.products AS p
LEFT JOIN public.inventory_movements AS im
    ON im.product_id = p.product_id
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    p.product_category,
    p.is_active;

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS order_count,
    COUNT(o.order_id) FILTER (WHERE o.order_status = 'completed') AS completed_order_count,
    COALESCE(SUM(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0.00) AS gross_order_value,
    COALESCE(AVG(o.total_amount) FILTER (WHERE o.order_status <> 'cancelled'), 0.00) AS average_order_value,
    MAX(o.placed_at) AS last_order_at,
    MIN(o.placed_at) AS first_order_at
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.email,
    c.first_name,
    c.last_name;

GRANT USAGE ON SCHEMA public TO commerce_admin;
GRANT USAGE ON SCHEMA public TO commerce_writer;
GRANT USAGE ON SCHEMA public TO commerce_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO commerce_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO commerce_admin;
GRANT SELECT, INSERT, UPDATE ON public.customers TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON public.addresses TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON public.warehouses TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON public.products TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON public.inventory_movements TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON public.orders TO commerce_writer;
GRANT SELECT, INSERT, UPDATE ON public.order_items TO commerce_writer;
GRANT INSERT ON public.audit_events TO commerce_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_writer;
GRANT SELECT ON public.customers TO commerce_reader;
GRANT SELECT ON public.addresses TO commerce_reader;
GRANT SELECT ON public.warehouses TO commerce_reader;
GRANT SELECT ON public.products TO commerce_reader;
GRANT SELECT ON public.inventory_movements TO commerce_reader;
GRANT SELECT ON public.orders TO commerce_reader;
GRANT SELECT ON public.order_items TO commerce_reader;
GRANT SELECT ON public.audit_events TO commerce_reader;
GRANT SELECT ON public.product_inventory_status TO commerce_reader;
GRANT SELECT ON public.customer_order_summary TO commerce_reader;

GRANT commerce_reader TO commerce_writer;
GRANT commerce_writer TO commerce_admin;

REVOKE UPDATE, DELETE ON public.audit_events FROM commerce_writer;
REVOKE INSERT, UPDATE, DELETE ON public.customers FROM commerce_reader;
REVOKE INSERT, UPDATE, DELETE ON public.addresses FROM commerce_reader;
REVOKE INSERT, UPDATE, DELETE ON public.warehouses FROM commerce_reader;
REVOKE INSERT, UPDATE, DELETE ON public.products FROM commerce_reader;
REVOKE INSERT, UPDATE, DELETE ON public.inventory_movements FROM commerce_reader;
REVOKE INSERT, UPDATE, DELETE ON public.orders FROM commerce_reader;
REVOKE INSERT, UPDATE, DELETE ON public.order_items FROM commerce_reader;
REVOKE INSERT, UPDATE, DELETE ON public.audit_events FROM commerce_reader;