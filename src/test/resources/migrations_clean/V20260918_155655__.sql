DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.active_product_catalog;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.inventory_movements;
DROP TABLE IF EXISTS public.warehouses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.organizations;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(160) NOT NULL,
    tax_identifier VARCHAR(80),
    primary_email VARCHAR(320),
    primary_phone VARCHAR(40),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_format
        CHECK (organization_code = lower(organization_code)),
    CONSTRAINT organizations_name_length
        CHECK (char_length(trim(legal_name)) >= 2)
);

CREATE TABLE public.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    address_label VARCHAR(80) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default_billing BOOLEAN NOT NULL DEFAULT FALSE,
    is_default_shipping BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT addresses_country_format
        CHECK (country_code = upper(country_code)),
    CONSTRAINT addresses_postal_code_nonempty
        CHECK (char_length(trim(postal_code)) > 0)
);

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_number VARCHAR(50) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL,
    phone VARCHAR(40),
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at TIMESTAMPTZ,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT customers_number_unique
        UNIQUE (organization_id, customer_number),
    CONSTRAINT customers_email_unique
        UNIQUE (organization_id, email),
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency = upper(preferred_currency))
);

CREATE TABLE public.categories (
    category_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    parent_category_id BIGINT,
    category_code VARCHAR(50) NOT NULL,
    category_name VARCHAR(160) NOT NULL,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.categories (category_id),
    CONSTRAINT categories_code_unique
        UNIQUE (organization_id, category_code),
    CONSTRAINT categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    category_id BIGINT,
    product_sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(6,3) NOT NULL DEFAULT 0,
    weight_grams NUMERIC(12,3),
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    launched_at DATE,
    discontinued_at DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.categories (category_id),
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, product_sku),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_weight_valid
        CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT products_dates_valid
        CHECK (discontinued_at IS NULL OR launched_at IS NULL OR discontinued_at >= launched_at),
    CONSTRAINT products_status_allowed
        CHECK (status IN ('draft', 'active', 'discontinued', 'archived'))
);

CREATE TABLE public.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    warehouse_code VARCHAR(40) NOT NULL,
    warehouse_name VARCHAR(160) NOT NULL,
    address_id BIGINT,
    manager_name VARCHAR(160),
    capacity_units INTEGER NOT NULL DEFAULT 0,
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    opened_at DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT warehouses_address_fk
        FOREIGN KEY (address_id)
        REFERENCES public.addresses (address_id),
    CONSTRAINT warehouses_code_unique
        UNIQUE (organization_id, warehouse_code),
    CONSTRAINT warehouses_capacity_valid
        CHECK (capacity_units >= 0)
);

CREATE TABLE public.inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    movement_type VARCHAR(20) NOT NULL,
    quantity INTEGER NOT NULL,
    reference_code VARCHAR(100),
    movement_reason VARCHAR(240),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by VARCHAR(160) NOT NULL,
    CONSTRAINT movements_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT movements_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id),
    CONSTRAINT movements_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES public.warehouses (warehouse_id),
    CONSTRAINT movements_type_allowed
        CHECK (movement_type IN ('receipt', 'shipment', 'adjustment', 'transfer_in', 'transfer_out')),
    CONSTRAINT movements_quantity_valid
        CHECK (quantity <> 0),
    CONSTRAINT movements_recorded_by_nonempty
        CHECK (char_length(trim(recorded_by)) > 0)
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT,
    shipping_address_id BIGINT,
    order_number VARCHAR(60) NOT NULL,
    order_status VARCHAR(20) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(20) NOT NULL DEFAULT 'unpaid',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.addresses (address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.addresses (address_id),
    CONSTRAINT orders_number_unique
        UNIQUE (organization_id, order_number),
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_payment_status_allowed
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_currency_format
        CHECK (currency_code = upper(currency_code)),
    CONSTRAINT orders_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount)
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_sku_snapshot VARCHAR(80) NOT NULL,
    product_name_snapshot VARCHAR(200) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_consistent
        CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_name VARCHAR(160) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160),
    event_message TEXT NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip INET,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id),
    CONSTRAINT audit_events_actor_nonempty
        CHECK (char_length(trim(actor_name)) > 0),
    CONSTRAINT audit_events_type_nonempty
        CHECK (char_length(trim(event_type)) > 0)
);

