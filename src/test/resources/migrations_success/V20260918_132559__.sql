DROP ROLE IF EXISTS migration_admin_user;
CREATE ROLE migration_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS migration_app_user;
CREATE ROLE migration_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    action_type VARCHAR(16) NOT NULL,
    record_id BIGINT NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(128) NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS system_preferences CASCADE;
CREATE TABLE system_preferences (
    preference_key VARCHAR(128) PRIMARY KEY,
    preference_value TEXT NOT NULL,
    description TEXT,
    category VARCHAR(64) DEFAULT 'GENERAL',
    is_encrypted BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS user_profiles CASCADE;
CREATE TABLE user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(64),
    last_name VARCHAR(64),
    date_of_birth DATE,
    status VARCHAR(32) DEFAULT 'PENDING',
    failed_login_attempts INT DEFAULT 0,
    last_login_timestamp TIMESTAMP WITHOUT TIME ZONE,
    password_hash VARCHAR(255) NOT NULL,
    biography TEXT,
    metadata_info TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS user_sessions CASCADE;
CREATE TABLE user_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    profile_id BIGINT NOT NULL,
    token_string VARCHAR(512) UNIQUE NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    user_agent_string TEXT,
    expires_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    is_revoked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_session_user FOREIGN KEY (profile_id) REFERENCES user_profiles(profile_id)
);

DROP TABLE IF EXISTS product_categories CASCADE;
CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_name VARCHAR(128) NOT NULL,
    category_slug VARCHAR(128) UNIQUE NOT NULL,
    display_order INT DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_category_parent FOREIGN KEY (parent_category_id) REFERENCES product_categories(category_id)
);

DROP TABLE IF EXISTS inventory_warehouses CASCADE;
CREATE TABLE inventory_warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(32) UNIQUE NOT NULL,
    warehouse_name VARCHAR(128) NOT NULL,
    street_address VARCHAR(255) NOT NULL,
    city_name VARCHAR(128) NOT NULL,
    state_province VARCHAR(128),
    postal_code VARCHAR(32) NOT NULL,
    country_code VARCHAR(2) NOT NULL,
    manager_name VARCHAR(128),
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS product_items CASCADE;
CREATE TABLE product_items (
    item_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku_code VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    short_description VARCHAR(512),
    full_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions_cm VARCHAR(64),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES product_categories(category_id)
);

DROP TABLE IF EXISTS warehouse_stock CASCADE;
CREATE TABLE warehouse_stock (
    stock_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL,
    item_id BIGINT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    max_capacity INT NOT NULL DEFAULT 1000,
    last_restock_date TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_stock_warehouse FOREIGN KEY (warehouse_id) REFERENCES inventory_warehouses(warehouse_id),
    CONSTRAINT fk_stock_item FOREIGN KEY (item_id) REFERENCES product_items(item_id),
    CONSTRAINT uk_warehouse_item UNIQUE (warehouse_id, item_id)
);

DROP TABLE IF EXISTS customer_orders CASCADE;
CREATE TABLE customer_orders (
    order_id BIGSERIAL PRIMARY KEY,
    profile_id BIGINT NOT NULL,
    order_status VARCHAR(32) DEFAULT 'CREATED',
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(128) NOT NULL,
    shipping_state VARCHAR(128),
    shipping_postal_code VARCHAR(32) NOT NULL,
    shipping_country VARCHAR(2) NOT NULL,
    billing_address_line1 VARCHAR(255) NOT NULL,
    billing_address_line2 VARCHAR(255),
    billing_city VARCHAR(128) NOT NULL,
    billing_state VARCHAR(128),
    billing_postal_code VARCHAR(32) NOT NULL,
    billing_country VARCHAR(2) NOT NULL,
    customer_notes TEXT,
    internal_notes TEXT,
    placed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_profile FOREIGN KEY (profile_id) REFERENCES user_profiles(profile_id)
);

DROP TABLE IF EXISTS order_line_items CASCADE;
CREATE TABLE order_line_items (
    line_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    item_id BIGINT NOT NULL,
    quantity_ordered INT NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    total_line_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(32) DEFAULT 'UNFULFILLED',
    CONSTRAINT fk_line_order FOREIGN KEY (order_id) REFERENCES customer_orders(order_id),
    CONSTRAINT fk_line_item FOREIGN KEY (item_id) REFERENCES product_items(item_id)
);

DROP TABLE IF EXISTS payment_transactions CASCADE;
CREATE TABLE payment_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    gateway_reference VARCHAR(128) UNIQUE NOT NULL,
    payment_method VARCHAR(64) NOT NULL,
    transaction_amount NUMERIC(12, 2) NOT NULL,
    currency_code VARCHAR(3) DEFAULT 'USD',
    transaction_status VARCHAR(32) DEFAULT 'INITIATED',
    response_payload TEXT,
    error_message TEXT,
    processed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payment_order FOREIGN KEY (order_id) REFERENCES customer_orders(order_id)
);

DROP TABLE IF EXISTS support_tickets CASCADE;
CREATE TABLE support_tickets (
    ticket_id BIGSERIAL PRIMARY KEY,
    profile_id BIGINT NOT NULL,
    order_id BIGINT,
    subject_line VARCHAR(255) NOT NULL,
    priority_level VARCHAR(16) DEFAULT 'NORMAL',
    ticket_status VARCHAR(32) DEFAULT 'OPEN',
    assigned_agent_name VARCHAR(128),
    description TEXT NOT NULL,
    resolution_notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    closed_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_ticket_profile FOREIGN KEY (profile_id) REFERENCES user_profiles(profile_id),
    CONSTRAINT fk_ticket_order FOREIGN KEY (order_id) REFERENCES customer_orders(order_id)
);

INSERT INTO system_preferences (preference_key, preference_value, description, category, is_encrypted) 
VALUES ('site.maintenance.mode', 'false', 'Indicates whether the application is currently under maintenance mode for schema updates', 'SYSTEM', false);

INSERT INTO system_preferences (preference_key, preference_value, description, category, is_encrypted) 
VALUES ('security.jwt.secret', 'super_secret_signing_key_generated_for_jwt_tokens', 'Secret key used to sign authentication tokens issued by the auth service', 'SECURITY', true);

INSERT INTO inventory_warehouses (warehouse_code, warehouse_name, street_address, city_name, state_province, postal_code, country_code, manager_name)
VALUES ('WH-NYC-01', 'New York Primary Distribution Center', '100 Logistics Way', 'New York', 'NY', '10001', 'US', 'John Doe');

INSERT INTO inventory_warehouses (warehouse_code, warehouse_name, street_address, city_name, state_province, postal_code, country_code, manager_name)
VALUES ('WH-LAX-02', 'Los Angeles Fulfillment Hub', '4500 Industrial Parkway', 'Los Angeles', 'CA', '90001', 'US', 'Jane Smith');

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

REVOKE ALL ON audit_log FROM migration_app_user;
GRANT SELECT, INSERT ON audit_log TO migration_app_user
;