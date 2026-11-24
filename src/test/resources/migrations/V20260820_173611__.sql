DROP VIEW IF EXISTS analytics_customer_summary;
DROP VIEW IF EXISTS analytics_order_summary;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_record;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS warehouse_location;
DROP TABLE IF EXISTS sales_region;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_owner;
COMMIT;

CREATE USER migration_app_owner WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
COMMIT;

CREATE TABLE sales_region (
    region_id BIGSERIAL PRIMARY KEY,
    region_code VARCHAR(16) NOT NULL UNIQUE,
    region_name VARCHAR(160) NOT NULL,
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_region_code_format CHECK (region_code = upper(region_code)),
    CONSTRAINT sales_region_country_format CHECK (country_code = upper(country_code))
);

CREATE TABLE warehouse_location (
    warehouse_id BIGSERIAL PRIMARY KEY,
    region_id BIGINT NOT NULL REFERENCES sales_region(region_id),
    warehouse_code VARCHAR(32) NOT NULL UNIQUE,
    warehouse_name VARCHAR(180) NOT NULL,
    street_line VARCHAR(240) NOT NULL,
    city_name VARCHAR(120) NOT NULL,
    postal_code VARCHAR(24) NOT NULL,
    capacity_units NUMERIC(18,2) NOT NULL DEFAULT 0,
    available_units NUMERIC(18,2) NOT NULL DEFAULT 0,
    operating_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_available_nonnegative CHECK (available_units >= 0),
    CONSTRAINT warehouse_available_within_capacity CHECK (available_units <= capacity_units)
);

CREATE TABLE customer_account (
    customer_id BIGSERIAL PRIMARY KEY,
    external_customer_key VARCHAR(64) NOT NULL UNIQUE,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    loyalty_score NUMERIC(12,2) NOT NULL DEFAULT 0,
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    CONSTRAINT customer_email_nonempty CHECK (length(trim(email_address)) > 3),
    CONSTRAINT customer_loyalty_nonnegative CHECK (loyalty_score >= 0),
    CONSTRAINT customer_status_valid CHECK (account_status IN ('active', 'suspended', 'closed', 'pending')),
    CONSTRAINT customer_currency_format CHECK (preferred_currency = upper(preferred_currency))
);

CREATE TABLE customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer_account(customer_id),
    address_label VARCHAR(40) NOT NULL,
    recipient_name VARCHAR(200) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city_name VARCHAR(120) NOT NULL,
    state_name VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_country_format CHECK (country_code = upper(country_code)),
    CONSTRAINT customer_address_label_nonempty CHECK (length(trim(address_label)) > 0),
    CONSTRAINT customer_address_unique_label UNIQUE (customer_id, address_label)
);

CREATE TABLE product_catalog (
    product_id BIGSERIAL PRIMARY KEY,
    sku_code VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    product_category VARCHAR(120) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    cost_price NUMERIC(18,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    reorder_level NUMERIC(18,2) NOT NULL DEFAULT 0,
    discontinued_flag BOOLEAN NOT NULL DEFAULT FALSE,
    attributes_text TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT product_reorder_level_nonnegative CHECK (reorder_level >= 0)
);

CREATE TABLE sales_order (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer_account(customer_id),
    billing_address_id BIGINT REFERENCES customer_address(address_id),
    shipping_address_id BIGINT REFERENCES customer_address(address_id),
    region_id BIGINT NOT NULL REFERENCES sales_region(region_id),
    order_number VARCHAR(48) NOT NULL UNIQUE,
    order_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_status_valid CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT sales_order_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT sales_order_currency_format CHECK (currency_code = upper(currency_code))
);

CREATE TABLE order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_order(order_id),
    product_id BIGINT NOT NULL REFERENCES product_catalog(product_id),
    warehouse_id BIGINT REFERENCES warehouse_location(warehouse_id),
    line_number INTEGER NOT NULL,
    quantity NUMERIC(18,3) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    extended_amount NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_line_positive CHECK (line_number > 0),
    CONSTRAINT order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_item_extended_nonnegative CHECK (extended_amount >= 0),
    CONSTRAINT order_item_order_line_unique UNIQUE (order_id, line_number)
);

