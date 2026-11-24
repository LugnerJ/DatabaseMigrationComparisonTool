DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;

DROP SEQUENCE IF EXISTS public.audit_events_id_seq;
DROP SEQUENCE IF EXISTS public.payment_transactions_id_seq;
DROP SEQUENCE IF EXISTS public.shipments_id_seq;
DROP SEQUENCE IF EXISTS public.order_items_id_seq;
DROP SEQUENCE IF EXISTS public.orders_id_seq;
DROP SEQUENCE IF EXISTS public.products_id_seq;
DROP SEQUENCE IF EXISTS public.customers_id_seq;
DROP SEQUENCE IF EXISTS public.addresses_id_seq;

DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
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

CREATE ROLE app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE SEQUENCE public.addresses_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.customers_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.products_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.orders_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.order_items_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.shipments_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.payment_transactions_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE public.audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE public.addresses (
    address_id bigint NOT NULL DEFAULT nextval('public.addresses_id_seq'::regclass),
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    state_code varchar(20),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT addresses_country_code_key UNIQUE (address_id, country_code),
    CONSTRAINT addresses_country_code_length CHECK (length(country_code) = 2),
    CONSTRAINT addresses_postal_code_nonempty CHECK (length(btrim(postal_code)) > 0)
);

CREATE TABLE public.customers (
    customer_id bigint NOT NULL DEFAULT nextval('public.customers_id_seq'::regclass),
    customer_reference varchar(40) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    phone_number varchar(40),
    billing_address_id bigint,
    shipping_address_id bigint,
    status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_reference_key UNIQUE (customer_reference),
    CONSTRAINT customers_billing_address_fkey
        FOREIGN KEY (billing_address_id)
        REFERENCES public.addresses(address_id),
    CONSTRAINT customers_shipping_address_fkey
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.addresses(address_id),
    CONSTRAINT customers_status_check
        CHECK (status IN ('active', 'inactive', 'suspended', 'closed')),
    CONSTRAINT customers_name_check
        CHECK (
            length(btrim(first_name)) > 0
            AND length(btrim(last_name)) > 0
        )
);

CREATE UNIQUE INDEX customers_email_key
    ON public.customers (lower(email));

CREATE TABLE public.products (
    product_id bigint NOT NULL DEFAULT nextval('public.products_id_seq'::regclass),
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (sku),
    CONSTRAINT products_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_check
        CHECK (
            available_quantity >= 0
            AND reorder_level >= 0
        ),
    CONSTRAINT products_currency_code_check
        CHECK (length(currency_code) = 3)
);

CREATE TABLE public.orders (
    order_id bigint NOT NULL DEFAULT nextval('public.orders_id_seq'::regclass),
    order_number varchar(50) NOT NULL,
    customer_id bigint NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_number_key UNIQUE (order_number),
    CONSTRAINT orders_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id),
    CONSTRAINT orders_status_check
        CHECK (
            order_status IN (
                'pending',
                'confirmed',
                'processing',
                'shipped',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT orders_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
            AND total_amount =
                subtotal_amount
                + tax_amount
                + shipping_amount
                - discount_amount
        ),
    CONSTRAINT orders_currency_code_check
        CHECK (length(currency_code) = 3)
);

CREATE TABLE public.order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('public.order_items_id_seq'::regclass),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id),
    CONSTRAINT order_items_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES public.products(product_id),
    CONSTRAINT order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_check CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT order_items_total_check
        CHECK (line_total = (quantity * unit_price) - discount_amount),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id)
);

