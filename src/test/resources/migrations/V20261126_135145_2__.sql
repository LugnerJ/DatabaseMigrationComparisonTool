DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS vendor_contracts;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS read_only_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150),
    quantity_in_stock INTEGER,
    reorder_level INTEGER,
    warehouse_code VARCHAR(20)
);

CREATE TABLE vendor_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(150),
    contract_value NUMERIC(15, 2),
    signed_date DATE,
    expiry_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON audit_logs TO manager_role;

GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON projects TO staff_role;
GRANT SELECT ON department_staff TO staff_role;
GRANT SELECT ON product_inventory TO staff_role;

GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON product_inventory TO read_only_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);

ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

ALTER TABLE product_inventory ADD COLUMN supplier_id INTEGER;
ALTER TABLE product_inventory ADD COLUMN last_received_date DATE;
ALTER TABLE product_inventory ADD COLUMN item_category VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN aisle_number INTEGER;
ALTER TABLE product_inventory ADD COLUMN shelf_number INTEGER;

ALTER TABLE vendor_contracts ADD COLUMN renewal_status VARCHAR(20);
ALTER TABLE vendor_contracts ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE vendor_contracts ADD COLUMN region_code VARCHAR(10);
ALTER TABLE vendor_contracts ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE vendor_contracts ADD COLUMN payment_terms VARCHAR(100);

ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN machine_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN status_flag VARCHAR(10);

ALTER TABLE configuration_settings ADD COLUMN description TEXT;
ALTER TABLE configuration_settings ADD COLUMN created_by VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN is_read_only BOOLEAN;
ALTER TABLE configuration_settings ADD COLUMN environment_scope VARCHAR(20);
ALTER TABLE configuration_settings ADD COLUMN validation_regex VARCHAR(255);

ALTER TABLE department_staff ADD COLUMN start_date DATE;
ALTER TABLE department_staff ADD COLUMN end_date DATE;
ALTER TABLE department_staff ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN access_level INTEGER;
ALTER TABLE department_staff ADD COLUMN is_primary_contact BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_effort NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO configuration_settings (config_key, config_value, description) VALUES ('MAX_RETRIES', '5', 'Max connection attempts');
INSERT INTO configuration_settings (config_key, config_value, description) VALUES ('TIMEOUT_MS', '30000', 'Global request timeout');
INSERT INTO configuration_settings (config_key, config_value, description) VALUES ('DB_VERSION', '16.0', 'Database kernel version');
INSERT INTO configuration_settings (config_key, config_value, description) VALUES ('LOG_LEVEL', 'INFO', 'System logging depth');
INSERT INTO configuration_settings (config_key, config_value, description) VALUES ('MAINTENANCE_WINDOW', '02:00', 'Daily downtime start');