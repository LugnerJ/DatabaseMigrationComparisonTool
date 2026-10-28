CREATE SCHEMA IF NOT EXISTS migration_lab;

DROP VIEW IF EXISTS migration_lab.customer_revenue_summary;
DROP VIEW IF EXISTS migration_lab.order_fulfillment_summary;

DROP TABLE IF EXISTS migration_lab.audit_events;
DROP TABLE IF EXISTS migration_lab.payment_transactions;
DROP TABLE IF EXISTS migration_lab.shipment_items;
DROP TABLE IF EXISTS migration_lab.shipments;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.customers;

DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_admin;

CREATE ROLE migration_app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE migration_lab.customers
(
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    risk_score numeric(7,4) NOT NULL DEFAULT 0.0000,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_points_nonnegative
        CHECK (loyalty_points >= 0),
    CONSTRAINT customers_risk_score_valid
        CHECK (risk_score >= 0 AND risk_score <= 100)
);

CREATE TABLE migration_lab.products
(
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0.00000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_inventory_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_valid
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE migration_lab.orders
(
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_status varchar(32) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamptz,
    notes text,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab.customers (customer_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded')),
    CONSTRAINT orders_fulfillment_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (
            total_amount =
            ROUND(subtotal_amount - discount_amount + tax_amount + shipping_amount, 2)
        )
);

CREATE TABLE migration_lab.order_items
(
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_sequence integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_lab.products (product_id),
    CONSTRAINT order_items_unique_sequence
        UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_prices_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT order_items_total_consistent
        CHECK (
            line_total =
            ROUND((quantity * unit_price) - discount_amount + tax_amount, 2)
        )
);

CREATE TABLE migration_lab.shipments
(
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(32) NOT NULL DEFAULT 'ready',
    shipping_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('ready', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_order
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE migration_lab.shipment_items
(
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    packed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES migration_lab.shipments (shipment_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES migration_lab.order_items (order_item_id),
    CONSTRAINT shipment_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE migration_lab.payment_transactions
(
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(140) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    transaction_type varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL,
    amount numeric(16,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id),
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('created', 'approved', 'declined', 'failed')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount >= 0)
);

CREATE TABLE migration_lab.audit_events
(
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    event_name varchar(120) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_address varchar(64),
    correlation_identifier uuid,
    CONSTRAINT audit_events_entity_identifier_valid
        CHECK (length(trim(entity_identifier)) > 0),
    CONSTRAINT audit_events_event_name_valid
        CHECK (length(trim(event_name)) > 0)
);

CREATE INDEX customers_status_registered_idx
    ON migration_lab.customers (account_status, registered_at DESC);

CREATE INDEX products_category_active_idx
    ON migration_lab.products (category_name, is_active, product_name);

CREATE INDEX orders_customer_placed_idx
    ON migration_lab.orders (customer_id, placed_at DESC);

CREATE INDEX orders_status_payment_idx
    ON migration_lab.orders (order_status, payment_status);

CREATE INDEX order_items_product_idx
    ON migration_lab.order_items (product_id);

CREATE INDEX shipments_order_status_idx
    ON migration_lab.shipments (order_id, shipment_status);

CREATE INDEX payment_transactions_order_processed_idx
    ON migration_lab.payment_transactions (order_id, processed_at DESC);

CREATE INDEX audit_events_entity_time_idx
    ON migration_lab.audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE INDEX products_attributes_gin_idx
    ON migration_lab.products USING gin (attributes);

CREATE INDEX customers_profile_data_gin_idx
    ON migration_lab.customers USING gin (profile_data);

CREATE VIEW migration_lab.customer_revenue_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    COUNT(o.order_id)::bigint AS total_orders,
    COUNT(o.order_id) FILTER (WHERE o.order_status = 'completed')::bigint
        AS completed_orders,
    COALESCE(
        SUM(o.total_amount) FILTER (
            WHERE o.order_status IN ('confirmed', 'completed')
        ),
        0.00
    )::numeric(16,2) AS gross_revenue,
    COALESCE(
        SUM(o.discount_amount) FILTER (
            WHERE o.order_status IN ('confirmed', 'completed')
        ),
        0.00
    )::numeric(16,2) AS total_discounts,
    COALESCE(
        AVG(o.total_amount) FILTER (
            WHERE o.order_status IN ('confirmed', 'completed')
        ),
        0.00
    )::numeric(16,2) AS average_order_value,
    MAX(o.placed_at) AS most_recent_order_at,
    CASE
        WHEN COUNT(o.order_id) = 0 THEN 'new'
        WHEN COALESCE(SUM(o.total_amount), 0) >= 10000 THEN 'platinum'
        WHEN COALESCE(SUM(o.total_amount), 0) >= 5000 THEN 'gold'
        WHEN COALESCE(SUM(o.total_amount), 0) >= 1000 THEN 'silver'
        ELSE 'standard'
    END AS customer_segment
FROM migration_lab.customers AS c
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW migration_lab.order_fulfillment_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    COUNT(DISTINCT oi.order_item_id)::bigint AS distinct_line_count,
    COALESCE(SUM(oi.quantity), 0)::bigint AS ordered_unit_count,
    COALESCE(SUM(si.quantity), 0)::bigint AS shipped_unit_count,
    COALESCE(SUM(oi.quantity), 0) - COALESCE(SUM(si.quantity), 0)::bigint
        AS remaining_unit_count,
    COUNT(DISTINCT s.shipment_id)::bigint AS shipment_count,
    MAX(s.shipped_at) AS last_shipped_at,
    MAX(s.delivered_at) AS last_delivered_at,
    CASE
        WHEN o.order_status = 'cancelled' THEN 'cancelled'
        WHEN COALESCE(SUM(oi.quantity), 0) = 0 THEN 'empty'
        WHEN COALESCE(SUM(si.quantity), 0) >= COALESCE(SUM(oi.quantity), 0)
            THEN 'fully_shipped'
        WHEN COALESCE(SUM(si.quantity), 0) > 0 THEN 'partially_shipped'
        ELSE 'awaiting_shipment'
    END AS calculated_fulfillment_state
FROM migration_lab.orders AS o
LEFT JOIN migration_lab.order_items AS oi
    ON oi.order_id = o.order_id
LEFT JOIN migration_lab.shipment_items AS si
    ON si.order_item_id = oi.order_item_id
LEFT JOIN migration_lab.shipments AS s
    ON s.shipment_id = si.shipment_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    o.order_status,
    o.payment_status,
    o.fulfillment_status,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount;

GRANT USAGE ON SCHEMA migration_lab
    TO migration_app_reader, migration_app_writer, migration_app_admin;

GRANT SELECT
    ON migration_lab.customers,
       migration_lab.products,
       migration_lab.orders,
       migration_lab.order_items,
       migration_lab.shipments,
       migration_lab.shipment_items,
       migration_lab.payment_transactions,
       migration_lab.audit_events,
       migration_lab.customer_revenue_summary,
       migration_lab.order_fulfillment_summary
    TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE
    ON migration_lab.customers,
       migration_lab.products,
       migration_lab.orders,
       migration_lab.order_items,
       migration_lab.shipments,
       migration_lab.shipment_items,
       migration_lab.payment_transactions,
       migration_lab.audit_events
    TO migration_app_writer;

GRANT SELECT
    ON migration_lab.customer_revenue_summary,
       migration_lab.order_fulfillment_summary
    TO migration_app_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA migration_lab
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_lab.customers,
       migration_lab.products,
       migration_lab.orders,
       migration_lab.order_items,
       migration_lab.shipments,
       migration_lab.shipment_items,
       migration_lab.payment_transactions,
       migration_lab.audit_events
    TO migration_app_admin;

GRANT SELECT
    ON migration_lab.customer_revenue_summary,
       migration_lab.order_fulfillment_summary
    TO migration_app_admin;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA migration_lab
    TO migration_app_admin;

REVOKE CREATE ON SCHEMA migration_lab
    FROM PUBLIC;

REVOKE ALL ON migration_lab.audit_events
    FROM migration_app_reader;

REVOKE DELETE ON migration_lab.customers,
                  migration_lab.products,
                  migration_lab.orders,
                  migration_lab.order_items,
                  migration_lab.shipments,
                  migration_lab.shipment_items,
                  migration_lab.payment_transactions,
                  migration_lab.audit_events
    FROM migration_app_writer;