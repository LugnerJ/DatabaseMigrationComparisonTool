DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_documents;
DROP TABLE IF EXISTS client_contact_info;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS system_preferences;
DROP TABLE IF EXISTS regional_offices;
DROP TABLE IF EXISTS user_access_logs;
DROP TABLE IF EXISTS product_catalogs;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    role_designation VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_name TEXT,
    priority_level INT,
    due_date DATE,
    status_code VARCHAR(20),
    estimated_hours INT,
    completed_at TIMESTAMP
);

CREATE TABLE employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    task_id INT REFERENCES project_tasks(task_id),
    assigned_date DATE,
    work_load_percentage INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_affected VARCHAR(50),
    executed_by VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_documents (
    document_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    file_path TEXT,
    upload_date TIMESTAMP,
    version_number INT,
    is_confidential BOOLEAN
);

CREATE TABLE client_contact_info (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_person VARCHAR(100),
    phone_number VARCHAR(20),
    email_address VARCHAR(100),
    last_contact_date DATE
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_code VARCHAR(50),
    item_name TEXT,
    quantity_in_stock INT,
    unit_cost INT,
    warehouse_zone VARCHAR(10)
);

CREATE TABLE vendor_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    contract_value INT,
    is_auto_renew BOOLEAN
);

CREATE TABLE system_preferences (
    preference_id SERIAL PRIMARY KEY,
    pref_key VARCHAR(50),
    pref_value TEXT,
    updated_at TIMESTAMP
);

CREATE TABLE regional_offices (
    office_id SERIAL PRIMARY KEY,
    region_name VARCHAR(50),
    manager_name VARCHAR(100),
    employee_count INT
);

CREATE TABLE user_access_logs (
    access_id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    ip_address VARCHAR(45),
    access_time TIMESTAMP,
    success_status BOOLEAN
);

CREATE TABLE product_catalogs (
    catalog_id SERIAL PRIMARY KEY,
    catalog_name VARCHAR(100),
    category_id INT,
    base_price INT,
    is_published BOOLEAN
);

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS report_generator;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employees, project_tasks, project_documents TO app_service_user;
GRANT SELECT ON departments, regional_offices, product_catalogs TO report_generator;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_text TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN owner_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_blocker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_points INT;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN business_unit_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN is_international BOOLEAN;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);

ALTER TABLE inventory_items ADD COLUMN reorder_threshold INT;
ALTER TABLE inventory_items ADD COLUMN supplier_id INT;
ALTER TABLE inventory_items ADD COLUMN last_audit_date DATE;
ALTER TABLE inventory_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN expiration_date DATE;
ALTER TABLE inventory_items ADD COLUMN storage_temperature_celsius INT;
ALTER TABLE inventory_items ADD COLUMN hazardous_material_flag BOOLEAN;
ALTER TABLE inventory_items ADD COLUMN shelf_life_days INT;
ALTER TABLE inventory_items ADD COLUMN manufacturer_name VARCHAR(100);
ALTER TABLE inventory_items ADD COLUMN warranty_months INT;

ALTER TABLE vendor_contracts ADD COLUMN payment_terms VARCHAR(50);
ALTER TABLE vendor_contracts ADD COLUMN legal_contact_email VARCHAR(100);
ALTER TABLE vendor_contracts ADD COLUMN compliance_rating INT;
ALTER TABLE vendor_contracts ADD COLUMN penalty_clause_active BOOLEAN;
ALTER TABLE vendor_contracts ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE vendor_contracts ADD COLUMN total_agreed_value INT;
ALTER TABLE vendor_contracts ADD COLUMN primary_service_category VARCHAR(50);
ALTER TABLE vendor_contracts ADD COLUMN sla_level VARCHAR(20);
ALTER TABLE vendor_contracts ADD COLUMN last_reviewed_by VARCHAR(50);
ALTER TABLE vendor_contracts ADD COLUMN physical_document_location VARCHAR(200);