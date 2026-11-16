DROP TABLE IF EXISTS public.migration_audit_log;
DROP TABLE IF EXISTS public.order_status_history;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.customer_orders;
DROP TABLE IF EXISTS public.inventory_movements;
DROP TABLE IF EXISTS public.product_inventory;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.customer_addresses;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.sales_regions;

DROP ROLE IF EXISTS migration_reporting_role;
DROP ROLE IF EXISTS migration_app_role;
DROP ROLE IF EXISTS migration_owner_role;

CREATE ROLE migration_owner_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE migration_reporting_role
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_app_role
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 20;

GRANT migration_reporting_role TO migration_app_role;

CREATE TABLE public.sales_regions (
    region_id integer PRIMARY KEY,
    region_code varchar(16) NOT NULL UNIQUE,
    region_name varchar(120) NOT NULL UNIQUE,
    regional_manager varchar(160),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    region_id integer NOT NULL REFERENCES public.sales_regions(region_id),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_activity_at timestamptz,
    attributes json,
    CONSTRAINT customers_status_values
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE public.customer_addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES public.customers(customer_id),
    address_type varchar(20) NOT NULL,
    address_line_one varchar(180) NOT NULL,
    address_line_two varchar(180),
    city varchar(100) NOT NULL,
    state_province varchar(100),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_values
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE public.products (
    product_id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    discontinued_at timestamptz,
    product_attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE public.product_inventory (
    product_id bigint NOT NULL REFERENCES public.products(product_id),
    region_id integer NOT NULL REFERENCES public.sales_regions(region_id),
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    warehouse_code varchar(32) NOT NULL,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, region_id),
    CONSTRAINT product_inventory_on_hand_nonnegative
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT product_inventory_reserved_nonnegative
        CHECK (quantity_reserved >= 0),
    CONSTRAINT product_inventory_reorder_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT product_inventory_reserved_within_stock
        CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE public.customer_orders (
    order_id bigserial PRIMARY KEY,
    order_number varchar(40) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES public.customers(customer_id),
    region_id integer NOT NULL REFERENCES public.sales_regions(region_id),
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    payment_status varchar(24) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(24) NOT NULL DEFAULT 'unfulfilled',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    paid_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    metadata json,
    CONSTRAINT customer_orders_status_values
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT customer_orders_payment_values
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT customer_orders_fulfillment_values
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT customer_orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_orders_total_reconciliation
        CHECK (
            total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        ),
    CONSTRAINT customer_orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE public.order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.customer_orders(order_id),
    product_id bigint NOT NULL REFERENCES public.products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_status varchar(24) NOT NULL DEFAULT 'open',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_reconciliation
        CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount),
    CONSTRAINT order_items_status_values
        CHECK (item_status IN ('open', 'allocated', 'shipped', 'returned', 'cancelled'))
);

CREATE TABLE public.order_status_history (
    status_history_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.customer_orders(order_id),
    previous_status varchar(24),
    new_status varchar(24) NOT NULL,
    changed_by varchar(160) NOT NULL,
    change_reason text,
    changed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_payload json,
    CONSTRAINT order_status_history_transition_values
        CHECK (
            new_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')
            AND (
                previous_status IS NULL
                OR previous_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')
            )
        )
);

CREATE TABLE public.inventory_movements (
    movement_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES public.products(product_id),
    region_id integer NOT NULL REFERENCES public.sales_regions(region_id),
    movement_type varchar(24) NOT NULL,
    quantity integer NOT NULL,
    reference_order_id bigint REFERENCES public.customer_orders(order_id),
    movement_reason varchar(240) NOT NULL,
    recorded_by varchar(160) NOT NULL,
    recorded_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    movement_metadata json,
    CONSTRAINT inventory_movements_type_values
        CHECK (movement_type IN ('receipt', 'reservation', 'release', 'shipment', 'adjustment', 'return')),
    CONSTRAINT inventory_movements_quantity_positive
        CHECK (quantity > 0)
);

CREATE TABLE public.migration_audit_log (
    audit_id bigserial PRIMARY KEY,
    event_name varchar(120) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    operation_name varchar(40) NOT NULL,
    executed_by varchar(160) NOT NULL DEFAULT CURRENT_USER,
    executed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    success boolean NOT NULL DEFAULT true,
    details json,
    CONSTRAINT migration_audit_operation_values
        CHECK (operation_name IN ('insert', 'update', 'delete', 'permission_change', 'migration')),
    CONSTRAINT migration_audit_event_name_nonempty
        CHECK (length(trim(event_name)) > 0)
);

CREATE INDEX customers_region_id_idx
    ON public.customers (region_id);

CREATE INDEX customers_status_activity_idx
    ON public.customers (customer_status, last_activity_at DESC);

CREATE INDEX customer_addresses_customer_type_idx
    ON public.customer_addresses (customer_id, address_type);

CREATE INDEX products_category_active_idx
    ON public.products (product_category, active);

CREATE INDEX product_inventory_region_quantity_idx
    ON public.product_inventory (region_id, quantity_on_hand);

CREATE INDEX customer_orders_customer_date_idx
    ON public.customer_orders (customer_id, placed_at DESC);

CREATE INDEX customer_orders_status_date_idx
    ON public.customer_orders (order_status, placed_at DESC);

CREATE INDEX order_items_order_id_idx
    ON public.order_items (order_id);

CREATE INDEX order_items_product_id_idx
    ON public.order_items (product_id);

CREATE INDEX order_status_history_order_date_idx
    ON public.order_status_history (order_id, changed_at DESC);

CREATE INDEX inventory_movements_product_date_idx
    ON public.inventory_movements (product_id, recorded_at DESC);

CREATE INDEX migration_audit_entity_date_idx
    ON public.migration_audit_log (entity_name, executed_at DESC);

REVOKE ALL ON TABLE public.sales_regions FROM PUBLIC;
REVOKE ALL ON TABLE public.customers FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE public.products FROM PUBLIC;
REVOKE ALL ON TABLE public.product_inventory FROM PUBLIC;
REVOKE ALL ON TABLE public.customer_orders FROM PUBLIC;
REVOKE ALL ON TABLE public.order_items FROM PUBLIC;
REVOKE ALL ON TABLE public.order_status_history FROM PUBLIC;
REVOKE ALL ON TABLE public.inventory_movements FROM PUBLIC;
REVOKE ALL ON TABLE public.migration_audit_log FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_app_role;
GRANT USAGE ON SCHEMA public TO migration_reporting_role;

GRANT SELECT, INSERT, UPDATE ON TABLE public.customers TO migration_app_role;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_addresses TO migration_app_role;
GRANT SELECT, INSERT, UPDATE ON TABLE public.customer_orders TO migration_app_role;
GRANT SELECT, INSERT, UPDATE ON TABLE public.order_items TO migration_app_role;
GRANT SELECT, INSERT ON TABLE public.order_status_history TO migration_app_role;
GRANT SELECT, INSERT, UPDATE ON TABLE public.inventory_movements TO migration_app_role;

GRANT SELECT ON TABLE public.sales_regions TO migration_app_role;
GRANT SELECT ON TABLE public.products TO migration_app_role;
GRANT SELECT, UPDATE ON TABLE public.product_inventory TO migration_app_role;
GRANT INSERT ON TABLE public.migration_audit_log TO migration_app_role;

GRANT SELECT ON TABLE public.sales_regions TO migration_reporting_role;
GRANT SELECT ON TABLE public.customers TO migration_reporting_role;
GRANT SELECT ON TABLE public.customer_addresses TO migration_reporting_role;
GRANT SELECT ON TABLE public.products TO migration_reporting_role;
GRANT SELECT ON TABLE public.product_inventory TO migration_reporting_role;
GRANT SELECT ON TABLE public.customer_orders TO migration_reporting_role;
GRANT SELECT ON TABLE public.order_items TO migration_reporting_role;
GRANT SELECT ON TABLE public.order_status_history TO migration_reporting_role;
GRANT SELECT ON TABLE public.inventory_movements TO migration_reporting_role;
GRANT SELECT ON TABLE public.migration_audit_log TO migration_reporting_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reporting_role;

ALTER TABLE public.sales_regions OWNER TO migration_owner_role;
ALTER TABLE public.customers OWNER TO migration_owner_role;
ALTER TABLE public.customer_addresses OWNER TO migration_owner_role;
ALTER TABLE public.products OWNER TO migration_owner_role;
ALTER TABLE public.product_inventory OWNER TO migration_owner_role;
ALTER TABLE public.customer_orders OWNER TO migration_owner_role;
ALTER TABLE public.order_items OWNER TO migration_owner_role;
ALTER TABLE public.order_status_history OWNER TO migration_owner_role;
ALTER TABLE public.inventory_movements OWNER TO migration_owner_role;
ALTER TABLE public.migration_audit_log OWNER TO migration_owner_role;

INSERT INTO public.sales_regions (
    region_id,
    region_code,
    region_name,
    regional_manager
)
VALUES
    (10, 'NORTH', 'Northern Operations', 'Operations North'),
    (20, 'SOUTH', 'Southern Operations', 'Operations South'),
    (30, 'EAST', 'Eastern Operations', 'Operations East'),
    (40, 'WEST', 'Western Operations', 'Operations West');

INSERT INTO public.migration_audit_log (
    event_name,
    entity_name,
    operation_name,
    details
)
VALUES (
    'complex_permissions_and_commerce_schema_created',
    'migration_2026_commerce_foundation',
    'migration',
    '{"tables_created":10,"roles_created":3,"permissions_configured":true}'::json
);