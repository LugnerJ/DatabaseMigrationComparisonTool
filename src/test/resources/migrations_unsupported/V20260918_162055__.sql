DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.organizations;

DROP INDEX IF EXISTS public.organizations_active_name_idx;
DROP INDEX IF EXISTS public.customers_organization_status_idx;
DROP INDEX IF EXISTS public.customers_email_lower_idx;
DROP INDEX IF EXISTS public.customer_addresses_customer_type_idx;
DROP INDEX IF EXISTS public.products_organization_category_idx;
DROP INDEX IF EXISTS public.products_reorder_idx;
DROP INDEX IF EXISTS public.orders_customer_created_idx;
DROP INDEX IF EXISTS public.orders_organization_status_idx;
DROP INDEX IF EXISTS public.order_items_product_idx;
DROP INDEX IF EXISTS public.payment_transactions_order_status_idx;
DROP INDEX IF EXISTS public.audit_events_entity_idx;
DROP INDEX IF EXISTS public.audit_events_organization_time_idx;

DROP ROLE IF EXISTS platform_service;
DROP ROLE IF EXISTS platform_reader;
DROP ROLE IF EXISTS platform_writer;
DROP ROLE IF EXISTS platform_owner;

CREATE ROLE platform_owner NOLOGIN;
CREATE ROLE platform_writer NOLOGIN;
CREATE ROLE platform_reader NOLOGIN;
CREATE ROLE platform_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT platform_reader TO platform_writer;
GRANT platform_writer TO platform_service;
GRANT platform_owner TO platform_service;

CREATE TABLE public.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    industry VARCHAR(120),
    tax_identifier VARCHAR(80),
    contact_email VARCHAR(320),
    contact_phone VARCHAR(40),
    headquarters_country CHAR(2),
    headquarters_city VARCHAR(120),
    headquarters_timezone VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_format CHECK (
        organization_code = upper(organization_code)
        AND length(trim(organization_code)) >= 3
    ),
    CONSTRAINT organizations_email_format CHECK (
        contact_email IS NULL
        OR position('@' IN contact_email) > 1
    )
);

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(120) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    middle_name VARCHAR(120),
    last_name VARCHAR(120) NOT NULL,
    preferred_name VARCHAR(120),
    email VARCHAR(320) NOT NULL,
    phone VARCHAR(40),
    customer_status VARCHAR(24) NOT NULL DEFAULT 'active',
    date_of_birth DATE,
    lifetime_value NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    terms_accepted_at TIMESTAMPTZ,
    profile JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_organization_reference_unique
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customers_email_format CHECK (
        position('@' IN email) > 1
        AND position('.' IN substring(email FROM position('@' IN email) + 1)) > 1
    ),
    CONSTRAINT customers_status_allowed CHECK (
        customer_status IN ('active', 'inactive', 'suspended', 'prospect')
    ),
    CONSTRAINT customers_lifetime_value_nonnegative CHECK (
        lifetime_value >= 0
    ),
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE public.customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    locality VARCHAR(120) NOT NULL,
    administrative_area VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    delivery_instructions TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_allowed CHECK (
        address_type IN ('billing', 'shipping', 'residential', 'business')
    ),
    CONSTRAINT customer_addresses_country_format CHECK (
        country_code = upper(country_code)
        AND length(country_code) = 2
    ),
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    product_category VARCHAR(120) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    cost_price NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    available_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_unit_price_nonnegative CHECK (
        unit_price >= 0
    ),
    CONSTRAINT products_cost_price_nonnegative CHECK (
        cost_price >= 0
    ),
    CONSTRAINT products_quantity_nonnegative CHECK (
        available_quantity >= 0
        AND reorder_threshold >= 0
    ),
    CONSTRAINT products_currency_format CHECK (
        currency_code = upper(currency_code)
        AND length(currency_code) = 3
    ),
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(64) NOT NULL UNIQUE,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(24) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(24) NOT NULL DEFAULT 'unfulfilled',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_allowed CHECK (
        order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')
    ),
    CONSTRAINT orders_payment_status_allowed CHECK (
        payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')
    ),
    CONSTRAINT orders_fulfillment_status_allowed CHECK (
        fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')
    ),
    CONSTRAINT orders_currency_format CHECK (
        currency_code = upper(currency_code)
        AND length(currency_code) = 3
    ),
    CONSTRAINT orders_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT orders_total_consistency CHECK (
        total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
    ),
    CONSTRAINT orders_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    item_sequence INTEGER NOT NULL,
    product_sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,2) NOT NULL,
    item_metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_sequence_unique
        UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_quantity_positive CHECK (
        quantity > 0
    ),
    CONSTRAINT order_items_amounts_nonnegative CHECK (
        unit_price >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND line_total >= 0
    ),
    CONSTRAINT order_items_line_total_consistency CHECK (
        line_total = (quantity * unit_price) - discount_amount + tax_amount
    ),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    transaction_type VARCHAR(24) NOT NULL,
    transaction_status VARCHAR(24) NOT NULL,
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    provider_response JSON,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_type_allowed CHECK (
        transaction_type IN ('authorization', 'capture', 'refund', 'void', 'charge')
    ),
    CONSTRAINT payment_transactions_status_allowed CHECK (
        transaction_status IN ('pending', 'succeeded', 'failed', 'cancelled')
    ),
    CONSTRAINT payment_transactions_amount_positive CHECK (
        amount > 0
    ),
    CONSTRAINT payment_transactions_currency_format CHECK (
        currency_code = upper(currency_code)
        AND length(currency_code) = 3
    ),
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_identifier VARCHAR(160) NOT NULL,
    event_name VARCHAR(160) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(160),
    request_identifier VARCHAR(160),
    source_ip TEXT,
    event_payload JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX organizations_active_name_idx
    ON public.organizations (is_active, display_name);

