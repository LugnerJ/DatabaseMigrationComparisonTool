DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.purchase_order_items;
DROP TABLE IF EXISTS public.purchase_orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.customers;

DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    customer_status VARCHAR(20) NOT NULL DEFAULT 'active',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    preferred_language VARCHAR(10) NOT NULL DEFAULT 'en',
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_email_not_blank
        CHECK (length(trim(email)) > 3)
);

CREATE TABLE public.addresses
(
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    recipient_name VARCHAR(200) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(100) NOT NULL,
    state_region VARCHAR(100),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id),
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.products
(
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category_name VARCHAR(100) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.purchase_orders
(
    purchase_order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    customer_notes TEXT,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT purchase_orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id),
    CONSTRAINT purchase_orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.addresses (address_id),
    CONSTRAINT purchase_orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.addresses (address_id),
    CONSTRAINT purchase_orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT purchase_orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT purchase_orders_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.purchase_order_items
(
    purchase_order_item_id BIGSERIAL PRIMARY KEY,
    purchase_order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    item_description VARCHAR(300) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT purchase_order_items_order_fk
        FOREIGN KEY (purchase_order_id)
        REFERENCES public.purchase_orders (purchase_order_id),
    CONSTRAINT purchase_order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id),
    CONSTRAINT purchase_order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT purchase_order_items_prices_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT purchase_order_items_order_product_unique
        UNIQUE (purchase_order_id, product_id)
);

CREATE TABLE public.payments
(
    payment_id BIGSERIAL PRIMARY KEY,
    purchase_order_id BIGINT NOT NULL,
    payment_reference VARCHAR(100) NOT NULL UNIQUE,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'authorized',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_name VARCHAR(80),
    provider_transaction_id VARCHAR(150),
    failure_reason TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_order_fk
        FOREIGN KEY (purchase_order_id)
        REFERENCES public.purchase_orders (purchase_order_id),
    CONSTRAINT payments_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payments_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payments_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.shipments
(
    shipment_id BIGSERIAL PRIMARY KEY,
    purchase_order_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(80),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'label_created',
    shipped_at TIMESTAMPTZ,
    estimated_delivery_date DATE,
    delivered_at TIMESTAMPTZ,
    package_weight_grams INTEGER,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (purchase_order_id)
        REFERENCES public.purchase_orders (purchase_order_id),
    CONSTRAINT shipments_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.addresses (address_id),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('label_created', 'in_transit', 'delivered', 'returned', 'lost')),
    CONSTRAINT shipments_weight_valid
        CHECK (package_weight_grams IS NULL OR package_weight_grams > 0)
);

CREATE TABLE public.audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_identifier UUID NOT NULL UNIQUE,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    event_action VARCHAR(80) NOT NULL,
    actor_role VARCHAR(120),
    request_identifier VARCHAR(120),
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_type_not_blank
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT audit_events_action_not_blank
        CHECK (length(trim(event_action)) > 0)
);

CREATE INDEX customers_status_idx
    ON public.customers (customer_status);

CREATE INDEX customers_created_at_idx
    ON public.customers (created_at DESC);

CREATE INDEX addresses_customer_type_idx
    ON public.addresses (customer_id, address_type);

CREATE INDEX products_category_active_idx
    ON public.products (category_name, is_active);

CREATE INDEX products_inventory_idx
    ON public.products (inventory_quantity, reorder_threshold);

CREATE INDEX purchase_orders_customer_status_idx
    ON public.purchase_orders (customer_id, order_status);

CREATE INDEX purchase_orders_created_at_idx
    ON public.purchase_orders (created_at DESC);

CREATE INDEX purchase_order_items_product_idx
    ON public.purchase_order_items (product_id);

CREATE INDEX payments_order_status_idx
    ON public.payments (purchase_order_id, payment_status);

CREATE INDEX shipments_order_status_idx
    ON public.shipments (purchase_order_id, shipment_status);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_type, entity_id);

CREATE INDEX audit_events_occurred_at_idx
    ON public.audit_events (occurred_at DESC);

REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.addresses FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.purchase_orders FROM PUBLIC;
REVOKE ALL ON TABLE public.purchase_order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.payments FROM PUBLIC;
REVOKE ALL ON TABLE public.shipments FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_service;

GRANT SELECT ON TABLE public.customers TO app_reader;
GRANT SELECT ON TABLE public.addresses TO app_reader;
GRANT SELECT ON TABLE public.products TO app_reader;
GRANT SELECT ON TABLE public.purchase_orders TO app_reader;
GRANT SELECT ON TABLE public.purchase_order_items TO app_reader;
GRANT SELECT ON TABLE public.payments TO app_reader;
GRANT SELECT ON TABLE public.shipments TO app_reader;
GRANT SELECT ON TABLE public.audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.purchase_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.purchase_order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.payments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE public.customers TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.addresses TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.products TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.purchase_orders TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.purchase_order_items TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.payments TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE public.shipments TO app_service;
GRANT SELECT, INSERT ON TABLE public.audit_events TO app_service;

GRANT ALL PRIVILEGES ON TABLE public.customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.purchase_orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.purchase_order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.payments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.shipments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.audit_events TO app_owner;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.addresses_address_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.products_product_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.purchase_orders_purchase_order_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.purchase_order_items_purchase_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.payments_payment_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.audit_events_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.customers_customer_id_seq TO app_service;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.addresses_address_id_seq TO app_service;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.products_product_id_seq TO app_service;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.purchase_orders_purchase_order_id_seq TO app_service;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.purchase_order_items_purchase_order_item_id_seq TO app_service;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.payments_payment_id_seq TO app_service;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.shipments_shipment_id_seq TO app_service;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE public.audit_events_audit_event_id_seq TO app_service;

GRANT app_reader TO app_service;
GRANT app_reader TO app_writer;
GRANT app_writer TO app_service;