CREATE INDEX organizations_active_idx
    ON public.organizations (is_active, organization_id);

CREATE INDEX addresses_organization_idx
    ON public.addresses (organization_id, city, country_code);

CREATE INDEX customers_organization_status_idx
    ON public.customers (organization_id, status, last_name, first_name);

CREATE INDEX categories_parent_idx
    ON public.categories (parent_category_id, display_order);

CREATE INDEX products_category_status_idx
    ON public.products (category_id, status, product_name);

CREATE INDEX products_organization_price_idx
    ON public.products (organization_id, unit_price);

CREATE INDEX warehouses_organization_operational_idx
    ON public.warehouses (organization_id, is_operational);

CREATE INDEX inventory_product_warehouse_time_idx
    ON public.inventory_movements (product_id, warehouse_id, occurred_at DESC);

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_organization_status_idx
    ON public.orders (organization_id, order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id, order_id);

CREATE INDEX audit_events_entity_time_idx
    ON public.audit_events (entity_name, entity_identifier, event_timestamp DESC);

CREATE VIEW public.active_product_catalog AS
SELECT
    p.product_id,
    p.organization_id,
    o.organization_code,
    c.category_name,
    p.product_sku,
    p.product_name,
    p.product_description,
    p.unit_price,
    p.tax_rate,
    p.weight_grams,
    p.launched_at
FROM public.products AS p
JOIN public.organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN public.categories AS c
    ON c.category_id = p.category_id
WHERE p.status = 'active'
  AND o.is_active = TRUE;

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.organization_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0)::NUMERIC(14,2) AS lifetime_order_value,
    MAX(o.created_at) AS latest_order_at
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
   AND o.order_status <> 'cancelled'
GROUP BY
    c.customer_id,
    c.organization_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT SELECT ON
    public.organizations,
    public.addresses,
    public.customers,
    public.categories,
    public.products,
    public.warehouses,
    public.inventory_movements,
    public.orders,
    public.order_items,
    public.audit_events,
    public.active_product_catalog,
    public.customer_order_summary
TO app_reader;

GRANT SELECT, INSERT, UPDATE ON
    public.organizations,
    public.addresses,
    public.customers,
    public.categories,
    public.products,
    public.warehouses,
    public.inventory_movements,
    public.orders,
    public.order_items,
    public.audit_events
TO app_writer;

GRANT SELECT ON
    public.active_product_catalog,
    public.customer_order_summary
TO app_writer;

GRANT USAGE, SELECT ON
    public.organizations_organization_id_seq,
    public.addresses_address_id_seq,
    public.customers_customer_id_seq,
    public.categories_category_id_seq,
    public.products_product_id_seq,
    public.warehouses_warehouse_id_seq,
    public.inventory_movements_movement_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.audit_events_audit_event_id_seq
TO app_writer;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON
    public.organizations,
    public.addresses,
    public.customers,
    public.categories,
    public.products,
    public.warehouses,
    public.inventory_movements,
    public.orders,
    public.order_items,
    public.audit_events
FROM app_reader;

REVOKE ALL PRIVILEGES ON
    public.organizations_organization_id_seq,
    public.addresses_address_id_seq,
    public.customers_customer_id_seq,
    public.categories_category_id_seq,
    public.products_product_id_seq,
    public.warehouses_warehouse_id_seq,
    public.inventory_movements_movement_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.audit_events_audit_event_id_seq
FROM app_reader;

GRANT app_reader TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
ON ALL TABLES IN SCHEMA public
TO app_owner;

GRANT USAGE, SELECT, UPDATE
ON ALL SEQUENCES IN SCHEMA public
TO app_owner;