CREATE INDEX customers_organization_status_idx
    ON public.customers (organization_id, customer_status);

CREATE INDEX customers_email_lower_idx
    ON public.customers (lower(email));

CREATE INDEX customer_addresses_customer_type_idx
    ON public.customer_addresses (customer_id, address_type);

CREATE INDEX products_organization_category_idx
    ON public.products (organization_id, product_category, is_active);

CREATE INDEX products_reorder_idx
    ON public.products (organization_id, available_quantity, reorder_threshold)
    WHERE is_active = TRUE;

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_organization_status_idx
    ON public.orders (organization_id, order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX payment_transactions_order_status_idx
    ON public.payment_transactions (order_id, transaction_status);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_type, entity_identifier, occurred_at DESC);

CREATE INDEX audit_events_organization_time_idx
    ON public.audit_events (organization_id, occurred_at DESC);

REVOKE ALL PRIVILEGES ON TABLE
    public.organizations,
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.payment_transactions,
    public.audit_events
FROM PUBLIC;

REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT SELECT ON TABLE
    public.organizations,
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.payment_transactions,
    public.audit_events
TO platform_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.payment_transactions,
    public.audit_events
TO platform_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    public.organizations,
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.payment_transactions,
    public.audit_events
TO platform_owner;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
TO platform_writer;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public
TO platform_owner;

GRANT USAGE ON SCHEMA public
TO platform_reader;

GRANT USAGE ON SCHEMA public
TO platform_writer;

GRANT USAGE, CREATE ON SCHEMA public
TO platform_owner;

REVOKE DELETE ON TABLE
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.payment_transactions,
    public.audit_events
FROM platform_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.orders,
    public.order_items,
    public.payment_transactions
TO platform_service;

GRANT SELECT ON TABLE
    public.organizations,
    public.customers,
    public.products
TO platform_service;

REVOKE DELETE ON TABLE
    public.organizations,
    public.customers,
    public.customer_addresses,
    public.products,
    public.orders,
    public.order_items,
    public.payment_transactions,
    public.audit_events
FROM platform_service;