DROP VIEW IF EXISTS analytics_customer_summary;
DROP VIEW IF EXISTS analytics_order_summary;
DROP VIEW IF EXISTS analytics_product_performance;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_record;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS application_setting;

DROP ROLE IF EXISTS migration_reporting_user;
DROP ROLE IF EXISTS migration_application_user;
DROP ROLE IF EXISTS migration_readonly_group;

CREATE ROLE migration_readonly_group NOLOGIN;
CREATE ROLE migration_application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

GRANT migration_readonly_group TO migration_application_user;
GRANT USAGE ON SCHEMA public TO migration_readonly_group;
GRANT USAGE ON SCHEMA public TO migration_application_user;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;

CREATE TABLE application_setting (
    setting_key varchar(150) PRIMARY KEY,
    setting_value text NOT NULL,
    setting_description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE customer_account (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    phone_number varchar(40),
    account_status varchar(30) NOT NULL DEFAULT 'active'
        CHECK (account_status IN ('active', 'suspended', 'closed', 'pending')),
    marketing_consent boolean NOT NULL DEFAULT false,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    registered_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    last_activity_at timestamptz,
    profile_metadata json,
    CONSTRAINT customer_email_lowercase
        CHECK (email_address = lower(email_address))
);

CREATE TABLE product_catalog (
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL
        CHECK (unit_price >= 0),
    tax_rate numeric(7,4) NOT NULL DEFAULT 0
        CHECK (tax_rate >= 0 AND tax_rate <= 1),
    available_quantity integer NOT NULL DEFAULT 0
        CHECK (available_quantity >= 0),
    reorder_threshold integer NOT NULL DEFAULT 0
        CHECK (reorder_threshold >= 0),
    is_active boolean NOT NULL DEFAULT true,
    launched_at date,
    discontinued_at date,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT product_lifecycle_dates
        CHECK (discontinued_at IS NULL OR launched_at IS NULL OR discontinued_at >= launched_at)
);

CREATE TABLE sales_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer_account(customer_id),
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'created'
        CHECK (order_status IN ('created', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    billing_country char(2) NOT NULL,
    shipping_country char(2) NOT NULL,
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0
        CHECK (subtotal_amount >= 0),
    discount_amount numeric(14,2) NOT NULL DEFAULT 0
        CHECK (discount_amount >= 0),
    tax_amount numeric(14,2) NOT NULL DEFAULT 0
        CHECK (tax_amount >= 0),
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0
        CHECK (shipping_amount >= 0),
    total_amount numeric(14,2) NOT NULL DEFAULT 0
        CHECK (total_amount >= 0),
    placed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    confirmed_at timestamptz,
    completed_at timestamptz,
    cancelled_at timestamptz,
    internal_notes text,
    CONSTRAINT sales_order_total_consistency
        CHECK (total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount)
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES sales_order(order_id),
    product_id bigint NOT NULL
        REFERENCES product_catalog(product_id),
    quantity integer NOT NULL
        CHECK (quantity > 0),
    unit_price numeric(14,2) NOT NULL
        CHECK (unit_price >= 0),
    tax_amount numeric(14,2) NOT NULL DEFAULT 0
        CHECK (tax_amount >= 0),
    discount_amount numeric(14,2) NOT NULL DEFAULT 0
        CHECK (discount_amount >= 0),
    line_total numeric(14,2) NOT NULL
        CHECK (line_total >= 0),
    item_description text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT order_item_unique_product
        UNIQUE (order_id, product_id),
    CONSTRAINT order_item_amount_consistency
        CHECK (line_total = quantity * unit_price - discount_amount + tax_amount)
);

CREATE TABLE shipment_record (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES sales_order(order_id),
    carrier_name varchar(100),
    tracking_number varchar(180),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending'
        CHECK (shipment_status IN ('pending', 'packed', 'in_transit', 'delivered', 'returned')),
    shipped_at timestamptz,
    delivered_at timestamptz,
    delivery_address text NOT NULL,
    delivery_city varchar(120) NOT NULL,
    delivery_region varchar(120),
    delivery_postal_code varchar(30) NOT NULL,
    delivery_country char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT shipment_delivery_sequence
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES sales_order(order_id),
    provider_name varchar(100) NOT NULL,
    provider_transaction_reference varchar(180) NOT NULL UNIQUE,
    payment_status varchar(30) NOT NULL
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    payment_method varchar(40) NOT NULL,
    amount numeric(14,2) NOT NULL
        CHECK (amount > 0),
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    failure_reason text,
    provider_response json,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180) NOT NULL,
    event_action varchar(60) NOT NULL,
    actor_identifier varchar(180),
    event_timestamp timestamptz NOT NULL DEFAULT clock_timestamp(),
    source_ip_address varchar(64),
    event_payload json,
    event_summary text NOT NULL
);

CREATE INDEX customer_account_status_activity_idx
    ON customer_account (account_status, last_activity_at DESC);

CREATE INDEX product_catalog_category_active_idx
    ON product_catalog (category_name, is_active, product_name);

CREATE INDEX sales_order_customer_placed_idx
    ON sales_order (customer_id, placed_at DESC);

CREATE INDEX sales_order_status_placed_idx
    ON sales_order (order_status, placed_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, created_at DESC);

CREATE INDEX shipment_record_status_idx
    ON shipment_record (shipment_status, created_at DESC);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, payment_status, processed_at DESC);

CREATE INDEX audit_event_entity_time_idx
    ON audit_event (entity_name, entity_identifier, event_timestamp DESC);

