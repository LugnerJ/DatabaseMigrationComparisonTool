DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_auditor;

DROP TABLE IF EXISTS public.audit_event RESTRICT;
DROP TABLE IF EXISTS public.payment_transaction RESTRICT;
DROP TABLE IF EXISTS public.order_item RESTRICT;
DROP TABLE IF EXISTS public.sales_order RESTRICT;
DROP TABLE IF EXISTS public.product_category RESTRICT;
DROP TABLE IF EXISTS public.product RESTRICT;
DROP TABLE IF EXISTS public.customer_address RESTRICT;
DROP TABLE IF EXISTS public.customer RESTRICT;

DROP TYPE IF EXISTS public.audit_event_type RESTRICT;
DROP TYPE IF EXISTS public.payment_status RESTRICT;
DROP TYPE IF EXISTS public.order_status RESTRICT;
DROP TYPE IF EXISTS public.customer_status RESTRICT;

DROP INDEX IF EXISTS public.idx_audit_event_created_at;
DROP INDEX IF EXISTS public.idx_payment_transaction_order_id;
DROP INDEX IF EXISTS public.idx_payment_transaction_status;
DROP INDEX IF EXISTS public.idx_order_item_product_id;
DROP INDEX IF EXISTS public.idx_sales_order_customer_id;
DROP INDEX IF EXISTS public.idx_sales_order_status;
DROP INDEX IF EXISTS public.idx_product_category_id;
DROP INDEX IF EXISTS public.idx_product_sku;
DROP INDEX IF EXISTS public.idx_customer_address_customer_id;
DROP INDEX IF EXISTS public.idx_customer_email;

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

CREATE ROLE app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TYPE public.customer_status AS ENUM (
    'prospect',
    'active',
    'suspended',
    'closed'
);

CREATE TYPE public.order_status AS ENUM (
    'draft',
    'confirmed',
    'processing',
    'shipped',
    'completed',
    'cancelled'
);

CREATE TYPE public.payment_status AS ENUM (
    'pending',
    'authorized',
    'captured',
    'failed',
    'refunded'
);

CREATE TYPE public.audit_event_type AS ENUM (
    'created',
    'updated',
    'deleted',
    'status_changed',
    'login'
);

CREATE TABLE public.customer (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    status public.customer_status NOT NULL DEFAULT 'prospect',
    phone_number VARCHAR(40),
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    preferred_locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_email_nonempty
        CHECK (length(btrim(email)) > 3),
    CONSTRAINT customer_display_name_nonempty
        CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE public.customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_label VARCHAR(80) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT customer_address_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.product_category (
    category_id BIGSERIAL PRIMARY KEY,
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL UNIQUE,
    description TEXT,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_code_nonempty
        CHECK (length(btrim(category_code)) > 0),
    CONSTRAINT product_category_name_nonempty
        CHECK (length(btrim(category_name)) > 0)
);

CREATE TABLE public.product (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(6,3) NOT NULL DEFAULT 0.000,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.product_category (category_id),
    CONSTRAINT product_unit_price_positive
        CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_stock_quantity_nonnegative
        CHECK (stock_quantity >= 0),
    CONSTRAINT product_reorder_level_nonnegative
        CHECK (reorder_level >= 0)
);

CREATE TABLE public.sales_order (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    status public.order_status NOT NULL DEFAULT 'draft',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    shipped_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customer (customer_id),
    CONSTRAINT sales_order_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT sales_order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT sales_order_discount_within_subtotal
        CHECK (discount_amount <= subtotal_amount)
);

CREATE TABLE public.order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id),
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.product (product_id),
    CONSTRAINT order_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_item_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    provider_reference VARCHAR(160) NOT NULL UNIQUE,
    payment_method VARCHAR(40) NOT NULL,
    status public.payment_status NOT NULL DEFAULT 'pending',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.sales_order (order_id),
    CONSTRAINT payment_transaction_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_transaction_method_nonempty
        CHECK (length(btrim(payment_method)) > 0)
);

CREATE TABLE public.audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_type public.audit_event_type NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    actor_name VARCHAR(160) NOT NULL,
    event_payload TEXT,
    request_identifier UUID,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_entity_name_nonempty
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_event_entity_identifier_nonempty
        CHECK (length(btrim(entity_identifier)) > 0),
    CONSTRAINT audit_event_actor_name_nonempty
        CHECK (length(btrim(actor_name)) > 0)
);

CREATE UNIQUE INDEX idx_customer_email
    ON public.customer (lower(email));

CREATE INDEX idx_customer_address_customer_id
    ON public.customer_address (customer_id);

CREATE INDEX idx_product_sku
    ON public.product (sku);

CREATE INDEX idx_product_category_id
    ON public.product (category_id);

CREATE INDEX idx_sales_order_status
    ON public.sales_order (status);

CREATE INDEX idx_sales_order_customer_id
    ON public.sales_order (customer_id);

CREATE INDEX idx_order_item_product_id
    ON public.order_item (product_id);

CREATE INDEX idx_payment_transaction_status
    ON public.payment_transaction (status);

CREATE INDEX idx_payment_transaction_order_id
    ON public.payment_transaction (order_id);

CREATE INDEX idx_audit_event_created_at
    ON public.audit_event (occurred_at);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_auditor;

GRANT SELECT ON public.customer TO app_reader;
GRANT SELECT ON public.customer_address TO app_reader;
GRANT SELECT ON public.product_category TO app_reader;
GRANT SELECT ON public.product TO app_reader;
GRANT SELECT ON public.sales_order TO app_reader;
GRANT SELECT ON public.order_item TO app_reader;
GRANT SELECT ON public.payment_transaction TO app_reader;
GRANT SELECT ON public.audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON public.customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.product_category TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.sales_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON public.payment_transaction TO app_writer;
GRANT SELECT, INSERT ON public.audit_event TO app_writer;

GRANT SELECT ON public.audit_event TO app_auditor;
GRANT SELECT ON public.customer TO app_auditor;
GRANT SELECT ON public.sales_order TO app_auditor;
GRANT SELECT ON public.payment_transaction TO app_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_auditor;

REVOKE DELETE ON public.customer FROM app_writer;
REVOKE DELETE ON public.customer_address FROM app_writer;
REVOKE DELETE ON public.product_category FROM app_writer;
REVOKE DELETE ON public.product FROM app_writer;
REVOKE DELETE ON public.sales_order FROM app_writer;
REVOKE DELETE ON public.order_item FROM app_writer;
REVOKE DELETE ON public.payment_transaction FROM app_writer;
REVOKE UPDATE, DELETE ON public.audit_event FROM app_writer;