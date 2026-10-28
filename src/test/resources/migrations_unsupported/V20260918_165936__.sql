DROP VIEW IF EXISTS reporting_order_summary;
DROP TABLE IF EXISTS order_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE USER migration_owner
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER application_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings
(
    setting_id              bigint PRIMARY KEY,
    setting_key             varchar(150) NOT NULL UNIQUE,
    setting_value           text NOT NULL,
    setting_description     text,
    is_sensitive            boolean NOT NULL DEFAULT false,
    created_at              timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    version_number          integer NOT NULL DEFAULT 1,
    CONSTRAINT application_settings_version_positive
        CHECK (version_number > 0)
);

CREATE TABLE audit_log
(
    audit_id                bigint PRIMARY KEY,
    actor_username          varchar(128),
    action_name             varchar(120) NOT NULL,
    entity_name             varchar(120) NOT NULL,
    entity_identifier       varchar(200),
    event_timestamp         timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier      uuid,
    source_ip_text          varchar(64),
    details                 json,
    success                 boolean NOT NULL DEFAULT true,
    CONSTRAINT audit_log_action_not_blank
        CHECK (length(btrim(action_name)) > 0),
    CONSTRAINT audit_log_entity_not_blank
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE TABLE product_categories
(
    category_id             bigint PRIMARY KEY,
    parent_category_id      bigint,
    category_code           varchar(60) NOT NULL UNIQUE,
    category_name           varchar(180) NOT NULL,
    category_description    text,
    display_order           integer NOT NULL DEFAULT 0,
    is_active               boolean NOT NULL DEFAULT true,
    created_at              timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0),
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES product_categories(category_id)
);

