DROP INDEX IF EXISTS public.idx_audit_events_entity;
DROP INDEX IF EXISTS public.idx_shipment_items_shipment;
DROP INDEX IF EXISTS public.idx_shipments_order;
DROP INDEX IF EXISTS public.idx_order_items_product;
DROP INDEX IF EXISTS public.idx_orders_customer;
DROP INDEX IF EXISTS public.idx_products_sku;
DROP INDEX IF EXISTS public.idx_customers_email;
DROP INDEX IF EXISTS public.idx_warehouses_code;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.shipment_items;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.warehouses;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(30) NOT NULL UNIQUE,
    warehouse_name VARCHAR(160) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(100) NOT NULL,
    region VARCHAR(100) NOT NULL,
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    capacity_units INTEGER NOT NULL DEFAULT 0,
    available_units INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    opened_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_available_nonnegative
        CHECK (available_units >= 0),
    CONSTRAINT warehouses_available_within_capacity
        CHECK (available_units <= capacity_units),
    CONSTRAINT warehouses_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    company_name VARCHAR(200),
    phone_number VARCHAR(40),
    billing_address_line_1 VARCHAR(200) NOT NULL,
    billing_address_line_2 VARCHAR(200),
    billing_city VARCHAR(100) NOT NULL,
    billing_region VARCHAR(100) NOT NULL,
    billing_postal_code VARCHAR(30) NOT NULL,
    billing_country_code CHAR(2) NOT NULL,
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_balance NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_email_format
        CHECK (email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'),
    CONSTRAINT customers_balance_nonnegative
        CHECK (account_balance >= 0),
    CONSTRAINT customers_country_code_format
        CHECK (billing_country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category_name VARCHAR(120) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(6,3) NOT NULL DEFAULT 0.000,
    weight_grams INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_positive
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_positive
        CHECK (cost_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_weight_nonnegative
        CHECK (weight_grams >= 0),
    CONSTRAINT products_reorder_level_nonnegative
        CHECK (reorder_level >= 0)
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id),
    CONSTRAINT orders_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES public.warehouses(warehouse_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN (
            'pending',
            'confirmed',
            'processing',
            'fulfilled',
            'cancelled'
        )),
    CONSTRAINT orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT orders_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT orders_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_nonnegative
        CHECK (shipping_amount >= 0),
    CONSTRAINT orders_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT orders_total_reconciliation
        CHECK (
            total_amount =
            subtotal_amount -
            discount_amount +
            tax_amount +
            shipping_amount
        )
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products(product_id),
    CONSTRAINT order_items_order_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_items_total_reconciliation
        CHECK (
            line_total =
            (quantity * unit_price) -
            discount_amount +
            tax_amount
        )
);

CREATE TABLE public.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    shipment_number VARCHAR(50) NOT NULL UNIQUE,
    order_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    carrier_name VARCHAR(120) NOT NULL,
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'ready',
    shipped_at TIMESTAMPTZ,
    estimated_delivery_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipping_cost NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    destination_country_code CHAR(2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id),
    CONSTRAINT shipments_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES public.warehouses(warehouse_id),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN (
            'ready',
            'shipped',
            'in_transit',
            'delivered',
            'returned'
        )),
    CONSTRAINT shipments_shipping_cost_nonnegative
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipments_country_code_format
        CHECK (destination_country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT shipments_delivery_sequence
        CHECK (
            delivered_at IS NULL
            OR (
                shipped_at IS NOT NULL
                AND delivered_at >= shipped_at
            )
        )
);

CREATE TABLE public.shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    order_item_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    packed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES public.shipments(shipment_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES public.order_items(order_item_id),
    CONSTRAINT shipment_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT NOT NULL,
    event_name VARCHAR(120) NOT NULL,
    actor_name VARCHAR(160) NOT NULL,
    event_source VARCHAR(80) NOT NULL DEFAULT 'application',
    previous_values JSONB,
    new_values JSONB,
    event_metadata JSONB NOT NULL DEFAULT '{}'::JSONB,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_id_positive
        CHECK (entity_id > 0),
    CONSTRAINT audit_events_entity_type_nonempty
        CHECK (length(btrim(entity_type)) > 0),
    CONSTRAINT audit_events_event_name_nonempty
        CHECK (length(btrim(event_name)) > 0)
);

CREATE INDEX idx_warehouses_code
    ON public.warehouses (warehouse_code);

CREATE INDEX idx_customers_email
    ON public.customers (lower(email));

CREATE INDEX idx_products_sku
    ON public.products (sku);

CREATE INDEX idx_orders_customer
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX idx_order_items_product
    ON public.order_items (product_id, order_id);

CREATE INDEX idx_shipments_order
    ON public.shipments (order_id, shipment_status);

CREATE INDEX idx_shipment_items_shipment
    ON public.shipment_items (shipment_id);

CREATE INDEX idx_audit_events_entity
    ON public.audit_events (
        entity_type,
        entity_id,
        occurred_at DESC
    );

REVOKE ALL PRIVILEGES ON public.warehouses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.shipment_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON public.audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE
    public.warehouses,
    public.customers,
    public.products,
    public.orders,
    public.order_items,
    public.shipments,
    public.shipment_items,
    public.audit_events
TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customers,
    public.orders,
    public.order_items,
    public.shipments,
    public.shipment_items
TO app_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.warehouses,
    public.products
TO app_writer;

GRANT INSERT ON TABLE
    public.audit_events
TO app_writer;

GRANT SELECT ON TABLE
    public.warehouses,
    public.customers,
    public.products,
    public.orders,
    public.order_items,
    public.shipments,
    public.shipment_items,
    public.audit_events
TO app_reader;

GRANT USAGE, SELECT ON SEQUENCE
    public.warehouses_warehouse_id_seq,
    public.customers_customer_id_seq,
    public.products_product_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.shipments_shipment_id_seq,
    public.shipment_items_shipment_item_id_seq,
    public.audit_events_audit_event_id_seq
TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE
    public.customers_customer_id_seq,
    public.orders_order_id_seq,
    public.order_items_order_item_id_seq,
    public.shipments_shipment_id_seq,
    public.shipment_items_shipment_item_id_seq,
    public.audit_events_audit_event_id_seq
TO app_writer;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

GRANT CREATE ON SCHEMA public TO app_owner;