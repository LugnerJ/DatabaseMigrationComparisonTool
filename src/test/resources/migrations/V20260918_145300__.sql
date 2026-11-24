DROP INDEX IF EXISTS idx_order_items_product_id;
DROP INDEX IF EXISTS idx_order_items_order_id;
DROP INDEX IF EXISTS idx_orders_customer_status;
DROP INDEX IF EXISTS idx_orders_tenant_created_at;
DROP INDEX IF EXISTS idx_products_tenant_category;
DROP INDEX IF EXISTS idx_products_sku;
DROP INDEX IF EXISTS idx_customers_tenant_email;
DROP INDEX IF EXISTS idx_customers_tenant_id;
DROP INDEX IF EXISTS idx_app_users_tenant_id;
DROP INDEX IF EXISTS idx_audit_events_tenant_created_at;
DROP INDEX IF EXISTS idx_inventory_product_id;
DROP INDEX IF EXISTS idx_inventory_tenant_id;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS tenants;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    INHERIT
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE application_reader
    NOLOGIN
    INHERIT
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE;

CREATE ROLE application_writer
    NOLOGIN
    INHERIT
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE;

CREATE ROLE reporting_reader
    NOLOGIN
    INHERIT
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE;

CREATE TABLE tenants (
    tenant_id bigserial PRIMARY KEY,
    tenant_code varchar(64) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    billing_email varchar(320) NOT NULL,
    status varchar(32) NOT NULL DEFAULT 'active',
    timezone_name varchar(100) NOT NULL DEFAULT 'UTC',
    metadata_text text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenants_status_valid
        CHECK (status IN ('active', 'suspended', 'archived')),
    CONSTRAINT tenants_code_not_blank
        CHECK (length(btrim(tenant_code)) > 0),
    CONSTRAINT tenants_name_not_blank
        CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE app_users (
    user_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL,
    external_user_key varchar(160) NOT NULL,
    email varchar(320) NOT NULL,
    full_name varchar(240) NOT NULL,
    role_name varchar(64) NOT NULL DEFAULT 'member',
    account_status varchar(32) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id),
    CONSTRAINT app_users_external_key_unique
        UNIQUE (tenant_id, external_user_key),
    CONSTRAINT app_users_email_unique
        UNIQUE (tenant_id, email),
    CONSTRAINT app_users_role_valid
        CHECK (role_name IN ('owner', 'administrator', 'manager', 'member', 'viewer')),
    CONSTRAINT app_users_status_valid
        CHECK (account_status IN ('active', 'invited', 'disabled'))
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL,
    customer_number varchar(80) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    company_name varchar(240),
    phone_number varchar(80),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id),
    CONSTRAINT customers_number_unique
        UNIQUE (tenant_id, customer_number),
    CONSTRAINT customers_email_unique
        UNIQUE (tenant_id, email),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customers_currency_valid
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL,
    sku varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    category_name varchar(160),
    description_text text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    available_quantity numeric(14,3) NOT NULL DEFAULT 0,
    product_status varchar(32) NOT NULL DEFAULT 'active',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id),
    CONSTRAINT products_sku_unique
        UNIQUE (tenant_id, sku),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_quantity_nonnegative
        CHECK (available_quantity >= 0),
    CONSTRAINT products_status_valid
        CHECK (product_status IN ('active', 'inactive', 'discontinued'))
);

CREATE TABLE inventory (
    inventory_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL,
    product_id bigint NOT NULL,
    warehouse_code varchar(80) NOT NULL,
    quantity_on_hand numeric(14,3) NOT NULL DEFAULT 0,
    quantity_reserved numeric(14,3) NOT NULL DEFAULT 0,
    reorder_level numeric(14,3) NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id),
    CONSTRAINT inventory_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT inventory_location_unique
        UNIQUE (tenant_id, product_id, warehouse_code),
    CONSTRAINT inventory_on_hand_nonnegative
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_reserved_nonnegative
        CHECK (quantity_reserved >= 0),
    CONSTRAINT inventory_reserved_within_stock
        CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_reorder_nonnegative
        CHECK (reorder_level >= 0)
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(100) NOT NULL,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_status varchar(32) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    CONSTRAINT orders_number_unique
        UNIQUE (tenant_id, order_number),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded')),
    CONSTRAINT orders_fulfillment_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'processing', 'shipped', 'delivered')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount - discount_amount)
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_total_consistent
        CHECK (line_total = (quantity * unit_price) + tax_amount - discount_amount)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    tenant_id bigint,
    actor_user_id bigint,
    event_type varchar(120) NOT NULL,
    entity_type varchar(120) NOT NULL,
    entity_identifier varchar(200),
    event_description text NOT NULL,
    source_ip_text varchar(80),
    correlation_key varchar(160),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_tenant_fk
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES app_users (user_id),
    CONSTRAINT audit_events_type_not_blank
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_not_blank
        CHECK (length(btrim(entity_type)) > 0)
);

CREATE INDEX idx_app_users_tenant_id
    ON app_users (tenant_id);

CREATE INDEX idx_customers_tenant_id
    ON customers (tenant_id);

CREATE INDEX idx_customers_tenant_email
    ON customers (tenant_id, email);

CREATE INDEX idx_products_sku
    ON products (sku);

CREATE INDEX idx_products_tenant_category
    ON products (tenant_id, category_name);

CREATE INDEX idx_inventory_tenant_id
    ON inventory (tenant_id);

CREATE INDEX idx_inventory_product_id
    ON inventory (product_id);

CREATE INDEX idx_orders_tenant_created_at
    ON orders (tenant_id, created_at DESC);

CREATE INDEX idx_orders_customer_status
    ON orders (customer_id, order_status);

CREATE INDEX idx_order_items_order_id
    ON order_items (order_id);

CREATE INDEX idx_order_items_product_id
    ON order_items (product_id);

CREATE INDEX idx_audit_events_tenant_created_at
    ON audit_events (tenant_id, created_at DESC);

GRANT USAGE ON SCHEMA public
    TO application_reader,
       application_writer,
       reporting_reader;

GRANT SELECT
    ON tenants,
       app_users,
       customers,
       products,
       inventory,
       orders,
       order_items,
       audit_events
    TO application_reader;

GRANT SELECT,
      INSERT,
      UPDATE
    ON tenants,
       app_users,
       customers,
       products,
       inventory,
       orders,
       order_items,
       audit_events
    TO application_writer;

GRANT DELETE
    ON app_users,
       customers,
       order_items
    TO application_writer;

GRANT SELECT
    ON tenants,
       customers,
       products,
       inventory,
       orders,
       order_items,
       audit_events
    TO reporting_reader;

GRANT SELECT
    ON app_users
    TO reporting_reader;

GRANT USAGE,
      SELECT
    ON ALL SEQUENCES
    IN SCHEMA public
    TO application_writer;

GRANT SELECT
    ON ALL SEQUENCES
    IN SCHEMA public
    TO application_reader,
       reporting_reader;

GRANT application_reader
    TO application_writer;

GRANT application_reader
    TO reporting_reader;

GRANT SELECT (
    tenant_id,
    tenant_code,
    display_name,
    status,
    created_at
)
ON tenants
TO reporting_reader;

GRANT SELECT (
    order_id,
    tenant_id,
    customer_id,
    order_number,
    order_status,
    payment_status,
    fulfillment_status,
    currency_code,
    subtotal_amount,
    tax_amount,
    discount_amount,
    total_amount,
    placed_at,
    created_at
)
ON orders
TO reporting_reader;