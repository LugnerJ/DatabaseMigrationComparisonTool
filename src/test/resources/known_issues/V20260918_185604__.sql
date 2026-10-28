DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.payment_transactions;
DROP TABLE IF EXISTS public.shipment_items;
DROP TABLE IF EXISTS public.shipments;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.warehouses;
DROP TABLE IF EXISTS public.suppliers;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_reader;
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

CREATE ROLE application_reader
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

CREATE TABLE public.suppliers
(
    supplier_id bigserial PRIMARY KEY,
    supplier_code varchar(40) NOT NULL UNIQUE,
    supplier_name varchar(200) NOT NULL,
    contact_email varchar(200),
    contact_phone varchar(50),
    tax_identifier varchar(100),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT suppliers_name_not_blank
        CHECK (length(btrim(supplier_name)) > 0),
    CONSTRAINT suppliers_code_not_blank
        CHECK (length(btrim(supplier_code)) > 0)
);

CREATE TABLE public.warehouses
(
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(200) NOT NULL,
    street_address varchar(200),
    city varchar(100),
    region varchar(100),
    postal_code varchar(30),
    country_code char(2) NOT NULL DEFAULT 'US',
    capacity_units numeric(18,2) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_name_not_blank
        CHECK (length(btrim(warehouse_name)) > 0)
);

CREATE TABLE public.customers
(
    customer_id bigserial PRIMARY KEY,
    customer_number varchar(50) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(200) NOT NULL UNIQUE,
    phone_number varchar(50),
    date_of_birth date,
    loyalty_points integer NOT NULL DEFAULT 0,
    account_status varchar(20) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    CONSTRAINT customers_loyalty_points_nonnegative
        CHECK (loyalty_points >= 0),
    CONSTRAINT customers_account_status_valid
        CHECK (account_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_email_not_blank
        CHECK (length(btrim(email_address)) > 3)
);

CREATE TABLE public.customer_addresses
(
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL DEFAULT 'shipping',
    recipient_name varchar(200) NOT NULL,
    street_line_one varchar(200) NOT NULL,
    street_line_two varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL DEFAULT 'US',
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id),
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_recipient_not_blank
        CHECK (length(btrim(recipient_name)) > 0)
);

CREATE TABLE public.product_categories
(
    category_id bigserial PRIMARY KEY,
    category_code varchar(40) NOT NULL UNIQUE,
    category_name varchar(100) NOT NULL UNIQUE,
    description text,
    parent_category_id bigint,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.product_categories(category_id),
    CONSTRAINT product_categories_display_order_nonnegative
        CHECK (display_order >= 0)
);

CREATE TABLE public.products
(
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    category_id bigint NOT NULL,
    supplier_id bigint,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL,
    weight_grams numeric(12,3),
    reorder_level integer NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.product_categories(category_id),
    CONSTRAINT products_supplier_fk
        FOREIGN KEY (supplier_id)
        REFERENCES public.suppliers(supplier_id),
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT products_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT products_reorder_level_nonnegative
        CHECK (reorder_level >= 0)
);

CREATE TABLE public.orders
(
    order_id bigserial PRIMARY KEY,
    order_number varchar(60) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_status varchar(20) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers(customer_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.customer_addresses(address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.customer_addresses(address_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN
            ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE public.order_items
(
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products(product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_items_unique_product_per_order
        UNIQUE (order_id, product_id)
);

CREATE TABLE public.shipments
(
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(100) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(20) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id),
    CONSTRAINT shipments_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES public.warehouses(warehouse_id),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN
            ('pending', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_sequence
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE public.shipment_items
(
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity_shipped integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES public.shipments(shipment_id),
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES public.order_items(order_item_id),
    CONSTRAINT shipment_items_quantity_positive
        CHECK (quantity_shipped > 0),
    CONSTRAINT shipment_items_unique_order_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE public.payment_transactions
(
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(100) NOT NULL UNIQUE,
    payment_provider varchar(100) NOT NULL,
    transaction_type varchar(20) NOT NULL,
    transaction_status varchar(20) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    response_code varchar(50),
    response_message text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders(order_id),
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN
            ('pending', 'approved', 'declined', 'failed', 'reversed')),
    CONSTRAINT payment_transactions_amount_positive
        CHECK (amount > 0)
);

CREATE TABLE public.audit_events
(
    audit_event_id bigserial PRIMARY KEY,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(100) NOT NULL,
    event_action varchar(100) NOT NULL,
    actor_name varchar(200) NOT NULL,
    event_payload json,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_text varchar(100),
    CONSTRAINT audit_events_entity_type_not_blank
        CHECK (length(btrim(entity_type)) > 0),
    CONSTRAINT audit_events_event_action_not_blank
        CHECK (length(btrim(event_action)) > 0)
);

CREATE INDEX suppliers_active_name_idx
    ON public.suppliers (is_active, supplier_name);

CREATE INDEX warehouses_active_code_idx
    ON public.warehouses (is_active, warehouse_code);

CREATE INDEX customer_addresses_customer_type_idx
    ON public.customer_addresses (customer_id, address_type);

CREATE INDEX products_category_supplier_idx
    ON public.products (category_id, supplier_id);

CREATE INDEX products_active_name_idx
    ON public.products (is_discontinued, product_name);

CREATE INDEX orders_customer_status_created_idx
    ON public.orders (customer_id, order_status, created_at DESC);

CREATE INDEX orders_created_status_idx
    ON public.orders (created_at DESC, order_status);

CREATE INDEX order_items_product_idx
    ON public.order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON public.shipments (order_id, shipment_status);

CREATE INDEX payment_transactions_order_status_idx
    ON public.payment_transactions (order_id, transaction_status);

CREATE INDEX audit_events_entity_timestamp_idx
    ON public.audit_events
    (entity_type, entity_identifier, event_timestamp DESC);

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.customers,
       public.customer_addresses,
       public.orders,
       public.order_items,
       public.shipments,
       public.shipment_items,
       public.payment_transactions,
       public.audit_events
    TO application_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.products,
       public.product_categories,
       public.suppliers,
       public.warehouses
    TO migration_owner;

GRANT SELECT
    ON public.customers,
       public.customer_addresses,
       public.orders,
       public.order_items,
       public.shipments,
       public.shipment_items,
       public.payment_transactions,
       public.products,
       public.product_categories,
       public.suppliers,
       public.warehouses,
       public.audit_events
    TO application_reader;

GRANT SELECT
    ON public.orders,
       public.order_items,
       public.products,
       public.product_categories,
       public.customers,
       public.payment_transactions,
       public.shipments,
       public.shipment_items,
       public.audit_events
    TO reporting_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_owner;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO reporting_user;

GRANT application_reader TO reporting_user;
GRANT application_user TO migration_owner;

REVOKE ALL
    ON public.audit_events
    FROM application_reader;

GRANT SELECT
    ON public.audit_events
    TO reporting_user;

REVOKE ALL
    ON public.payment_transactions
    FROM application_reader;

GRANT SELECT
    ON public.payment_transactions
    TO reporting_user;