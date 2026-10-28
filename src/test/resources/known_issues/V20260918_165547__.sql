DROP TABLE IF EXISTS public.audit_event;
DROP TABLE IF EXISTS public.payment_transaction;
DROP TABLE IF EXISTS public.shipment_item;
DROP TABLE IF EXISTS public.shipment;
DROP TABLE IF EXISTS public.order_item;
DROP TABLE IF EXISTS public.customer_order;
DROP TABLE IF EXISTS public.product_category;
DROP TABLE IF EXISTS public.product;
DROP TABLE IF EXISTS public.category;
DROP TABLE IF EXISTS public.customer_address;
DROP TABLE IF EXISTS public.customer;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_writer
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_readonly
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.customer
(
    customer_id bigint NOT NULL,
    external_reference character varying(80) NOT NULL,
    first_name character varying(120) NOT NULL,
    last_name character varying(120) NOT NULL,
    email_address character varying(320) NOT NULL,
    phone_number character varying(40),
    date_of_birth date,
    preferred_locale character varying(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status character varying(30) NOT NULL DEFAULT 'active',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customer_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customer_email_address_key UNIQUE (email_address),
    CONSTRAINT customer_account_status_check CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_preferred_locale_check CHECK (length(preferred_locale) >= 2)
);

CREATE TABLE public.customer_address
(
    address_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    address_type character varying(20) NOT NULL,
    address_line_one character varying(200) NOT NULL,
    address_line_two character varying(200),
    city character varying(120) NOT NULL,
    region character varying(120),
    postal_code character varying(30) NOT NULL,
    country_code character varying(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_pkey PRIMARY KEY (address_id),
    CONSTRAINT customer_address_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES public.customer (customer_id),
    CONSTRAINT customer_address_type_check
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_code_check
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.category
(
    category_id bigint NOT NULL,
    parent_category_id bigint,
    category_code character varying(60) NOT NULL,
    category_name character varying(160) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT category_pkey PRIMARY KEY (category_id),
    CONSTRAINT category_code_key UNIQUE (category_code),
    CONSTRAINT category_parent_fkey
        FOREIGN KEY (parent_category_id) REFERENCES public.category (category_id),
    CONSTRAINT category_display_order_check CHECK (display_order >= 0)
);

CREATE TABLE public.product
(
    product_id bigint NOT NULL,
    sku character varying(80) NOT NULL,
    product_name character varying(240) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    currency_code character varying(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    product_status character varying(30) NOT NULL DEFAULT 'active',
    tax_code character varying(40),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_pkey PRIMARY KEY (product_id),
    CONSTRAINT product_sku_key UNIQUE (sku),
    CONSTRAINT product_unit_price_check CHECK (unit_price >= 0),
    CONSTRAINT product_inventory_quantity_check CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_threshold_check CHECK (reorder_threshold >= 0),
    CONSTRAINT product_currency_code_check CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT product_status_check CHECK (product_status IN ('active', 'inactive', 'retired'))
);

CREATE TABLE public.product_category
(
    product_id bigint NOT NULL,
    category_id bigint NOT NULL,
    assigned_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by character varying(120) NOT NULL,
    CONSTRAINT product_category_pkey PRIMARY KEY (product_id, category_id),
    CONSTRAINT product_category_product_fkey
        FOREIGN KEY (product_id) REFERENCES public.product (product_id),
    CONSTRAINT product_category_category_fkey
        FOREIGN KEY (category_id) REFERENCES public.category (category_id)
);

CREATE TABLE public.customer_order
(
    order_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number character varying(80) NOT NULL,
    order_status character varying(30) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code character varying(3) NOT NULL DEFAULT 'USD',
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_pkey PRIMARY KEY (order_id),
    CONSTRAINT customer_order_number_key UNIQUE (order_number),
    CONSTRAINT customer_order_customer_fkey
        FOREIGN KEY (customer_id) REFERENCES public.customer (customer_id),
    CONSTRAINT customer_order_billing_address_fkey
        FOREIGN KEY (billing_address_id) REFERENCES public.customer_address (address_id),
    CONSTRAINT customer_order_shipping_address_fkey
        FOREIGN KEY (shipping_address_id) REFERENCES public.customer_address (address_id),
    CONSTRAINT customer_order_status_check
        CHECK (order_status IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_order_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_currency_code_check
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.order_item
(
    order_item_id bigint NOT NULL,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    item_status character varying(30) NOT NULL DEFAULT 'open',
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_item_order_fkey
        FOREIGN KEY (order_id) REFERENCES public.customer_order (order_id),
    CONSTRAINT order_item_product_fkey
        FOREIGN KEY (product_id) REFERENCES public.product (product_id),
    CONSTRAINT order_item_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_check CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_amount_check CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_amount_check CHECK (tax_amount >= 0),
    CONSTRAINT order_item_line_total_check CHECK (line_total >= 0),
    CONSTRAINT order_item_status_check CHECK (item_status IN ('open', 'fulfilled', 'cancelled'))
);

CREATE TABLE public.shipment
(
    shipment_id bigint NOT NULL,
    order_id bigint NOT NULL,
    tracking_number character varying(160),
    carrier_name character varying(100),
    shipment_status character varying(30) NOT NULL DEFAULT 'awaiting_fulfillment',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    destination_country_code character varying(2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipment_order_fkey
        FOREIGN KEY (order_id) REFERENCES public.customer_order (order_id),
    CONSTRAINT shipment_tracking_number_key UNIQUE (tracking_number),
    CONSTRAINT shipment_status_check
        CHECK (shipment_status IN ('awaiting_fulfillment', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipment_destination_country_check
        CHECK (destination_country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.shipment_item
(
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    packed_at timestamp with time zone,
    CONSTRAINT shipment_item_pkey PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_item_shipment_fkey
        FOREIGN KEY (shipment_id) REFERENCES public.shipment (shipment_id),
    CONSTRAINT shipment_item_order_item_fkey
        FOREIGN KEY (order_item_id) REFERENCES public.order_item (order_item_id),
    CONSTRAINT shipment_item_quantity_check CHECK (quantity > 0)
);

CREATE TABLE public.payment_transaction
(
    payment_transaction_id bigint NOT NULL,
    order_id bigint NOT NULL,
    transaction_reference character varying(160) NOT NULL,
    payment_provider character varying(80) NOT NULL,
    transaction_type character varying(30) NOT NULL,
    transaction_status character varying(30) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code character varying(3) NOT NULL,
    processed_at timestamp with time zone,
    response_code character varying(40),
    response_message text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_pkey PRIMARY KEY (payment_transaction_id),
    CONSTRAINT payment_transaction_order_fkey
        FOREIGN KEY (order_id) REFERENCES public.customer_order (order_id),
    CONSTRAINT payment_transaction_reference_key UNIQUE (transaction_reference),
    CONSTRAINT payment_transaction_type_check
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transaction_status_check
        CHECK (transaction_status IN ('pending', 'approved', 'declined', 'failed', 'reversed')),
    CONSTRAINT payment_transaction_amount_check CHECK (amount >= 0),
    CONSTRAINT payment_transaction_currency_check CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.audit_event
(
    audit_event_id bigint NOT NULL,
    entity_name character varying(100) NOT NULL,
    entity_identifier character varying(160) NOT NULL,
    event_action character varying(40) NOT NULL,
    actor_name character varying(160) NOT NULL,
    event_timestamp timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_address character varying(64),
    event_summary text NOT NULL,
    event_details json,
    CONSTRAINT audit_event_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_event_action_check
        CHECK (event_action IN ('create', 'update', 'delete', 'read', 'login', 'logout')),
    CONSTRAINT audit_event_summary_check CHECK (length(event_summary) > 0)
);

REVOKE ALL ON TABLE
    public.customer,
    public.customer_address,
    public.category,
    public.product,
    public.product_category,
    public.customer_order,
    public.order_item,
    public.shipment,
    public.shipment_item,
    public.payment_transaction,
    public.audit_event
FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE
    public.customer,
    public.customer_address,
    public.category,
    public.product,
    public.product_category,
    public.customer_order,
    public.order_item,
    public.shipment,
    public.shipment_item,
    public.payment_transaction,
    public.audit_event
TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.customer,
    public.customer_address,
    public.customer_order,
    public.order_item,
    public.shipment,
    public.shipment_item,
    public.payment_transaction
TO app_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.product,
    public.product_category
TO app_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.audit_event
TO app_writer;

GRANT SELECT ON TABLE
    public.customer,
    public.customer_address,
    public.category,
    public.product,
    public.product_category,
    public.customer_order,
    public.order_item,
    public.shipment,
    public.shipment_item,
    public.payment_transaction,
    public.audit_event
TO app_readonly;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_owner;