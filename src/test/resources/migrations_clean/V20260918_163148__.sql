DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipment_items;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.product_reviews;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE public.customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    date_of_birth date,
    preferred_language varchar(20) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    profile_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_check
        CHECK (account_status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customers_points_check
        CHECK (loyalty_points >= 0)
);

CREATE TABLE public.addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(100) NOT NULL,
    state_province varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_check
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_check
        CHECK (char_length(country_code) = 2)
);

CREATE TABLE public.products (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_check
        CHECK (available_quantity >= 0),
    CONSTRAINT products_reorder_check
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_currency_check
        CHECK (char_length(currency_code) = 3)
);

CREATE TABLE public.product_reviews (
    review_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    rating smallint NOT NULL,
    review_title varchar(180),
    review_body text,
    moderation_status varchar(30) NOT NULL DEFAULT 'pending',
    verified_purchase boolean NOT NULL DEFAULT false,
    published_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
    CONSTRAINT product_reviews_status_check
        CHECK (moderation_status IN ('pending', 'approved', 'rejected')),
    CONSTRAINT product_reviews_unique_review
        UNIQUE (product_id, customer_id)
);

CREATE TABLE public.orders (
    order_id bigserial PRIMARY KEY,
    order_number varchar(40) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'created',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    customer_notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.addresses (address_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.addresses (address_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_check
        CHECK (order_status IN ('created', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_status_check
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_fulfillment_status_check
        CHECK (fulfillment_status IN ('unfulfilled', 'processing', 'shipped', 'delivered')),
    CONSTRAINT orders_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_currency_check
        CHECK (char_length(currency_code) = 3)
);

CREATE TABLE public.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_check
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT order_items_unique_product
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    shipping_label json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT shipments_status_check
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'lost', 'cancelled')),
    CONSTRAINT shipments_delivery_check
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE public.shipment_items (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES public.shipments (shipment_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES public.order_items (order_item_id)
        ON DELETE RESTRICT,
    CONSTRAINT shipment_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    provider_name varchar(80) NOT NULL,
    provider_transaction_reference varchar(180) NOT NULL UNIQUE,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT payment_transactions_type_check
        CHECK (transaction_type IN ('authorization', 'capture', 'sale', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_check
        CHECK (transaction_status IN ('pending', 'successful', 'failed', 'cancelled')),
    CONSTRAINT payment_transactions_amount_check
        CHECK (amount >= 0),
    CONSTRAINT payment_transactions_currency_check
        CHECK (char_length(currency_code) = 3)
);

CREATE TABLE public.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    entity_type varchar(80) NOT NULL,
    entity_id bigint NOT NULL,
    event_type varchar(100) NOT NULL,
    actor_role varchar(120),
    request_identifier varchar(180),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_check
        CHECK (entity_id > 0)
);

CREATE INDEX customers_status_index
    ON public.customers (account_status, created_at);

CREATE INDEX addresses_customer_index
    ON public.addresses (customer_id, address_type);

CREATE INDEX products_category_index
    ON public.products (category_name, is_active);

CREATE INDEX products_active_price_index
    ON public.products (is_active, unit_price);

CREATE INDEX product_reviews_product_index
    ON public.product_reviews (product_id, moderation_status);

CREATE INDEX orders_customer_index
    ON public.orders (customer_id, created_at);

CREATE INDEX orders_status_index
    ON public.orders (order_status, fulfillment_status, created_at);

CREATE INDEX order_items_product_index
    ON public.order_items (product_id, created_at);

CREATE INDEX shipments_order_index
    ON public.shipments (order_id, shipment_status);

CREATE INDEX payment_transactions_order_index
    ON public.payment_transactions (order_id, processed_at);

CREATE INDEX audit_events_entity_index
    ON public.audit_events (entity_type, entity_id, occurred_at);

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.customers,
       public.addresses,
       public.products,
       public.product_reviews,
       public.orders,
       public.order_items,
       public.shipments,
       public.shipment_items,
       public.payment_transactions,
       public.audit_events
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE public.customers_customer_id_seq,
       public.addresses_address_id_seq,
       public.products_product_id_seq,
       public.product_reviews_review_id_seq,
       public.orders_order_id_seq,
       public.order_items_order_item_id_seq,
       public.shipments_shipment_id_seq,
       public.shipment_items_shipment_item_id_seq,
       public.payment_transactions_payment_transaction_id_seq,
       public.audit_events_audit_event_id_seq
    TO application_user;

GRANT SELECT
    ON public.customers,
       public.addresses,
       public.products,
       public.product_reviews,
       public.orders,
       public.order_items,
       public.shipments,
       public.shipment_items,
       public.payment_transactions,
       public.audit_events
    TO reporting_user;

GRANT ALL PRIVILEGES
    ON public.customers,
       public.addresses,
       public.products,
       public.product_reviews,
       public.orders,
       public.order_items,
       public.shipments,
       public.shipment_items,
       public.payment_transactions,
       public.audit_events
    TO migration_owner;

GRANT USAGE, SELECT, UPDATE
    ON SEQUENCE public.customers_customer_id_seq,
       public.addresses_address_id_seq,
       public.products_product_id_seq,
       public.product_reviews_review_id_seq,
       public.orders_order_id_seq,
       public.order_items_order_item_id_seq,
       public.shipments_shipment_id_seq,
       public.shipment_items_shipment_item_id_seq,
       public.payment_transactions_payment_transaction_id_seq,
       public.audit_events_audit_event_id_seq
    TO migration_owner;

REVOKE INSERT, UPDATE, DELETE
    ON public.audit_events
    FROM reporting_user;

REVOKE ALL PRIVILEGES
    ON public.payment_transactions
    FROM reporting_user;

GRANT SELECT
    ON public.payment_transactions
    TO reporting_user;

REVOKE ALL PRIVILEGES
    ON public.customers,
       public.addresses,
       public.products,
       public.product_reviews,
       public.orders,
       public.order_items,
       public.shipments,
       public.shipment_items,
       public.payment_transactions,
       public.audit_events
    FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_owner;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;