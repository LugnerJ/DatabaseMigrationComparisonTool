DROP VIEW IF EXISTS public.customer_order_summary;
DROP VIEW IF EXISTS public.active_product_catalog;
DROP TABLE IF EXISTS public.audit_events;
DROP TABLE IF EXISTS public.order_items;
DROP TABLE IF EXISTS public.orders;
DROP TABLE IF EXISTS public.products;
DROP TABLE IF EXISTS public.product_categories;
DROP TABLE IF EXISTS public.categories;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.addresses;

DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_admin;

CREATE ROLE migration_app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

CREATE ROLE migration_app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOREPLICATION;

CREATE ROLE migration_app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    NOREPLICATION;

CREATE TABLE public.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(128) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_external_reference_unique UNIQUE (external_reference),
    CONSTRAINT customers_email_unique UNIQUE (email),
    CONSTRAINT customers_status_valid CHECK (
        status IN ('active', 'inactive', 'suspended', 'prospect')
    ),
    CONSTRAINT customers_name_valid CHECK (
        length(btrim(first_name)) > 0
        AND length(btrim(last_name)) > 0
    )
);

CREATE TABLE public.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(24) NOT NULL,
    address_line_1 VARCHAR(240) NOT NULL,
    address_line_2 VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    state_province VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_valid CHECK (
        address_type IN ('billing', 'shipping', 'other')
    ),
    CONSTRAINT addresses_country_code_valid CHECK (
        country_code ~ '^[A-Z]{2}$'
    )
);

CREATE TABLE public.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_code VARCHAR(64) NOT NULL,
    category_name VARCHAR(180) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_code_unique UNIQUE (category_code),
    CONSTRAINT categories_name_unique UNIQUE (category_name),
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES public.categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT categories_display_order_valid CHECK (
        display_order >= 0
    )
);

CREATE TABLE public.product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    category_label VARCHAR(180) NOT NULL,
    category_description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_category_fk
        FOREIGN KEY (category_id)
        REFERENCES public.categories (category_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_categories_label_unique UNIQUE (
        category_id,
        category_label
    )
);

CREATE TABLE public.products (
    product_id BIGSERIAL PRIMARY KEY,
    product_category_id BIGINT NOT NULL,
    sku VARCHAR(96) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    launched_at DATE,
    discontinued_at DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (product_category_id)
        REFERENCES public.product_categories (product_category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_sku_unique UNIQUE (sku),
    CONSTRAINT products_price_valid CHECK (
        unit_price >= 0
    ),
    CONSTRAINT products_inventory_valid CHECK (
        inventory_quantity >= 0
        AND reorder_threshold >= 0
    ),
    CONSTRAINT products_lifecycle_valid CHECK (
        discontinued_at IS NULL
        OR launched_at IS NULL
        OR discontinued_at >= launched_at
    ),
    CONSTRAINT products_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE public.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT,
    shipping_address_id BIGINT,
    order_number VARCHAR(64) NOT NULL,
    order_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES public.addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES public.addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_number_unique UNIQUE (order_number),
    CONSTRAINT orders_status_valid CHECK (
        order_status IN (
            'pending',
            'confirmed',
            'processing',
            'shipped',
            'fulfilled',
            'cancelled',
            'refunded'
        )
    ),
    CONSTRAINT orders_amounts_valid CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT orders_total_consistent CHECK (
        total_amount = subtotal_amount
            - discount_amount
            + tax_amount
            + shipping_amount
    ),
    CONSTRAINT orders_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE public.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    sku_snapshot VARCHAR(96) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES public.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES public.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_valid CHECK (
        quantity > 0
    ),
    CONSTRAINT order_items_price_valid CHECK (
        unit_price >= 0
        AND discount_amount >= 0
        AND line_total >= 0
    ),
    CONSTRAINT order_items_line_total_consistent CHECK (
        line_total = (quantity * unit_price) - discount_amount
    ),
    CONSTRAINT order_items_order_product_unique UNIQUE (
        order_id,
        product_id
    )
);

CREATE TABLE public.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(128) NOT NULL,
    entity_identifier VARCHAR(128) NOT NULL,
    event_type VARCHAR(48) NOT NULL,
    actor_name VARCHAR(128) NOT NULL DEFAULT CURRENT_USER,
    event_description TEXT NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_address INET,
    CONSTRAINT audit_events_type_valid CHECK (
        event_type IN (
            'created',
            'updated',
            'deleted',
            'status_changed',
            'login',
            'exported'
        )
    ),
    CONSTRAINT audit_events_entity_valid CHECK (
        length(btrim(entity_name)) > 0
        AND length(btrim(entity_identifier)) > 0
    )
);

