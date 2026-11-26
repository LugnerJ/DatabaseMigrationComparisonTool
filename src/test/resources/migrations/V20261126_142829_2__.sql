DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS supplier_contacts;
DROP USER IF EXISTS service_app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'pending',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    permissions TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    row_id INTEGER,
    changed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    item_name VARCHAR(255),
    stock_count INTEGER DEFAULT 0,
    last_restock TIMESTAMP
);

CREATE TABLE supplier_contacts (
    contact_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255),
    contact_email VARCHAR(255),
    phone_number VARCHAR(20),
    active_contract BOOLEAN DEFAULT FALSE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT ON user_roles TO service_app_user;
GRANT INSERT ON audit_logs TO service_app_user;
GRANT SELECT ON system_configurations TO service_app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'r.brown@company.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'a.johnson@company.com', 3, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'c.davis@company.com', 4, 92000);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('UI Overhaul', 'Redesign dashboard', '2023-02-15', 2);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Q4 Marketing', 'Year end campaign', '2023-10-01', 4);

INSERT INTO system_configurations (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO system_configurations (config_key, config_value) VALUES ('timeout_ms', '5000');
INSERT INTO system_configurations (config_key, config_value) VALUES ('environment', 'production');
INSERT INTO system_configurations (config_key, config_value) VALUES ('log_level', 'info');
INSERT INTO system_configurations (config_key, config_value) VALUES ('maintenance_mode', 'false');

INSERT INTO user_roles (role_name, permissions) VALUES ('admin', 'ALL');
INSERT INTO user_roles (role_name, permissions) VALUES ('editor', 'SELECT,INSERT,UPDATE');
INSERT INTO user_roles (role_name, permissions) VALUES ('viewer', 'SELECT');

INSERT INTO inventory_items (sku, item_name, stock_count) VALUES ('HW-001', 'Laptop', 50);
INSERT INTO inventory_items (sku, item_name, stock_count) VALUES ('HW-002', 'Monitor', 100);
INSERT INTO inventory_items (sku, item_name, stock_count) VALUES ('HW-003', 'Keyboard', 200);

INSERT INTO supplier_contacts (supplier_name, contact_email, phone_number) VALUES ('TechCorp', 'sales@techcorp.com', '555-0101');
INSERT INTO supplier_contacts (supplier_name, contact_email, phone_number) VALUES ('OfficeSupply', 'help@officesupply.com', '555-0202');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN location VARCHAR(255) DEFAULT 'Headquarters';
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE inventory_items ADD COLUMN warehouse_id INTEGER DEFAULT 1;

UPDATE system_configurations SET description = 'Maximum concurrent DB connections' WHERE config_key = 'max_connections';
UPDATE system_configurations SET description = 'Request timeout in milliseconds' WHERE config_key = 'timeout_ms';
UPDATE system_configurations SET description = 'Deployment environment type' WHERE config_key = 'environment';
UPDATE system_configurations SET description = 'Verbosity of system logs' WHERE config_key = 'log_level';
UPDATE system_configurations SET description = 'Status of maintenance mode' WHERE config_key = 'maintenance_mode';

UPDATE inventory_items SET item_name = 'Pro Laptop' WHERE sku = 'HW-001';
UPDATE projects SET priority_level = 'high' WHERE title = 'Database Migration';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE departments SET location = 'North Wing' WHERE code = 'ENG';
UPDATE supplier_contacts SET active_contract = TRUE WHERE supplier_name = 'TechCorp';

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE inventory_items ADD COLUMN min_stock_level INTEGER DEFAULT 10;
ALTER TABLE supplier_contacts ADD COLUMN notes TEXT;

INSERT INTO audit_logs (action_type, table_name, row_id, changed_by, severity_level) VALUES ('INSERT', 'employees', 1, 'system', 'LOW');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by, severity_level) VALUES ('UPDATE', 'projects', 1, 'admin', 'MEDIUM');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by, severity_level) VALUES ('INSERT', 'departments', 1, 'system', 'LOW');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by, severity_level) VALUES ('UPDATE', 'inventory_items', 1, 'manager', 'HIGH');
INSERT INTO audit_logs (action_type, table_name, row_id, changed_by, severity_level) VALUES ('INSERT', 'projects', 2, 'admin', 'LOW');

ALTER TABLE user_roles ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE supplier_contacts ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);

ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE inventory_items ADD COLUMN category VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

COMMIT;