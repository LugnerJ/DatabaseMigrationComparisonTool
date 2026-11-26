DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS regional_codes;
DROP TABLE IF EXISTS supplier_contracts;
DROP TABLE IF EXISTS supply_chain_items;
DROP TABLE IF EXISTS warehouse_inventory;

CREATE TABLE department_types (
    type_id INTEGER PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(20) UNIQUE,
    budget NUMERIC(15, 2),
    head_count INTEGER,
    dept_type_id INTEGER REFERENCES department_types(type_id)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_manager BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(50)
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE office_locations (
    loc_id INTEGER PRIMARY KEY,
    city VARCHAR(100),
    country_code CHAR(2),
    timezone VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    user_identifier VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    last_updated TIMESTAMP
);

CREATE TABLE client_contacts (
    contact_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200),
    phone_number VARCHAR(30),
    company_name VARCHAR(255)
);

CREATE TABLE regional_codes (
    code_id INTEGER PRIMARY KEY,
    iso_code VARCHAR(10),
    region_name VARCHAR(100)
);

CREATE TABLE supplier_contracts (
    contract_id INTEGER PRIMARY KEY,
    supplier_name VARCHAR(255),
    value_amount NUMERIC(15, 2),
    is_active BOOLEAN
);

CREATE TABLE warehouse_inventory (
    item_id INTEGER PRIMARY KEY,
    item_name VARCHAR(255),
    quantity_on_hand INTEGER,
    reorder_threshold INTEGER
);

CREATE TABLE supply_chain_items (
    supply_id INTEGER PRIMARY KEY,
    item_id INTEGER REFERENCES warehouse_inventory(item_id),
    contract_id INTEGER REFERENCES supplier_contracts(contract_id),
    delivery_status VARCHAR(50)
);

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(30);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN seniority_years INTEGER;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_access_vpn_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_issued_date DATE;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(30);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_access_level INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);