CREATE TABLE shipment_record (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_order(order_id),
    warehouse_id BIGINT NOT NULL REFERENCES warehouse_location(warehouse_id),
    tracking_number VARCHAR(120) UNIQUE,
    carrier_name VARCHAR(100),
    shipment_status VARCHAR(32) NOT NULL DEFAULT 'queued',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    package_count INTEGER NOT NULL DEFAULT 1,
    shipping_cost NUMERIC(18,2) NOT NULL DEFAULT 0,
    delivery_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('queued', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipment_package_count_positive CHECK (package_count > 0),
    CONSTRAINT shipment_cost_nonnegative CHECK (shipping_cost >= 0)
);

CREATE TABLE payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_order(order_id),
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(80) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(32) NOT NULL DEFAULT 'initiated',
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    provider_message TEXT,
    authorized_at TIMESTAMPTZ,
    captured_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_status_valid CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_amount_positive CHECK (amount > 0),
    CONSTRAINT payment_currency_format CHECK (currency_code = upper(currency_code))
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    event_action VARCHAR(40) NOT NULL,
    actor_name VARCHAR(160) NOT NULL,
    event_payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_application VARCHAR(120) NOT NULL DEFAULT 'migration',
    CONSTRAINT audit_event_action_nonempty CHECK (length(trim(event_action)) > 0),
    CONSTRAINT audit_event_entity_nonempty CHECK (length(trim(entity_name)) > 0)
);
COMMIT;

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, registered_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, is_primary);

CREATE INDEX product_catalog_category_idx
    ON product_catalog (product_category, discontinued_flag);

CREATE INDEX sales_order_customer_date_idx
    ON sales_order (customer_id, created_at DESC);

CREATE INDEX sales_order_region_status_idx
    ON sales_order (region_id, order_status, placed_at);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX shipment_record_status_idx
    ON shipment_record (shipment_status, created_at);

CREATE INDEX payment_transaction_order_idx
    ON payment_transaction (order_id, payment_status);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, occurred_at DESC);
COMMIT;

CREATE VIEW analytics_order_summary AS
SELECT
    so.order_id,
    so.order_number,
    ca.customer_id,
    ca.display_name,
    ca.email_address,
    sr.region_code,
    sr.region_name,
    so.order_status,
    so.currency_code,
    so.subtotal_amount,
    so.discount_amount,
    so.tax_amount,
    so.shipping_amount,
    so.total_amount,
    COUNT(oi.order_item_id) AS item_line_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.extended_amount), 0) AS calculated_item_value,
    CASE
        WHEN so.order_status = 'fulfilled' THEN 'completed'
        WHEN so.order_status = 'cancelled' THEN 'closed'
        WHEN so.placed_at IS NULL THEN 'not_placed'
        WHEN CURRENT_TIMESTAMP - so.placed_at > INTERVAL '30 days' THEN 'aged'
        ELSE 'active'
    END AS lifecycle_bucket,
    CASE
        WHEN so.total_amount = 0 THEN 0::NUMERIC
        ELSE round((so.discount_amount / NULLIF(so.subtotal_amount, 0)) * 100, 2)
    END AS discount_percentage,
    so.placed_at,
    so.fulfilled_at,
    so.created_at
FROM sales_order AS so
JOIN customer_account AS ca
    ON ca.customer_id = so.customer_id
JOIN sales_region AS sr
    ON sr.region_id = so.region_id
LEFT JOIN order_item AS oi
    ON oi.order_id = so.order_id