CREATE TABLE public.shipments (
    shipment_id bigint NOT NULL DEFAULT nextval('public.shipments_id_seq'::regclass),
    order_id bigint NOT NULL,
    shipment_reference varchar(80) NOT NULL,
    carrier_name varchar(100),
    tracking_number varchar(160),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipments_reference_key UNIQUE (shipment_reference),
    CONSTRAINT shipments_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id),
    CONSTRAINT shipments_status_check
        CHECK (
            shipment_status IN (
                'pending',
                'label_created',
                'in_transit',
                'delivered',
                'exception',
                'returned'
            )
        ),
    CONSTRAINT shipments_delivery_dates_check
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE public.payment_transactions (
    payment_transaction_id bigint NOT NULL DEFAULT nextval('public.payment_transactions_id_seq'::regclass),
    order_id bigint NOT NULL,
    transaction_reference varchar(100) NOT NULL,
    payment_provider varchar(80) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_message text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_pkey PRIMARY KEY (payment_transaction_id),
    CONSTRAINT payment_transactions_reference_key UNIQUE (transaction_reference),
    CONSTRAINT payment_transactions_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id),
    CONSTRAINT payment_transactions_type_check
        CHECK (
            transaction_type IN (
                'authorization',
                'capture',
                'refund',
                'void'
            )
        ),
    CONSTRAINT payment_transactions_status_check
        CHECK (
            transaction_status IN (
                'pending',
                'succeeded',
                'failed',
                'reversed'
            )
        ),
    CONSTRAINT payment_transactions_amount_check CHECK (amount >= 0),
    CONSTRAINT payment_transactions_currency_check
        CHECK (length(currency_code) = 3)
);

CREATE TABLE public.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('public.audit_events_id_seq'::regclass),
    event_identifier uuid NOT NULL DEFAULT gen_random_uuid(),
    actor_name varchar(160) NOT NULL,
    action_name varchar(120) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    event_payload text,
    source_ip_address varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_identifier_key UNIQUE (event_identifier),
    CONSTRAINT audit_events_actor_check
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_events_action_check
        CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX customers_status_idx
    ON public.customers (status, registered_at DESC);

CREATE INDEX customers_last_seen_idx
    ON public.customers (last_seen_at DESC)
    WHERE last_seen_at IS NOT NULL;

CREATE INDEX products_category_active_idx
    ON public.products (category_name, is_active, product_name);

CREATE INDEX products_reorder_idx
    ON public.products (available_quantity, reorder_level)
    WHERE is_active = true;

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_placed_idx
    ON public.orders (order_status, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id, order_id);

CREATE INDEX shipments_order_status_idx
    ON public.shipments (order_id, shipment_status);

CREATE INDEX shipments_tracking_idx
    ON public.shipments (tracking_number)
    WHERE tracking_number IS NOT NULL;

CREATE INDEX payment_transactions_order_created_idx
    ON public.payment_transactions (order_id, created_at DESC);

CREATE INDEX payment_transactions_status_idx
    ON public.payment_transactions (transaction_status, processed_at DESC);

CREATE INDEX audit_events_entity_idx
    ON public.audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE INDEX audit_events_actor_time_idx
    ON public.audit_events (actor_name, occurred_at DESC);

REVOKE ALL ON TABLE public.addresses FROM PUBLIC;
REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.shipments FROM PUBLIC;
REVOKE ALL ON TABLE public.payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE public.audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_auditor;

GRANT ALL PRIVILEGES ON TABLE public.addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.shipments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE public.audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.addresses
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.customers
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.products
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.orders
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.order_items
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.shipments
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE public.payment_transactions
    TO app_writer;

GRANT INSERT
    ON TABLE public.audit_events
    TO app_writer;

GRANT SELECT
    ON TABLE public.addresses
    TO app_reader;

GRANT SELECT
    ON TABLE public.customers
    TO app_reader;

GRANT SELECT
    ON TABLE public.products
    TO app_reader;

GRANT SELECT
    ON TABLE public.orders
    TO app_reader;

GRANT SELECT
    ON TABLE public.order_items
    TO app_reader;

GRANT SELECT
    ON TABLE public.shipments
    TO app_reader;

GRANT SELECT
    ON TABLE public.payment_transactions
    TO app_reader;

GRANT SELECT
    ON TABLE public.audit_events
    TO app_auditor;

GRANT SELECT
    ON TABLE public.orders
    TO app_auditor;

GRANT SELECT
    ON TABLE public.payment_transactions
    TO app_auditor;

GRANT USAGE, SELECT
    ON SEQUENCE public.addresses_id_seq
    TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.customers_id_seq
    TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.products_id_seq
    TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.orders_id_seq
    TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.order_items_id_seq
    TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.shipments_id_seq
    TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.payment_transactions_id_seq
    TO app_writer;

GRANT USAGE, SELECT
    ON SEQUENCE public.audit_events_id_seq
    TO app_writer;

GRANT app_reader TO app_auditor;
GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;