CREATE VIEW analytics_customer_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email_address,
    c.display_name,
    c.account_status,
    c.registered_at,
    count(DISTINCT o.order_id) AS order_count,
    count(DISTINCT CASE WHEN o.order_status = 'completed' THEN o.order_id END) AS completed_order_count,
    coalesce(sum(CASE WHEN o.order_status <> 'cancelled' THEN o.total_amount ELSE 0 END), 0)::numeric(18,2) AS gross_order_value,
    coalesce(avg(CASE WHEN o.order_status <> 'cancelled' THEN o.total_amount END), 0)::numeric(18,2) AS average_order_value,
    max(o.placed_at) AS most_recent_order_at,
    string_agg(DISTINCT o.shipping_country, ', ' ORDER BY o.shipping_country) AS shipping_countries
FROM customer_account AS c
LEFT JOIN sales_order AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.email_address,
    c.display_name,
    c.account_status,
    c.registered_at;

CREATE VIEW analytics_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.order_status,
    o.placed_at,
    c.customer_id,
    c.display_name AS customer_name,
    c.email_address,
    count(oi.order_item_id) AS distinct_line_count,
    coalesce(sum(oi.quantity), 0) AS total_units,
    coalesce(sum(oi.line_total), 0)::numeric(18,2) AS calculated_item_total,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    coalesce(sh.shipment_status, 'not_created') AS shipment_status,
    coalesce(pt.payment_status, 'not_created') AS payment_status,
    CASE
        WHEN o.order_status = 'cancelled' THEN 'cancelled'
        WHEN pt.payment_status = 'captured' AND sh.shipment_status = 'delivered' THEN 'fulfilled'
        WHEN pt.payment_status = 'captured' AND sh.shipment_status IN ('packed', 'in_transit') THEN 'shipping'
        WHEN pt.payment_status = 'authorized' THEN 'payment_authorized'
        WHEN pt.payment_status = 'failed' THEN 'payment_attention_required'
        ELSE 'in_progress'
    END AS operational_state
FROM sales_order AS o
JOIN customer_account AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_item AS oi
    ON oi.order_id = o.order_id
LEFT JOIN LATERAL (
    SELECT s.shipment_status
    FROM shipment_record AS s
    WHERE s.order_id = o.order_id
    ORDER BY s.created_at DESC, s.shipment_id DESC
    LIMIT 1
) AS sh
    ON true
LEFT JOIN LATERAL (
    SELECT p.payment_status
    FROM payment_transaction AS p
    WHERE p.order_id = o.order_id
    ORDER BY p.created_at DESC, p.payment_id DESC
    LIMIT 1
) AS pt
    ON true
GROUP BY
    o.order_id,
    o.order_number,
    o.order_status,
    o.placed_at,
    c.customer_id,
    c.display_name,
    c.email_address,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    sh.shipment_status,
    pt.payment_status;

CREATE VIEW analytics_product_performance AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.is_active,
    p.available_quantity,
    p.reorder_threshold,
    coalesce(sum(oi.quantity), 0) AS units_ordered,
    count(DISTINCT oi.order_id) AS order_count,
    coalesce(sum(oi.line_total), 0)::numeric(18,2) AS recognized_revenue,
    coalesce(avg(oi.unit_price), 0)::numeric(18,2) AS average_selling_price,
    CASE
        WHEN p.available_quantity <= p.reorder_threshold THEN true
        ELSE false
    END AS requires_restock,
    CASE
        WHEN p.is_active = false THEN 'inactive'
        WHEN p.available_quantity = 0 THEN 'out_of_stock'
        WHEN p.available_quantity <= p.reorder_threshold THEN 'low_stock'
        ELSE 'available'
    END AS inventory_state
FROM product_catalog AS p
LEFT JOIN order_item AS oi
    ON oi.product_id = p.product_id
LEFT JOIN sales_order AS o
    ON o.order_id = oi.order_id
   AND o.order_status <> 'cancelled'
GROUP BY
    p.product_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.is_active,
    p.available_quantity,
    p.reorder_threshold;

REVOKE ALL ON TABLE application_setting FROM PUBLIC;
REVOKE ALL ON TABLE customer_account FROM PUBLIC;
REVOKE ALL ON TABLE product_catalog FROM PUBLIC;
REVOKE ALL ON TABLE sales_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE shipment_record FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT SELECT ON TABLE customer_account TO migration_readonly_group;
GRANT SELECT ON TABLE product_catalog TO migration_readonly_group;
GRANT SELECT ON TABLE sales_order TO migration_readonly_group;
GRANT SELECT ON TABLE order_item TO migration_readonly_group;
GRANT SELECT ON TABLE shipment_record TO migration_readonly_group;
GRANT SELECT ON TABLE payment_transaction TO migration_readonly_group;
GRANT SELECT ON TABLE audit_event TO migration_readonly_group;

GRANT SELECT, INSERT, UPDATE ON TABLE customer_account TO migration_application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE product_catalog TO migration_application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE sales_order TO migration_application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO migration_application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_record TO migration_application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transaction TO migration_application_user;
GRANT SELECT, INSERT ON TABLE audit_event TO migration_application_user;

GRANT SELECT ON TABLE analytics_customer_summary TO migration_reporting_user;
GRANT SELECT ON TABLE analytics_order_summary TO migration_reporting_user;
GRANT SELECT ON TABLE analytics_product_performance TO migration_reporting_user;
GRANT SELECT ON TABLE analytics_customer_summary TO migration_readonly_group;
GRANT SELECT ON TABLE analytics_order_summary TO migration_readonly_group;
GRANT SELECT ON TABLE analytics_product_performance TO migration_readonly_group;

GRANT SELECT ON TABLE application_setting TO migration_application_user;
GRANT UPDATE (setting_value, updated_at) ON TABLE application_setting TO migration_application_user;