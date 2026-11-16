DROP ROLE IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    operation_type VARCHAR(16) NOT NULL,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_user_name VARCHAR(128) DEFAULT CURRENT_USER,
    payload TEXT
);

DROP TABLE IF EXISTS transaction_ledger CASCADE;
CREATE TABLE transaction_ledger (
    ledger_id BIGSERIAL PRIMARY KEY,
    account_reference VARCHAR(64) NOT NULL,
    debit_amount NUMERIC(15, 2) DEFAULT 0.00 CHECK (debit_amount >= 0.00),
    credit_amount NUMERIC(15, 2) DEFAULT 0.00 CHECK (credit_amount >= 0.00),
    balance_snapshot NUMERIC(15, 2) NOT NULL,
    is_reconciled BOOLEAN DEFAULT FALSE,
    reconciled_timestamp TIMESTAMP WITH TIME ZONE,
    operation_metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS inventory_items CASCADE;
CREATE TABLE inventory_items (
    item_id BIGSERIAL PRIMARY KEY,
    sku_code VARCHAR(64) UNIQUE NOT NULL,
    item_name VARCHAR(255) NOT NULL,
    category_path VARCHAR(512),
    unit_cost NUMERIC(12, 4) DEFAULT 0.0000,
    unit_price NUMERIC(12, 4) DEFAULT 0.0000,
    stock_quantity INTEGER DEFAULT 0 CHECK (stock_quantity >= 0),
    reorder_threshold INTEGER DEFAULT 10,
    supplier_identifier VARCHAR(128),
    is_discontinued BOOLEAN DEFAULT FALSE,
    external_reference_id UUID DEFAULT gen_random_uuid(),
    internal_notes TEXT,
    attributes_json JSON,
    weight_grams NUMERIC(10, 2),
    dimensions_cm VARCHAR(64),
    warehouse_zone CHAR(4),
    shelf_number SMALLINT,
    last_audited_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS client_profiles CASCADE;
CREATE TABLE client_profiles (
    client_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    primary_email VARCHAR(255) UNIQUE NOT NULL,
    secondary_email VARCHAR(255),
    phone_number VARCHAR(32),
    alternative_phone VARCHAR(32),
    date_of_birth DATE,
    residential_address TEXT,
    billing_address TEXT,
    shipping_address TEXT,
    account_status VARCHAR(32) DEFAULT 'ACTIVE',
    loyalty_tier VARCHAR(32) DEFAULT 'STANDARD',
    reward_points INTEGER DEFAULT 0,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    preferences_json JSON,
    is_tax_exempt BOOLEAN DEFAULT FALSE,
    tax_identification_number VARCHAR(64),
    signup_ip_address VARCHAR(45),
    last_login_timestamp TIMESTAMP WITH TIME ZONE,
    failed_login_attempts SMALLINT DEFAULT 0,
    is_email_verified BOOLEAN DEFAULT FALSE,
    verification_token VARCHAR(128),
    referrer_client_id BIGINT,
    notes_memo TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS purchase_orders CASCADE;
CREATE TABLE purchase_orders (
    order_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT NOT NULL,
    order_reference VARCHAR(64) UNIQUE NOT NULL,
    order_status VARCHAR(32) DEFAULT 'PENDING',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) DEFAULT 'USD',
    exchange_rate NUMERIC(10, 6) DEFAULT 1.000000,
    payment_method VARCHAR(64),
    payment_gateway_reference VARCHAR(128),
    is_paid BOOLEAN DEFAULT FALSE,
    paid_at TIMESTAMP WITH TIME ZONE,
    shipping_carrier VARCHAR(64),
    tracking_number VARCHAR(128),
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    shipping_address_snapshot TEXT,
    billing_address_snapshot TEXT,
    internal_processing_notes TEXT,
    customer_facing_comments TEXT,
    cancellation_reason TEXT,
    is_archived BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS purchase_order_items CASCADE;
CREATE TABLE purchase_order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    item_id BIGINT NOT NULL,
    quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
    quantity_shipped INTEGER DEFAULT 0 CHECK (quantity_shipped >= 0),
    unit_price_at_purchase NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(12, 4) DEFAULT 0.0000,
    total_line_amount NUMERIC(14, 4) NOT NULL,
    item_specific_notes TEXT,
    is_returned BOOLEAN DEFAULT FALSE,
    return_reason_code VARCHAR(32),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS system_configurations CASCADE;
CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(128) UNIQUE NOT NULL,
    config_value TEXT,
    config_description TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE,
    category VARCHAR(64) DEFAULT 'GENERAL',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS webhook_subscriptions CASCADE;
CREATE TABLE webhook_subscriptions (
    webhook_id BIGSERIAL PRIMARY KEY,
    target_url VARCHAR(1024) NOT NULL,
    event_trigger_type VARCHAR(64) NOT NULL,
    secret_signature_token VARCHAR(256) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    failure_count INTEGER DEFAULT 0,
    last_triggered_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;
REVOKE ALL PRIVILEGES ON DATABASE postgres FROM migration_app_user;

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_log TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE transaction_ledger TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE client_profiles TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE purchase_orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE purchase_order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_configurations TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE webhook_subscriptions TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE transaction_ledger_ledger_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_items_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE client_profiles_client_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE purchase_orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE purchase_order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE system_configurations_config_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE webhook_subscriptions_webhook_id_seq TO migration_app_user