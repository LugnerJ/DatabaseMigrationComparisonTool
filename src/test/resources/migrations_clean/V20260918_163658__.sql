DROP VIEW IF EXISTS order_audit;
DROP TABLE IF EXISTS order_audit;
DROP VIEW IF EXISTS payment_transactions;
DROP TABLE IF EXISTS payment_transactions;
DROP VIEW IF EXISTS shipment_events;
DROP TABLE IF EXISTS shipment_events;
DROP VIEW IF EXISTS purchase_order_items;
DROP TABLE IF EXISTS purchase_order_items;
DROP VIEW IF EXISTS purchase_orders;
DROP TABLE IF EXISTS purchase_orders;
DROP VIEW IF EXISTS products;
DROP TABLE IF EXISTS products;
DROP VIEW IF EXISTS customers;
DROP TABLE IF EXISTS customers;
DROP VIEW IF EXISTS warehouses;
DROP TABLE IF EXISTS warehouses;
DROP VIEW IF EXISTS application_settings;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS app_api_user;
DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_api_role;
DROP ROLE IF EXISTS app_reporting_role;

CREATE ROLE app_api_role NOLOGIN;
CREATE ROLE app_reporting_role NOLOGIN;
CREATE ROLE app_api_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id bigint PRIMARY KEY,
    setting_key varchar(150) NOT NULL UNIQUE,
    setting_value text,
    value_type varchar(30) NOT NULL DEFAULT 'text',
    is_sensitive boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT application_settings_value_type_chk
        CHECK (value_type IN ('text', 'integer', 'numeric', 'boolean', 'json')),
    CONSTRAINT application_settings_key_chk
        CHECK (length(btrim(setting_key)) >= 2)
);

CREATE TABLE warehouses (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    opened_at date,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT warehouses_capacity_chk
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_country_chk
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    preferred_language varchar(12) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    billing_address json,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_login_at timestamptz,
    CONSTRAINT customers_status_chk
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_email_chk
        CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_name_chk
        CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(220) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(6,3) NOT NULL DEFAULT 0,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    warehouse_id bigint NOT NULL REFERENCES warehouses (warehouse_id),
    is_discontinued boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_price_chk
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_chk
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_chk
        CHECK (quantity_on_hand >= 0 AND reorder_level >= 0),
    CONSTRAINT products_currency_chk
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE purchase_orders (
    order_id bigint PRIMARY KEY,
    order_number varchar(60) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customers (customer_id),
    warehouse_id bigint NOT NULL REFERENCES warehouses (warehouse_id),
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    shipping_address json NOT NULL,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT purchase_orders_status_chk
        CHECK (order_status IN ('pending', 'confirmed', 'paid', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT purchase_orders_amounts_chk
        CHECK (
            subtotal >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT purchase_orders_currency_chk
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT purchase_orders_dates_chk
        CHECK (
            fulfilled_at IS NULL
            OR placed_at IS NULL
            OR fulfilled_at >= placed_at
        )
);

CREATE TABLE purchase_order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES purchase_orders (order_id),
    product_id bigint NOT NULL REFERENCES products (product_id),
    item_sequence integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT purchase_order_items_order_sequence_uq
        UNIQUE (order_id, item_sequence),
    CONSTRAINT purchase_order_items_quantity_chk
        CHECK (quantity > 0),
    CONSTRAINT purchase_order_items_amounts_chk
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE shipment_events (
    shipment_event_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES purchase_orders (order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouses (warehouse_id),
    event_type varchar(40) NOT NULL,
    tracking_number varchar(120),
    carrier_name varchar(120),
    event_message text,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    recorded_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipment_events_type_chk
        CHECK (event_type IN ('packed', 'dispatched', 'in_transit', 'out_for_delivery', 'delivered', 'returned', 'exception'))
);

CREATE TABLE payment_transactions (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES purchase_orders (order_id),
    payment_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(40) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'initiated',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    initiated_at timestamptz NOT NULL DEFAULT now(),
    completed_at timestamptz,
    failure_reason text,
    CONSTRAINT payment_transactions_status_chk
        CHECK (transaction_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_transactions_method_chk
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash', 'invoice')),
    CONSTRAINT payment_transactions_amount_chk
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_chk
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_audit (
    audit_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES purchase_orders (order_id),
    customer_id bigint REFERENCES customers (customer_id),
    action_name varchar(80) NOT NULL,
    previous_status varchar(30),
    new_status varchar(30),
    changed_by varchar(160) NOT NULL,
    change_reason text,
    change_payload json,
    changed_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_audit_action_chk
        CHECK (length(btrim(action_name)) > 0),
    CONSTRAINT order_audit_actor_chk
        CHECK (length(btrim(changed_by)) > 0)
);

CREATE INDEX application_settings_active_idx
    ON application_settings (is_active, setting_key);

CREATE INDEX warehouses_active_city_idx
    ON warehouses (active, city);

CREATE INDEX customers_status_registered_idx
    ON customers (customer_status, registered_at DESC);

CREATE INDEX products_category_active_idx
    ON products (product_category, is_discontinued);

CREATE INDEX products_warehouse_inventory_idx
    ON products (warehouse_id, quantity_on_hand, reorder_level);

CREATE INDEX purchase_orders_customer_created_idx
    ON purchase_orders (customer_id, created_at DESC);

CREATE INDEX purchase_orders_status_updated_idx
    ON purchase_orders (order_status, updated_at DESC);

CREATE INDEX purchase_order_items_product_idx
    ON purchase_order_items (product_id, order_id);

CREATE INDEX shipment_events_order_occurred_idx
    ON shipment_events (order_id, occurred_at DESC);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, transaction_status);

CREATE INDEX order_audit_order_changed_idx
    ON order_audit (order_id, changed_at DESC);

GRANT USAGE ON SCHEMA public TO app_api_role;
GRANT USAGE ON SCHEMA public TO app_reporting_role;

GRANT SELECT, INSERT, UPDATE ON application_settings TO app_api_role;
GRANT SELECT, INSERT, UPDATE ON warehouses TO app_api_role;
GRANT SELECT, INSERT, UPDATE ON customers TO app_api_role;
GRANT SELECT, INSERT, UPDATE ON products TO app_api_role;
GRANT SELECT, INSERT, UPDATE ON purchase_orders TO app_api_role;
GRANT SELECT, INSERT, UPDATE ON purchase_order_items TO app_api_role;
GRANT SELECT, INSERT, UPDATE ON shipment_events TO app_api_role;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO app_api_role;
GRANT SELECT, INSERT ON order_audit TO app_api_role;

GRANT SELECT ON application_settings TO app_reporting_role;
GRANT SELECT ON warehouses TO app_reporting_role;
GRANT SELECT ON customers TO app_reporting_role;
GRANT SELECT ON products TO app_reporting_role;
GRANT SELECT ON purchase_orders TO app_reporting_role;
GRANT SELECT ON purchase_order_items TO app_reporting_role;
GRANT SELECT ON shipment_events TO app_reporting_role;
GRANT SELECT ON payment_transactions TO app_reporting_role;
GRANT SELECT ON order_audit TO app_reporting_role;

GRANT app_api_role TO app_api_user;
GRANT app_reporting_role TO app_reporting_user;

REVOKE ALL ON application_settings FROM PUBLIC;
REVOKE ALL ON warehouses FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON purchase_orders FROM PUBLIC;
REVOKE ALL ON purchase_order_items FROM PUBLIC;
REVOKE ALL ON shipment_events FROM PUBLIC;
REVOKE ALL ON payment_transactions FROM PUBLIC;
REVOKE ALL ON order_audit FROM PUBLIC;