GROUP BY
    so.order_id,
    so.order_number,
    ca.customer_id,
    ca.display_name,
    ca.email_address,
    sr.region_code,
    sr.region_name,
    so.order_status,
    so.currency_code,
    so.subtotal_amount,
    so.discount_amount,
    so.tax_amount,
    so.shipping_amount,
    so.total_amount,
    so.placed_at,
    so.fulfilled_at,
    so.created_at;

CREATE VIEW analytics_customer_summary AS
SELECT
    ca.customer_id,
    ca.external_customer_key,
    ca.display_name,
    ca.email_address,
    ca.account_status,
    ca.preferred_currency,
    COUNT(DISTINCT so.order_id) AS order_count,
    COUNT(DISTINCT CASE WHEN so.order_status = 'fulfilled' THEN so.order_id END) AS fulfilled_order_count,
    COALESCE(SUM(CASE WHEN so.order_status <> 'cancelled' THEN so.total_amount ELSE 0 END), 0) AS gross_customer_value,
    COALESCE(AVG(CASE WHEN so.order_status <> 'cancelled' THEN so.total_amount END), 0) AS average_order_value,
    MAX(so.placed_at) AS last_order_at,
    CASE
        WHEN COUNT(DISTINCT so.order_id) = 0 THEN 'prospect'
        WHEN MAX(so.placed_at) >= CURRENT_TIMESTAMP - INTERVAL '90 days' THEN 'recent'
        WHEN MAX(so.placed_at) >= CURRENT_TIMESTAMP - INTERVAL '365 days' THEN 'lapsed'
        ELSE 'dormant'
    END AS engagement_segment,
    CASE
        WHEN ca.loyalty_score >= 1000 THEN 'platinum'
        WHEN ca.loyalty_score >= 500 THEN 'gold'
        WHEN ca.loyalty_score >= 100 THEN 'silver'
        ELSE 'standard'
    END AS loyalty_segment,
    ca.registered_at,
    ca.last_seen_at
FROM customer_account AS ca
LEFT JOIN sales_order AS so
    ON so.customer_id = ca.customer_id
GROUP BY
    ca.customer_id,
    ca.external_customer_key,
    ca.display_name,
    ca.email_address,
    ca.account_status,
    ca.preferred_currency,
    ca.loyalty_score,
    ca.registered_at,
    ca.last_seen_at;
COMMIT;

GRANT USAGE ON SCHEMA public TO migration_app_owner;
GRANT USAGE ON SCHEMA public TO migration_app_writer;
GRANT USAGE ON SCHEMA public TO migration_app_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON customer_account TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_address TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_catalog TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales_order TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_record TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transaction TO migration_app_writer;
GRANT INSERT ON audit_event TO migration_app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_writer;

GRANT SELECT ON sales_region TO migration_app_reader;
GRANT SELECT ON warehouse_location TO migration_app_reader;
GRANT SELECT ON customer_account TO migration_app_reader;
GRANT SELECT ON customer_address TO migration_app_reader;
GRANT SELECT ON product_catalog TO migration_app_reader;
GRANT SELECT ON sales_order TO migration_app_reader;
GRANT SELECT ON order_item TO migration_app_reader;
GRANT SELECT ON shipment_record TO migration_app_reader;
GRANT SELECT ON payment_transaction TO migration_app_reader;
GRANT SELECT ON analytics_order_summary TO migration_app_reader;
GRANT SELECT ON analytics_customer_summary TO migration_app_reader;
COMMIT;

REVOKE ALL PRIVILEGES ON audit_event FROM migration_app_reader;
REVOKE ALL PRIVILEGES ON analytics_order_summary FROM migration_app_writer;
REVOKE ALL PRIVILEGES ON analytics_customer_summary FROM migration_app_writer;
REVOKE CREATE ON SCHEMA public FROM migration_app_reader;
REVOKE CREATE ON SCHEMA public FROM migration_app_writer;
GRANT SELECT ON analytics_order_summary TO migration_app_writer;
GRANT SELECT ON analytics_customer_summary TO migration_app_writer;
COMMIT;