CREATE TABLE customers
(
    customer_id             bigint PRIMARY KEY,
    external_reference      varchar(120) NOT NULL UNIQUE,
    email_address           varchar(320) NOT NULL UNIQUE,
    first_name              varchar(120) NOT NULL,
    last_name               varchar(120) NOT NULL,
    phone_number            varchar(40),
    preferred_locale        varchar(20) NOT NULL DEFAULT 'en-US',
    account_status          varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in       boolean NOT NULL DEFAULT false,
    registered_at           timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at           timestamptz,
    profile_metadata        json,
    CONSTRAINT customers_account_status_valid
        CHECK (account_status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customers_email_not_blank
        CHECK (length(btrim(email_address)) > 3)
);

CREATE TABLE products
(
    product_id              bigint PRIMARY KEY,
    category_id             bigint NOT NULL,
    stock_keeping_unit      varchar(80) NOT NULL UNIQUE,
    product_name            varchar(240) NOT NULL,
    product_description     text,
    unit_price              numeric(14,2) NOT NULL,
    currency_code           char(3) NOT NULL DEFAULT 'USD',
    available_quantity      integer NOT NULL DEFAULT 0,
    reserved_quantity       integer NOT NULL DEFAULT 0,
    reorder_level           integer NOT NULL DEFAULT 0,
    is_active               boolean NOT NULL DEFAULT true,
    attributes              json,
    created_at              timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES product_categories(category_id),
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_available_quantity_valid
        CHECK (available_quantity >= 0),
    CONSTRAINT products_reserved_quantity_valid
        CHECK (reserved_quantity >= 0),
    CONSTRAINT products_reorder_level_valid
        CHECK (reorder_level >= 0),
    CONSTRAINT products_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE orders
(
    order_id                bigint PRIMARY KEY,
    customer_id             bigint NOT NULL,
    order_number            varchar(80) NOT NULL UNIQUE,
    order_status            varchar(30) NOT NULL DEFAULT 'pending',
    payment_status          varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status      varchar(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount         numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount         numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount              numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount         numeric(14,2) NOT NULL DEFAULT 0,
    total_amount            numeric(14,2) NOT NULL DEFAULT 0,
    currency_code           char(3) NOT NULL DEFAULT 'USD',
    customer_note           text,
    internal_note           text,
    placed_at               timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    paid_at                 timestamptz,
    fulfilled_at            timestamptz,
    cancelled_at            timestamptz,
    shipping_address        json,
    billing_address         json,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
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
    CONSTRAINT orders_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_items
(
    order_item_id           bigint PRIMARY KEY,
    order_id                bigint NOT NULL,
    product_id              bigint NOT NULL,
    item_sequence           integer NOT NULL,
    product_name_snapshot   varchar(240) NOT NULL,
    sku_snapshot            varchar(80) NOT NULL,
    quantity                integer NOT NULL,
    unit_price              numeric(14,2) NOT NULL,
    discount_amount         numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount              numeric(14,2) NOT NULL DEFAULT 0,
    line_total              numeric(14,2) NOT NULL,
    item_metadata           json,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CONSTRAINT order_items_sequence_unique
        UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_prices_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE order_events
(
    order_event_id          bigint PRIMARY KEY,
    order_id                bigint NOT NULL,
    event_type              varchar(80) NOT NULL,
    event_status            varchar(40) NOT NULL DEFAULT 'recorded',
    event_message           text,
    event_payload           json,
    occurred_at             timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by             varchar(128),
    CONSTRAINT order_events_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_events_type_not_blank
        CHECK (length(btrim(event_type)) > 0)
);

CREATE INDEX application_settings_updated_at_idx
    ON application_settings (updated_at);

CREATE INDEX audit_log_event_timestamp_idx
    ON audit_log (event_timestamp DESC);

CREATE INDEX audit_log_entity_lookup_idx
    ON audit_log (entity_name, entity_identifier);

CREATE INDEX product_categories_parent_idx
    ON product_categories (parent_category_id);

CREATE INDEX customers_status_idx
    ON customers (account_status);

CREATE INDEX customers_registered_at_idx
    ON customers (registered_at DESC);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active);

CREATE INDEX products_name_search_idx
    ON products (lower(product_name));

CREATE INDEX orders_customer_date_idx
    ON orders (customer_id, placed_at DESC);

CREATE INDEX orders_status_date_idx
    ON orders (order_status, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX order_events_order_date_idx
    ON order_events (order_id, occurred_at DESC);

CREATE VIEW reporting_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.external_reference AS customer_reference,
    c.email_address,
    c.first_name,
    c.last_name,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.currency_code,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    COUNT(oi.order_item_id)::integer AS item_line_count,
    COALESCE(SUM(oi.quantity), 0)::integer AS total_item_quantity,
    COALESCE(
        SUM(
            CASE
                WHEN oi.quantity > 0
                THEN oi.line_total
                ELSE 0
            END
        ),
        0
    ) AS calculated_item_total,
    o.placed_at,
    o.paid_at,
    o.fulfilled_at,
    (
        CASE
            WHEN o.cancelled_at IS NOT NULL THEN 'cancelled'
            WHEN o.fulfilled_at IS NOT NULL THEN 'fulfilled'
            WHEN o.paid_at IS NOT NULL THEN 'paid'
            ELSE 'open'
        END
    ) AS derived_lifecycle_state
FROM orders AS o
JOIN customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.external_reference,
    c.email_address,
    c.first_name,
    c.last_name,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.currency_code,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    o.placed_at,
    o.paid_at,
    o.fulfilled_at,
    o.cancelled_at;

GRANT USAGE ON SCHEMA public
    TO application_user,
    reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON application_settings,
       audit_log,
       product_categories,
       customers,
       products,
       orders,
       order_items,
       order_events
    TO application_user;

GRANT SELECT
    ON customers,
       products,
       orders,
       order_items,
       product_categories,
       reporting_order_summary
    TO reporting_user;

GRANT INSERT
    ON audit_log
    TO reporting_user;

GRANT SELECT
    ON application_settings
    TO reporting_user;

GRANT ALL PRIVILEGES
    ON application_settings,
       audit_log,
       product_categories,
       customers,
       products,
       orders,
       order_items,
       order_events
    TO migration_owner;

GRANT SELECT
    ON reporting_order_summary
    TO migration_owner;

GRANT USAGE, SELECT
    ON ALL SEQUENCES
    IN SCHEMA public
    TO application_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES
    IN SCHEMA public
    TO migration_owner;

REVOKE ALL
    ON reporting_order_summary
    FROM PUBLIC;

REVOKE ALL
    ON application_settings,
       audit_log,
       product_categories,
       customers,
       products,
       orders,
       order_items,
       order_events
    FROM PUBLIC;