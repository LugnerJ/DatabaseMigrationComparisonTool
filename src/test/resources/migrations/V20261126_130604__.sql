DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS warehouse_locations;
DROP ROLE IF EXISTS service_account;
DROP ROLE IF EXISTS data_analyst;

CREATE TABLE warehouse_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level SMALLINT DEFAULT 0
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    membership_level VARCHAR(20) DEFAULT 'BRONZE'
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PENDING',
    payment_method VARCHAR(50),
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE product_inventory (
    product_id BIGINT PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    location_id INT REFERENCES warehouse_locations(location_id),
    product_name VARCHAR(255),
    sku_code VARCHAR(50) UNIQUE,
    quantity_on_hand INT DEFAULT 0,
    unit_price NUMERIC(12, 2),
    reorder_threshold INT DEFAULT 10
);

CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_activity_time TIMESTAMP WITH TIME ZONE,
    ip_address VARCHAR(45),
    is_expired BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    performed_by VARCHAR(100),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON warehouse_locations TO service_account;
GRANT SELECT, INSERT, UPDATE ON categories TO service_account;
GRANT SELECT, INSERT, UPDATE ON customers TO service_account;
GRANT SELECT, INSERT, UPDATE ON orders TO service_account;
GRANT SELECT, INSERT, UPDATE ON product_inventory TO service_account;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO service_account;
GRANT INSERT ON audit_logs TO service_account;

GRANT SELECT ON warehouse_locations TO data_analyst;
GRANT SELECT ON categories TO data_analyst;
GRANT SELECT ON customers TO data_analyst;
GRANT SELECT ON orders TO data_analyst;
GRANT SELECT ON product_inventory TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO warehouse_locations (location_id, location_name, latitude, longitude) VALUES (1, 'Main Hub', 40.7128, -74.0060);
INSERT INTO categories (category_id, category_name) VALUES (1, 'Electronics'), (2, 'Books'), (3, 'Home Office');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO product_inventory (product_id, category_id, location_id, product_name, sku_code, unit_price) VALUES (101, 1, 1, 'Laptop', 'LAP-001', 999.99);

ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE orders ADD COLUMN currency_code CHAR(3);
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN preferences JSON;
ALTER TABLE product_inventory ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE product_inventory ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE warehouse_locations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN client_app_name VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE user_sessions ADD COLUMN device_type VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN is_mobile BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE categories ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE warehouse_locations ADD COLUMN storage_capacity_sqft INT;
ALTER TABLE warehouse_locations ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN supplier_id INT;
ALTER TABLE product_inventory ADD COLUMN warranty_months INT;
ALTER TABLE product_inventory ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE orders ADD COLUMN shipment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN delivery_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN return_status VARCHAR(50);
ALTER TABLE warehouse_locations ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE warehouse_locations ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE audit_logs ADD COLUMN remote_addr VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id UUID;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE user_sessions ADD COLUMN session_token VARCHAR(255);
ALTER TABLE user_sessions ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE user_sessions ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN color VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN material VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN is_fragile BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN fulfillment_center_id INT;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN package_weight NUMERIC(10, 3);
ALTER TABLE warehouse_locations ADD COLUMN is_secure_access BOOLEAN DEFAULT TRUE;
ALTER TABLE warehouse_locations ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE categories ADD COLUMN sort_order INT DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN exception_message TEXT;
ALTER TABLE audit_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE user_sessions ADD COLUMN browser VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN os VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN screen_resolution VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN expiry_date DATE;
ALTER TABLE product_inventory ADD COLUMN min_order_qty INT DEFAULT 1;
ALTER TABLE customers ADD COLUMN total_spend NUMERIC(15, 2) DEFAULT 0;
ALTER TABLE customers ADD COLUMN last_purchase_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE orders ADD COLUMN invoice_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE orders ADD COLUMN shipping_service VARCHAR(100);
ALTER TABLE warehouse_locations ADD COLUMN floor_count INT;
ALTER TABLE warehouse_locations ADD COLUMN has_loading_dock BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN seo_keyword VARCHAR(255);
ALTER TABLE categories ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN host_name VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN is_vpn BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN connection_type VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN language_code VARCHAR(10);
ALTER TABLE product_inventory ADD COLUMN volume_cc NUMERIC(12, 3);
ALTER TABLE product_inventory ADD COLUMN tax_class VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN unit_of_measure VARCHAR(20);
ALTER TABLE customers ADD COLUMN language VARCHAR(10) DEFAULT 'en';
ALTER TABLE customers ADD COLUMN timezone VARCHAR(100);
ALTER TABLE customers ADD COLUMN country_code CHAR(2);
ALTER TABLE orders ADD COLUMN discount_amount NUMERIC(10, 2) DEFAULT 0;
ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(10, 2) DEFAULT 0;
ALTER TABLE orders ADD COLUMN handling_fee NUMERIC(10, 2) DEFAULT 0;
ALTER TABLE warehouse_locations ADD COLUMN site_manager_phone VARCHAR(50);
ALTER TABLE warehouse_locations ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE warehouse_locations ADD COLUMN construction_year INT;
ALTER TABLE categories ADD COLUMN icon_class VARCHAR(50);
ALTER TABLE categories ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN db_user VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN operation_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN duration_ms INT;
ALTER TABLE user_sessions ADD COLUMN is_bot BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN bot_name VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;