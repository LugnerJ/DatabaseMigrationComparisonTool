DROP VIEW IF EXISTS public.v_customer_order_summary;
DROP VIEW IF EXISTS public.v_product_inventory;
DROP VIEW IF EXISTS public.v_order_details;

DROP INDEX IF EXISTS public.idx_audit_events_entity;
DROP INDEX IF EXISTS public.idx_order_items_product;
DROP INDEX IF EXISTS public.idx_orders_status_time;
DROP INDEX IF EXISTS public.idx_orders_customer_time;
DROP INDEX IF EXISTS public.idx_inventory_organization_type;
DROP INDEX IF EXISTS public.idx_inventory_product_time;
DROP INDEX IF EXISTS public.idx_products_attributes;
DROP INDEX IF EXISTS public.idx_products_active_name;
DROP INDEX IF EXISTS public.idx_categories_parent;
DROP INDEX IF EXISTS public.idx_customers_email_lower;
DROP INDEX IF EXISTS public.idx_customers_organization_status;
DROP INDEX IF EXISTS public.idx_addresses_organization_type;

DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.inventory_movements;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;
DROP TABLE IF EXISTS public.organizations;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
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

CREATE TABLE public.organizations (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    contact_email varchar(320),
    contact_phone varchar(40),
    billing_currency char(3) NOT NULL DEFAULT 'USD',
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    metadata jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_format
        CHECK (length(trim(organization_code)) BETWEEN 3 AND 40),
    CONSTRAINT organizations_name_format
        CHECK (length(trim(organization_name)) >= 2),
    CONSTRAINT organizations_currency_format
        CHECK (billing_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE public.addresses (
    address_id bigint PRIMARY KEY,
    organization_id bigint
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    address_type varchar(30) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30),
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_type_format
        CHECK (address_type IN ('billing', 'shipping', 'office', 'warehouse')),
    CONSTRAINT addresses_country_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT addresses_line_format
        CHECK (length(trim(address_line_1)) > 0)
);

CREATE TABLE public.customers (
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    primary_address_id bigint
        REFERENCES public.addresses (address_id)
        ON UPDATE CASCADE,
    external_reference varchar(100),
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    marketing_opt_in boolean NOT NULL DEFAULT false,
    preferences jsonb,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    CONSTRAINT customers_status_format
        CHECK (customer_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customers_points_nonnegative
        CHECK (loyalty_points >= 0),
    CONSTRAINT customers_email_format
        CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_name_format
        CHECK (
            length(trim(first_name)) > 0
            AND length(trim(last_name)) > 0
        )
);

CREATE TABLE public.categories (
    category_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    parent_category_id bigint
        REFERENCES public.categories (category_id)
        ON UPDATE CASCADE,
    category_code varchar(50) NOT NULL,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_order_nonnegative
        CHECK (display_order >= 0),
    CONSTRAINT categories_name_format
        CHECK (length(trim(category_name)) >= 2),
    CONSTRAINT categories_code_format
        CHECK (length(trim(category_code)) >= 2),
    CONSTRAINT categories_unique_code
        UNIQUE (organization_id, category_code)
);

CREATE TABLE public.products (
    product_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2),
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes jsonb,
    available_from date,
    discontinued_at date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_nonnegative
        CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT products_reorder_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT products_dates_valid
        CHECK (
            discontinued_at IS NULL
            OR available_from IS NULL
            OR discontinued_at >= available_from
        ),
    CONSTRAINT products_unique_sku
        UNIQUE (organization_id, sku)
);

CREATE TABLE public.product_categories (
    product_id bigint NOT NULL
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    category_id bigint NOT NULL
        REFERENCES public.categories (category_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by varchar(120),
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE public.inventory_movements (
    movement_id bigint PRIMARY KEY,
    product_id bigint NOT NULL
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(100),
    movement_reason text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by varchar(120),
    CONSTRAINT inventory_movement_type_format
        CHECK (
            movement_type IN (
                'receipt',
                'sale',
                'return',
                'adjustment',
                'transfer',
                'reservation'
            )
        ),
    CONSTRAINT inventory_quantity_nonzero
        CHECK (quantity <> 0)
);

CREATE TABLE public.orders (
    order_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    customer_id bigint NOT NULL
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE,
    billing_address_id bigint
        REFERENCES public.addresses (address_id)
        ON UPDATE CASCADE,
    shipping_address_id bigint
        REFERENCES public.addresses (address_id)
        ON UPDATE CASCADE,
    order_number varchar(80) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_format
        CHECK (
            order_status IN (
                'pending',
                'confirmed',
                'processing',
                'fulfilled',
                'cancelled',
                'refunded'
            )
        ),
    CONSTRAINT orders_payment_status_format
        CHECK (
            payment_status IN (
                'unpaid',
                'authorized',
                'paid',
                'partially_refunded',
                'refunded',
                'failed'
            )
        ),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (
            total_amount =
            subtotal - discount_amount + tax_amount + shipping_amount
        ),
    CONSTRAINT orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_unique_number
        UNIQUE (organization_id, order_number)
);

CREATE TABLE public.order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    product_id bigint NOT NULL
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_description varchar(300),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_consistent
        CHECK (
            line_total =
            (quantity * unit_price) - discount_amount + tax_amount
        ),
    CONSTRAINT order_items_unique_line
        UNIQUE (order_id, line_number)
);

CREATE TABLE public.audit_events (
    event_id bigint PRIMARY KEY,
    organization_id bigint
        REFERENCES public.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    actor_name varchar(160),
    event_type varchar(80) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_id bigint,
    event_description text,
    event_payload jsonb,
    source_ip varchar(45),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_format
        CHECK (length(trim(event_type)) >= 2),
    CONSTRAINT audit_entity_name_format
        CHECK (length(trim(entity_name)) >= 2)
);

CREATE INDEX idx_addresses_organization_type
    ON public.addresses (organization_id, address_type, is_default);

CREATE INDEX idx_customers_organization_status
    ON public.customers (
        organization_id,
        customer_status,
        last_name,
        first_name
    );

CREATE INDEX idx_customers_email_lower
    ON public.customers (organization_id, lower(email));

CREATE INDEX idx_categories_parent
    ON public.categories (
        organization_id,
        parent_category_id,
        display_order
    );

CREATE INDEX idx_products_active_name
    ON public.products (
        organization_id,
        is_active,
        product_name
    );

CREATE INDEX idx_products_attributes
    ON public.products
    USING gin (attributes);

CREATE INDEX idx_inventory_product_time
    ON public.inventory_movements (product_id, occurred_at DESC);

CREATE INDEX idx_inventory_organization_type
    ON public.inventory_movements (
        organization_id,
        movement_type,
        occurred_at DESC
    );

CREATE INDEX idx_orders_customer_time
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX idx_orders_status_time
    ON public.orders (
        organization_id,
        order_status,
        created_at DESC
    );

CREATE INDEX idx_order_items_product
    ON public.order_items (product_id, order_id);

CREATE INDEX idx_audit_events_entity
    ON public.audit_events (
        entity_name,
        entity_id,
        occurred_at DESC
    );

CREATE VIEW public.v_order_details AS
SELECT
    o.order_id,
    o.organization_id,
    o.order_number,
    o.order_status,
    o.payment_status,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    o.currency_code,
    count(oi.order_item_id) AS item_count,
    coalesce(sum(oi.quantity), 0) AS total_units,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    o.created_at,
    o.placed_at,
    o.fulfilled_at
FROM public.orders AS o
JOIN public.customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN public.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.organization_id,
    o.order_number,
    o.order_status,
    o.payment_status,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    o.currency_code,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    o.created_at,
    o.placed_at,
    o.fulfilled_at;

CREATE VIEW public.v_product_inventory AS
SELECT
    p.product_id,
    p.organization_id,
    p.sku,
    p.product_name,
    p.unit_price,
    p.reorder_level,
    coalesce(sum(im.quantity), 0) AS available_quantity,
    coalesce(
        sum(
            CASE
                WHEN im.movement_type = 'reservation'
                THEN abs(im.quantity)
                ELSE 0
            END
        ),
        0
    ) AS reserved_quantity,
    coalesce(sum(im.quantity), 0)
        - coalesce(
            sum(
                CASE
                    WHEN im.movement_type = 'reservation'
                    THEN abs(im.quantity)
                    ELSE 0
                END
            ),
            0
        ) AS sellable_quantity,
    CASE
        WHEN coalesce(sum(im.quantity), 0)
            - coalesce(
                sum(
                    CASE
                        WHEN im.movement_type = 'reservation'
                        THEN abs(im.quantity)
                        ELSE 0
                    END
                ),
                0
            ) <= p.reorder_level
        THEN true
        ELSE false
    END AS requires_reorder
FROM public.products AS p
LEFT JOIN public.inventory_movements AS im
    ON im.product_id = p.product_id
GROUP BY
    p.product_id,
    p.organization_id,
    p.sku,
    p.product_name,
    p.unit_price,
    p.reorder_level;

CREATE VIEW public.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.organization_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email,
    count(o.order_id) AS order_count,
    coalesce(sum(o.total_amount), 0::numeric) AS lifetime_value,
    coalesce(avg(o.total_amount), 0::numeric) AS average_order_value,
    max(o.created_at) AS latest_order_at,
    count(o.order_id)
        FILTER (WHERE o.order_status = 'fulfilled')
        AS fulfilled_order_count,
    count(o.order_id)
        FILTER (WHERE o.order_status = 'cancelled')
        AS cancelled_order_count
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.organization_id,
    c.first_name,
    c.last_name,
    c.email;

GRANT USAGE ON SCHEMA public
    TO app_owner, app_writer, app_reader;

GRANT ALL PRIVILEGES ON TABLE
    public.organizations,
    public.addresses,
    public.customers,
    public.categories,
    public.product_categories,
    public.products,
    public.inventory_movements,
    public.orders,
    public.order_items,
    public.audit_events
    TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE
    public.organizations,
    public.addresses,
    public.customers,
    public.categories,
    public.product_categories,
    public.products,
    public.inventory_movements,
    public.orders,
    public.order_items,
    public.audit_events
    TO app_writer;

GRANT SELECT ON TABLE
    public.organizations,
    public.addresses,
    public.customers,
    public.categories,
    public.product_categories,
    public.products,
    public.inventory_movements,
    public.orders,
    public.order_items,
    public.audit_events
    TO app_reader;

GRANT SELECT ON
    public.v_order_details,
    public.v_product_inventory,
    public.v_customer_order_summary
    TO app_writer, app_reader;

GRANT ALL PRIVILEGES ON
    public.v_order_details,
    public.v_product_inventory,
    public.v_customer_order_summary
    TO app_owner;

REVOKE ALL ON public.audit_events FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON public.audit_events FROM app_writer;

GRANT SELECT ON public.audit_events TO app_reader;
GRANT SELECT, INSERT ON public.audit_events TO app_writer;