DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS store_locations;
DROP TABLE IF EXISTS employee_records;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS service_account;

CREATE TABLE store_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255),
    region_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    email_address VARCHAR(255),
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER
);

CREATE TABLE customer_profiles (
    customer_id INTEGER PRIMARY KEY,
    username VARCHAR(100),
    email_contact VARCHAR(255),
    account_level INTEGER,
    signup_date DATE
);

CREATE TABLE customer_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customer_profiles(customer_id),
    order_date TIMESTAMP,
    order_total NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE product_inventory (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255),
    stock_quantity INTEGER,
    unit_price NUMERIC(10, 2),
    supplier_id INTEGER,
    warehouse_code VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details VARCHAR(1000)
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON customer_orders TO service_account;
GRANT SELECT, INSERT ON audit_logs TO service_account;

INSERT INTO store_locations (location_id, location_name, region_code) VALUES (1, 'North Branch', 'US-NE');
INSERT INTO store_locations (location_id, location_name, region_code) VALUES (2, 'South Branch', 'US-SE');
INSERT INTO employee_records (employee_id, full_name, email_address, hire_date, salary, department_id) VALUES (101, 'John Doe', 'john@company.com', '2020-01-01', 50000.00, 10);
INSERT INTO employee_records (employee_id, full_name, email_address, hire_date, salary, department_id) VALUES (102, 'Jane Smith', 'jane@company.com', '2021-05-15', 65000.00, 20);
INSERT INTO customer_profiles (customer_id, username, email_contact, account_level, signup_date) VALUES (1, 'user1', 'u1@web.com', 1, '2022-01-01');
INSERT INTO customer_profiles (customer_id, username, email_contact, account_level, signup_date) VALUES (2, 'user2', 'u2@web.com', 2, '2022-02-15');
INSERT INTO customer_orders (order_id, customer_id, order_total, status) VALUES (5001, 1, 150.50, 'SHIPPED');
INSERT INTO customer_orders (order_id, customer_id, order_total, status) VALUES (5002, 2, 299.99, 'PENDING');
INSERT INTO product_inventory (product_id, product_name, stock_quantity, unit_price) VALUES (901, 'Widget A', 100, 19.99);
INSERT INTO product_inventory (product_id, product_name, stock_quantity, unit_price) VALUES (902, 'Gadget B', 50, 49.99);
INSERT INTO audit_logs (action_type, table_name, changed_by, details) VALUES ('INITIALIZE', 'ALL', 'SYSTEM', 'Setup complete');

ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN last_login TIMESTAMP;
ALTER TABLE product_inventory ADD COLUMN last_restock_date DATE;
ALTER TABLE customer_profiles ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE store_locations ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE customer_orders ADD COLUMN shipping_address VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customer_profiles ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE store_locations ADD COLUMN floor_space_sqft INTEGER;
ALTER TABLE customer_orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE product_inventory ADD COLUMN category_id INTEGER;
ALTER TABLE customer_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE store_locations ADD COLUMN parking_capacity INTEGER;
ALTER TABLE customer_orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE product_inventory ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE customer_profiles ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE store_locations ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE customer_orders ADD COLUMN delivery_notes VARCHAR(1000);
ALTER TABLE audit_logs ADD COLUMN client_app_version VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN certification_date DATE;
ALTER TABLE product_inventory ADD COLUMN shelf_location VARCHAR(50);
ALTER TABLE customer_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE store_locations ADD COLUMN accessibility_features VARCHAR(500);
ALTER TABLE customer_orders ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN office_building VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE customer_profiles ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE store_locations ADD COLUMN wifi_available BOOLEAN DEFAULT TRUE;
ALTER TABLE customer_orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN payroll_bank_account VARCHAR(30);
ALTER TABLE product_inventory ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE customer_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE store_locations ADD COLUMN has_cafe BOOLEAN DEFAULT FALSE;
ALTER TABLE customer_orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE employee_records ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE product_inventory ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE customer_profiles ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE store_locations ADD COLUMN emergency_exit_count INTEGER;
ALTER TABLE customer_orders ADD COLUMN return_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE employee_records ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;
ALTER TABLE product_inventory ADD COLUMN tax_rate_percent NUMERIC(5, 2);
ALTER TABLE customer_profiles ADD COLUMN newsletter_frequency VARCHAR(20);
ALTER TABLE store_locations ADD COLUMN building_code VARCHAR(20);
ALTER TABLE customer_orders ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE product_inventory ADD COLUMN color_variant VARCHAR(50);
ALTER TABLE customer_profiles ADD COLUMN profile_privacy_setting VARCHAR(20);
ALTER TABLE store_locations ADD COLUMN climate_control_id VARCHAR(20);
ALTER TABLE customer_orders ADD COLUMN gift_wrap_option BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN database_node VARCHAR(50)