DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;

DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_migration_user;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_migration_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_owner TO app_migration_user;
GRANT app_readwrite TO app_service;
GRANT app_readonly TO app_reporting_user;

CREATE TABLE warehouses (
    warehouse_id uuid PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    description text,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    capacity_units bigint NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE inventory (
    inventory_id uuid PRIMARY KEY,
    warehouse_id uuid NOT NULL,
    sku varchar(80) NOT NULL,
    quantity_on_hand numeric(18,3) NOT NULL DEFAULT 0,
    quantity_reserved numeric(18,3) NOT NULL DEFAULT 0,
    reorder_level numeric(18,3) NOT NULL DEFAULT 0,
    reorder_quantity numeric(18,3) NOT NULL DEFAULT 0,
    unit_cost numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    last_counted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT inventory_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT inventory_unique_sku_per_warehouse
        UNIQUE (warehouse_id, sku),
    CONSTRAINT inventory_quantities_nonnegative
        CHECK (
            quantity_on_hand >= 0
            AND quantity_reserved >= 0
            AND reorder_level >= 0
            AND reorder_quantity >= 0
            AND unit_cost >= 0
        ),
    CONSTRAINT inventory_reserved_not_above_stock
        CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE customers (
    customer_id uuid PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_login_at timestamptz,
    profile jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospective')),
    CONSTRAINT customers_email_format
        CHECK (position('@' in email) > 1)
);

CREATE TABLE addresses (
    address_id uuid PRIMARY KEY,
    customer_id uuid NOT NULL,
    address_type varchar(24) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE products (
    product_id uuid PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    product_description text,
    product_status varchar(24) NOT NULL DEFAULT 'draft',
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_category varchar(50),
    weight_grams numeric(12,3),
    dimensions jsonb NOT NULL DEFAULT '{}'::jsonb,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    published_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_status_valid
        CHECK (product_status IN ('draft', 'active', 'archived', 'discontinued')),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_weight_nonnegative
        CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE tags (
    tag_id uuid PRIMARY KEY,
    tag_name varchar(80) NOT NULL UNIQUE,
    tag_description text,
    tag_color varchar(16),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT tags_name_not_blank
        CHECK (length(btrim(tag_name)) > 0)
);

CREATE TABLE product_tags (
    product_id uuid NOT NULL,
    tag_id uuid NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    assigned_by uuid,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES tags (tag_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id uuid PRIMARY KEY,
    customer_id uuid NOT NULL,
    billing_address_id uuid,
    shipping_address_id uuid,
    order_number varchar(40) NOT NULL UNIQUE,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    payment_status varchar(24) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(24) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    customer_note text,
    internal_note text,
    placed_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled', 'refunded')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'partially_refunded', 'refunded', 'failed')),
    CONSTRAINT orders_fulfillment_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_matches_components
        CHECK (
            total_amount =
            subtotal_amount
            - discount_amount
            + tax_amount
            + shipping_amount
        )
);

CREATE TABLE order_items (
    order_item_id uuid PRIMARY KEY,
    order_id uuid NOT NULL,
    product_id uuid NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(200) NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    fulfillment_quantity numeric(18,3) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantities_valid
        CHECK (quantity > 0 AND fulfillment_quantity >= 0 AND fulfillment_quantity <= quantity),
    CONSTRAINT order_items_amounts_valid
        CHECK (unit_price >= 0 AND discount_amount >= 0 AND tax_amount >= 0 AND line_total >= 0)
);

CREATE TABLE audit_events (
    audit_event_id uuid PRIMARY KEY,
    event_time timestamptz NOT NULL DEFAULT now(),
    actor_role varchar(128) NOT NULL,
    actor_identifier varchar(320),
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id uuid,
    request_id varchar(128),
    source_ip text,
    previous_values jsonb,
    new_values jsonb,
    event_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT audit_events_event_type_not_blank
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_type_not_blank
        CHECK (length(btrim(entity_type)) > 0)
);

REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE inventory FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE addresses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE tags FROM PUBLIC;
REVOKE ALL ON TABLE product_tags FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE warehouses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE inventory TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE tags TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_tags TO app_owner;
GRANT ALL PRIVILEGES ON TABLE orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tags TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_tags TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_events TO app_readwrite;

GRANT SELECT ON TABLE warehouses TO app_readonly;
GRANT SELECT ON TABLE inventory TO app_readonly;
GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE addresses TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE tags TO app_readonly;
GRANT SELECT ON TABLE product_tags TO app_readonly;
GRANT SELECT ON TABLE orders TO app_readonly;
GRANT SELECT ON TABLE order_items TO app_readonly;
GRANT SELECT ON TABLE audit_events TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_tags TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_service;
GRANT SELECT ON TABLE warehouses TO app_service;
GRANT SELECT ON TABLE inventory TO app_service;
GRANT SELECT ON TABLE tags TO app_service;

GRANT SELECT ON TABLE orders TO app_reporting_user;
GRANT SELECT ON TABLE order_items TO app_reporting_user;
GRANT SELECT ON TABLE customers TO app_reporting_user;
GRANT SELECT ON TABLE products TO app_reporting_user;
GRANT SELECT ON TABLE inventory TO app_reporting_user;
GRANT SELECT ON TABLE warehouses TO app_reporting_user;
GRANT SELECT ON TABLE audit_events TO app_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tags TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_tags TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_events TO app_migration_user;