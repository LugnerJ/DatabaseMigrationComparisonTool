DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.invoice_lines;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipment_items;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.product_reviews;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    credit_limit NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    account_balance NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_check
        CHECK (customer_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_credit_limit_check
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_account_balance_check
        CHECK (account_balance >= 0)
);

CREATE TABLE public.customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT customer_addresses_type_check
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_check
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.categories (category_id)
        ON DELETE SET NULL,
    CONSTRAINT categories_display_order_check
        CHECK (display_order >= 0)
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    tax_rate NUMERIC(6, 3) NOT NULL DEFAULT 0.000,
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    weight_grams NUMERIC(12, 3),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.categories (category_id),
    CONSTRAINT products_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_check
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_check
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_check
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_weight_check
        CHECK (weight_grams IS NULL OR weight_grams > 0)
);

CREATE TABLE public.product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    rating SMALLINT NOT NULL,
    review_title VARCHAR(180),
    review_body TEXT,
    is_verified_purchase BOOLEAN NOT NULL DEFAULT FALSE,
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON DELETE CASCADE,
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT product_reviews_rating_check
        CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_unique_customer_product
        UNIQUE (product_id, customer_id)
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT,
    shipping_address_id BIGINT,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.customer_addresses (address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.customer_addresses (address_id),
    CONSTRAINT orders_status_check
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id),
    CONSTRAINT order_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_check
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_check
        CHECK (line_total >= 0)
);

CREATE TABLE public.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(100),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT shipments_status_check
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned'))
);

CREATE TABLE public.shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    order_item_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES public.shipments (shipment_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES public.order_items (order_item_id),
    CONSTRAINT shipment_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(150) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT payment_transactions_status_check
        CHECK (transaction_status IN ('authorized', 'captured', 'declined', 'refunded', 'voided')),
    CONSTRAINT payment_transactions_amount_check
        CHECK (amount > 0)
);

CREATE TABLE public.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL UNIQUE,
    invoice_number VARCHAR(70) NOT NULL UNIQUE,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'issued',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    net_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL,
    gross_amount NUMERIC(14, 2) NOT NULL,
    CONSTRAINT invoices_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id),
    CONSTRAINT invoices_status_check
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'voided')),
    CONSTRAINT invoices_amounts_check
        CHECK (net_amount >= 0 AND tax_amount >= 0 AND gross_amount >= 0)
);

CREATE TABLE public.invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    product_id BIGINT,
    line_description VARCHAR(300) NOT NULL,
    quantity NUMERIC(12, 3) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_lines_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id),
    CONSTRAINT invoice_lines_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_tax_check
        CHECK (tax_amount >= 0),
    CONSTRAINT invoice_lines_total_check
        CHECK (line_total >= 0)
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_role_name VARCHAR(128),
    entity_name VARCHAR(128) NOT NULL,
    entity_identifier VARCHAR(200),
    event_action VARCHAR(80) NOT NULL,
    event_description TEXT,
    event_payload TEXT,
    source_ip_address INET,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_action_check
        CHECK (event_action IN ('create', 'read', 'update', 'delete', 'login', 'logout', 'export'))
);

CREATE INDEX customers_last_name_idx
    ON public.customers (last_name, first_name);

CREATE INDEX customer_addresses_customer_idx
    ON public.customer_addresses (customer_id, address_type);

CREATE INDEX categories_parent_idx
    ON public.categories (parent_category_id);

CREATE INDEX products_category_active_idx
    ON public.products (category_id, is_active);

CREATE INDEX products_name_search_idx
    ON public.products (product_name);

CREATE INDEX product_reviews_product_published_idx
    ON public.product_reviews (product_id, is_published);

CREATE INDEX orders_customer_status_idx
    ON public.orders (customer_id, order_status, created_at);

CREATE INDEX orders_created_at_idx
    ON public.orders (created_at);

CREATE INDEX order_items_order_idx
    ON public.order_items (order_id);

CREATE INDEX shipments_order_status_idx
    ON public.shipments (order_id, shipment_status);

CREATE INDEX payment_transactions_order_status_idx
    ON public.payment_transactions (order_id, transaction_status);

CREATE INDEX invoices_status_due_idx
    ON public.invoices (invoice_status, due_at);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_name, entity_identifier, occurred_at);

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT app_owner TO app_writer;
GRANT app_readonly TO app_writer;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;