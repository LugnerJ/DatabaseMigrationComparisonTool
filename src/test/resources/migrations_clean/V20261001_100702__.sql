DROP TABLE IF EXISTS shipping_manifests;
DROP TABLE IF EXISTS stock_movements;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS supplier_contracts;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS logistics_admin;
DROP USER IF EXISTS logistics_auditor;
DROP USER IF EXISTS logistics_api_user;

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_api_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    user_email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_metadata JSONB DEFAULT '{}'::jsonb,
    CONSTRAINT chk_username_length CHECK (CHAR_LENGTH(username) >= 4),
    CONSTRAINT chk_email_format CHECK (user_email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$')
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) NOT NULL UNIQUE,
    warehouse_name VARCHAR(255) NOT NULL,
    manager_id BIGINT REFERENCES app_users(user_id),
    street_address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    max_capacity_cubic_meters NUMERIC(12, 2) NOT NULL,
    current_utilization_ratio NUMERIC(5, 4) DEFAULT 0.0000,
    is_temperature_controlled BOOLEAN DEFAULT FALSE,
    operational_hours_mask VARCHAR(7) DEFAULT '1111111',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_warehouse_code CHECK (warehouse_code ~ '^[A-Z]{3}-[0-9]{3,5}$'),
    CONSTRAINT chk_capacity_positive CHECK (max_capacity_cubic_meters > 0),
    CONSTRAINT chk_utilization_range CHECK (current_utilization_ratio >= 0.0000 AND current_utilization_ratio <= 1.5000)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    acting_user_id BIGINT REFERENCES app_users(user_id),
    action_type VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    impacted_record_id BIGINT,
    old_value_state JSONB,
    new_value_state JSONB,
    client_ip_address VARCHAR(45) NOT NULL,
    user_agent TEXT,
    severity_level VARCHAR(20) DEFAULT 'INFO',
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_severity CHECK (severity_level IN ('INFO', 'WARNING', 'ERROR', 'CRITICAL', 'SECURITY_BREACH'))
);

CREATE TABLE supplier_contracts (
    contract_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contract_reference VARCHAR(100) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    contract_terms TEXT,
    payment_terms_days INTEGER DEFAULT 30,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_contract_dates CHECK (end_date >= start_date),
    CONSTRAINT chk_payment_terms CHECK (payment_terms_days >= 0 AND payment_terms_days <= 120)
);

CREATE TABLE inventory_items (
    item_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id),
    supplier_contract_id BIGINT REFERENCES supplier_contracts(contract_id),
    sku VARCHAR(100) NOT NULL,
    item_name VARCHAR(255) NOT NULL,
    item_description TEXT,
    stock_quantity NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    safety_stock_level NUMERIC(15, 4) NOT NULL DEFAULT 10.0000,
    reorder_point NUMERIC(15, 4) NOT NULL DEFAULT 20.0000,
    unit_weight_kg NUMERIC(10, 4) NOT NULL,
    unit_volume_cubic_meters NUMERIC(10, 6) NOT NULL,
    valuation_price_usd NUMERIC(15, 2) NOT NULL,
    is_hazmat BOOLEAN DEFAULT FALSE,
    storage_conditions JSONB DEFAULT '{}'::jsonb,
    last_counted_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_sku_format CHECK (sku ~ '^[A-Z0-9]{3,8}-[A-Z0-9]{3,8}-[A-Z0-9]{2,4}$'),
    CONSTRAINT chk_quantities CHECK (stock_quantity >= 0 AND safety_stock_level >= 0 AND reorder_point >= safety_stock_level),
    CONSTRAINT chk_unit_metrics CHECK (unit_weight_kg > 0 AND unit_volume_cubic_meters > 0),
    CONSTRAINT chk_valuation CHECK (valuation_price_usd >= 0),
    CONSTRAINT uq_warehouse_sku UNIQUE (warehouse_id, sku)
);

