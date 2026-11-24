DROP FUNCTION IF EXISTS public.calculate_order_total(integer);
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customers;
DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader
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

CREATE ROLE app_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    registration_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    account_credit NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT customers_email_format
        CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_credit_nonnegative
        CHECK (account_credit >= 0.00)
);

CREATE TABLE public.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_name VARCHAR(160) NOT NULL UNIQUE,
    category_slug VARCHAR(180) NOT NULL UNIQUE,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_display_order_nonnegative
        CHECK (display_order >= 0),
    CONSTRAINT categories_parent_not_self
        CHECK (parent_category_id IS NULL OR parent_category_id <> category_id),
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.categories(category_id)
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    cost_price NUMERIC(14, 2) NOT NULL,
    tax_rate NUMERIC(6, 3) NOT NULL DEFAULT 0.000,
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    weight_grams NUMERIC(12, 3),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.categories(category_id),
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0.00),
    CONSTRAINT products_cost_price_nonnegative
        CHECK (cost_price >= 0.00),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0.000 AND tax_rate <= 100.000),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_weight_positive
        CHECK (weight_grams IS NULL OR weight_grams > 0)
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_name VARCHAR(240) NOT NULL,
    shipping_address_line1 VARCHAR(240) NOT NULL,
    shipping_address_line2 VARCHAR(240),
    shipping_city VARCHAR(120) NOT NULL,
    shipping_region VARCHAR(120),
    shipping_postal_code VARCHAR(30) NOT NULL,
    shipping_country_code CHAR(2) NOT NULL,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled', 'refunded')),
    CONSTRAINT orders_subtotal_nonnegative
        CHECK (subtotal_amount >= 0.00),
    CONSTRAINT orders_discount_nonnegative
        CHECK (discount_amount >= 0.00),
    CONSTRAINT orders_tax_nonnegative
        CHECK (tax_amount >= 0.00),
    CONSTRAINT orders_shipping_nonnegative
        CHECK (shipping_amount >= 0.00),
    CONSTRAINT orders_total_nonnegative
        CHECK (total_amount >= 0.00)
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products(product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0.00),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0.00),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0.00),
    CONSTRAINT order_items_line_total_nonnegative
        CHECK (line_total >= 0.00),
    CONSTRAINT order_items_unique_product_per_order
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    tracking_number VARCHAR(160) UNIQUE,
    carrier_name VARCHAR(120),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'ready',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    estimated_delivery_date DATE,
    shipping_cost NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    destination_country_code CHAR(2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('ready', 'label_created', 'in_transit', 'delivered', 'returned', 'lost')),
    CONSTRAINT shipments_cost_nonnegative
        CHECK (shipping_cost >= 0.00),
    CONSTRAINT shipments_delivery_order
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(180) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    transaction_type VARCHAR(30) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    provider_response TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'sale', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('pending', 'approved', 'declined', 'failed', 'completed', 'reversed')),
    CONSTRAINT payment_transactions_amount_positive
        CHECK (amount > 0.00)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(180) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    event_description TEXT NOT NULL,
    actor_name VARCHAR(160) NOT NULL DEFAULT CURRENT_USER,
    event_payload JSONB,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_name_nonempty
        CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_events_event_type_nonempty
        CHECK (length(trim(event_type)) > 0)
);

CREATE INDEX customers_active_registration_idx
    ON public.customers (registration_date DESC)
    WHERE is_active = TRUE;

CREATE INDEX categories_parent_visibility_idx
    ON public.categories (parent_category_id, is_visible, display_order);

CREATE INDEX products_category_active_price_idx
    ON public.products (category_id, is_active, unit_price);

CREATE INDEX products_inventory_reorder_idx
    ON public.products (inventory_quantity, reorder_threshold)
    WHERE is_active = TRUE;

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON public.orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id, created_at DESC);

CREATE INDEX shipments_order_status_idx
    ON public.shipments (order_id, shipment_status);

CREATE INDEX payment_transactions_order_processed_idx
    ON public.payment_transactions (order_id, processed_at DESC);

CREATE INDEX audit_events_entity_occurred_idx
    ON public.audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE OR REPLACE FUNCTION public.calculate_order_total(p_order_id INTEGER)
RETURNS NUMERIC(14, 2)
LANGUAGE plpgsql
STABLE
AS $function$
DECLARE
    v_subtotal NUMERIC(14, 2);
    v_discount NUMERIC(14, 2);
    v_tax NUMERIC(14, 2);
    v_shipping NUMERIC(14, 2);
BEGIN
    SELECT
        COALESCE(SUM(oi.line_total), 0.00),
        COALESCE(MAX(o.discount_amount), 0.00),
        COALESCE(MAX(o.tax_amount), 0.00),
        COALESCE(MAX(o.shipping_amount), 0.00)
    INTO
        v_subtotal,
        v_discount,
        v_tax,
        v_shipping
    FROM public.orders AS o
    LEFT JOIN public.order_items AS oi
        ON oi.order_id = o.order_id
    WHERE o.order_id = p_order_id;

    RETURN GREATEST(
        0.00,
        ROUND(
            v_subtotal
            - v_discount
            + v_tax
            + v_shipping,
            2
        )
    );
END;
$function$;

REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.categories FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.shipments FROM PUBLIC;
REVOKE ALL ON TABLE public.payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.customers_customer_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.categories_category_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.products_product_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.orders_order_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.order_items_order_item_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.shipments_shipment_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.payment_transactions_payment_transaction_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE public.audit_events_audit_event_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT ON public.customers TO app_reader;
GRANT SELECT ON public.categories TO app_reader;
GRANT SELECT ON public.products TO app_reader;
GRANT SELECT ON public.orders TO app_reader;
GRANT SELECT ON public.order_items TO app_reader;
GRANT SELECT ON public.shipments TO app_reader;
GRANT SELECT ON public.payment_transactions TO app_reader;
GRANT SELECT ON public.audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON public.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.payment_transactions TO app_writer;
GRANT SELECT, INSERT ON public.audit_events TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE public.customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.categories_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.payment_transactions_payment_transaction_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE public.audit_events_audit_event_id_seq TO app_writer;

GRANT SELECT ON public.customers TO app_reporting;
GRANT SELECT ON public.categories TO app_reporting;
GRANT SELECT ON public.products TO app_reporting;
GRANT SELECT ON public.orders TO app_reporting;
GRANT SELECT ON public.order_items TO app_reporting;
GRANT SELECT ON public.shipments TO app_reporting;
GRANT SELECT ON public.payment_transactions TO app_reporting;
GRANT SELECT ON public.audit_events TO app_reporting;

GRANT EXECUTE ON FUNCTION public.calculate_order_total(integer) TO app_reader;
GRANT EXECUTE ON FUNCTION public.calculate_order_total(integer) TO app_writer;
GRANT EXECUTE ON FUNCTION public.calculate_order_total(integer) TO app_reporting;

GRANT app_reader TO app_reporting;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;