CREATE INDEX customers_status_created_idx
    ON public.customers (status, created_at DESC);

CREATE INDEX customers_lower_email_idx
    ON public.customers (lower(email));

CREATE INDEX addresses_customer_type_idx
    ON public.addresses (customer_id, address_type, is_primary DESC);

CREATE INDEX categories_parent_order_idx
    ON public.categories (parent_category_id, display_order, category_name);

CREATE INDEX products_active_category_idx
    ON public.products (
        product_category_id,
        is_active,
        product_name
    );

CREATE INDEX products_inventory_reorder_idx
    ON public.products (
        inventory_quantity,
        reorder_threshold
    )
    WHERE is_active = TRUE;

CREATE INDEX orders_customer_created_idx
    ON public.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_placed_idx
    ON public.orders (order_status, placed_at DESC);

CREATE INDEX order_items_order_idx
    ON public.order_items (order_id, order_item_id);

CREATE INDEX audit_events_entity_time_idx
    ON public.audit_events (
        entity_name,
        entity_identifier,
        event_timestamp DESC
    );

CREATE VIEW public.active_product_catalog AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    pc.category_label,
    c.category_name,
    p.unit_price,
    p.currency_code,
    p.inventory_quantity,
    p.reorder_threshold,
    p.launched_at
FROM public.products AS p
INNER JOIN public.product_categories AS pc
    ON pc.product_category_id = p.product_category_id
INNER JOIN public.categories AS c
    ON c.category_id = pc.category_id
WHERE p.is_active = TRUE
  AND (
      p.discontinued_at IS NULL
      OR p.discontinued_at >= CURRENT_DATE
  )
  AND c.is_visible = TRUE;

CREATE VIEW public.customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    count(o.order_id) AS order_count,
    coalesce(sum(o.total_amount), 0)::NUMERIC(14, 2) AS lifetime_value,
    max(o.placed_at) AS most_recent_order_at
FROM public.customers AS c
LEFT JOIN public.orders AS o
    ON o.customer_id = c.customer_id
   AND o.order_status <> 'cancelled'
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

GRANT USAGE ON SCHEMA public
    TO migration_app_reader,
       migration_app_writer,
       migration_app_admin;

GRANT SELECT ON
    public.customers,
    public.addresses,
    public.categories,
    public.product_categories,
    public.products,
    public.orders,
    public.order_items,
    public.audit_events,
    public.active_product_catalog,
    public.customer_order_summary
    TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE ON
    public.customers,
    public.addresses,
    public.categories,
    public.product_categories,
    public.products,
    public.orders,
    public.order_items
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    public.audit_events
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON
    public.customers,
    public.addresses,
    public.categories,
    public.product_categories,
    public.products,
    public.orders,
    public.order_items,
    public.audit_events
    TO migration_app_admin;

GRANT SELECT ON
    public.active_product_catalog,
    public.customer_order_summary
    TO migration_app_writer,
       migration_app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
    TO migration_app_writer,
       migration_app_admin;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON public.customers,
       public.addresses,
       public.categories,
       public.product_categories,
       public.products,
       public.orders,
       public.order_items,
       public.audit_events
    FROM migration_app_reader;

REVOKE ALL PRIVILEGES
    ON public.active_product_catalog,
       public.customer_order_summary
    FROM migration_app_reader;

GRANT SELECT ON
    public.active_product_catalog,
    public.customer_order_summary
    TO migration_app_reader;