CREATE TABLE stock_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    item_id BIGINT NOT NULL REFERENCES inventory_items(item_id),
    source_warehouse_id BIGINT REFERENCES warehouses(warehouse_id),
    destination_warehouse_id BIGINT REFERENCES warehouses(warehouse_id),
    quantity_moved NUMERIC(15, 4) NOT NULL,
    movement_type VARCHAR(50) NOT NULL,
    initiated_by_user_id BIGINT REFERENCES app_users(user_id),
    carrier_name VARCHAR(150),
    tracking_number VARCHAR(100),
    estimated_arrival_at TIMESTAMP WITH TIME ZONE,
    actual_arrival_at TIMESTAMP WITH TIME ZONE,
    movement_status VARCHAR(50) DEFAULT 'PENDING',
    movement_cost_usd NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    remarks TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_positive_quantity CHECK (quantity_moved > 0),
    CONSTRAINT chk_movement_status CHECK (movement_status IN ('PENDING', 'IN_TRANSIT', 'COMPLETED', 'CANCELLED', 'LOST')),
    CONSTRAINT chk_movement_type CHECK (movement_type IN ('INBOUND', 'OUTBOUND', 'INTERNAL_TRANSFER', 'ADJUSTMENT_LOSS', 'ADJUSTMENT_GAIN', 'RETURNS')),
    CONSTRAINT chk_distinct_warehouses CHECK (
        (movement_type = 'INTERNAL_TRANSFER' AND source_warehouse_id IS NOT NULL AND destination_warehouse_id IS NOT NULL AND source_warehouse_id <> destination_warehouse_id) OR
        (movement_type IN ('INBOUND', 'ADJUSTMENT_GAIN', 'RETURNS') AND destination_warehouse_id IS NOT NULL AND source_warehouse_id IS NULL) OR
        (movement_type IN ('OUTBOUND', 'ADJUSTMENT_LOSS') AND source_warehouse_id IS NOT NULL AND destination_warehouse_id IS NULL)
    )
);

CREATE TABLE shipping_manifests (
    manifest_id BIGSERIAL PRIMARY KEY,
    manifest_code VARCHAR(100) NOT NULL UNIQUE,
    associated_movement_id BIGINT NOT NULL REFERENCES stock_movements(movement_id),
    dispatch_warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id),
    consignee_name VARCHAR(255) NOT NULL,
    consignee_address TEXT NOT NULL,
    consignee_contact_phone VARCHAR(50),
    total_weight_kg NUMERIC(15, 4) NOT NULL,
    total_volume_cubic_meters NUMERIC(15, 6) NOT NULL,
    seal_number VARCHAR(100),
    hazardous_declarations TEXT,
    customs_clearance_status VARCHAR(50) DEFAULT 'NOT_REQUIRED',
    is_expedited BOOLEAN DEFAULT FALSE,
    special_instructions TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_manifest_code CHECK (manifest_code ~ '^MNF-[0-9]{8}-[A-Z0-9]{5}$'),
    CONSTRAINT chk_totals CHECK (total_weight_kg >= 0 AND total_volume_cubic_meters >= 0)
);

ALTER TABLE shipping_manifests ADD COLUMN routing_instructions TEXT;
ALTER TABLE app_users ADD COLUMN backup_email VARCHAR(255) DEFAULT NULL;

REVOKE ALL ON TABLE app_users FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;
REVOKE ALL ON TABLE supplier_contracts FROM PUBLIC;
REVOKE ALL ON TABLE inventory_items FROM PUBLIC;
REVOKE ALL ON TABLE stock_movements FROM PUBLIC;
REVOKE ALL ON TABLE shipping_manifests FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE supplier_contracts TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_items TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE stock_movements TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_manifests TO logistics_admin;

GRANT SELECT ON TABLE app_users TO logistics_auditor;
GRANT SELECT ON TABLE warehouses TO logistics_auditor;
GRANT SELECT ON TABLE audit_logs TO logistics_auditor;
GRANT SELECT ON TABLE supplier_contracts TO logistics_auditor;
GRANT SELECT ON TABLE inventory_items TO logistics_auditor;
GRANT SELECT ON TABLE stock_movements TO logistics_auditor;
GRANT SELECT ON TABLE shipping_manifests TO logistics_auditor;

GRANT SELECT, INSERT, UPDATE ON TABLE stock_movements TO logistics_api_user;
GRANT SELECT, INSERT, UPDATE ON TABLE shipping_manifests TO logistics_api_user;
GRANT SELECT, UPDATE ON TABLE inventory_items TO logistics_api_user;
GRANT SELECT ON TABLE warehouses TO logistics_api_user;
GRANT INSERT ON TABLE audit_logs TO logistics_api_user;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE app_users_user_id_seq TO logistics_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE warehouses_warehouse_id_seq TO logistics_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO logistics_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE supplier_contracts_contract_id_seq TO logistics_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_items_item_id_seq TO logistics_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE stock_movements_movement_id_seq TO logistics_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipping_manifests_manifest_id_seq TO logistics_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE stock_movements_movement_id_seq TO logistics_api_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipping_manifests_manifest_id_seq TO logistics_api_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO logistics_api_user;