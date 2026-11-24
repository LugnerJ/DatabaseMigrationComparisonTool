DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS audit_manager_role;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    department_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    item_name VARCHAR(255),
    stock_count INTEGER DEFAULT 0,
    warehouse_location VARCHAR(100),
    last_restock TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    severity_level INTEGER,
    recorded_by VARCHAR(100)
);

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_manager_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_logs TO service_user_app;

GRANT SELECT, UPDATE ON audit_trails TO audit_manager_role;
GRANT SELECT ON employees TO audit_manager_role;
GRANT SELECT ON departments TO audit_manager_role;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(30);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);

ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN secretary_id INTEGER;

ALTER TABLE inventory_items ADD COLUMN category VARCHAR(100);
ALTER TABLE inventory_items ADD COLUMN supplier_id INTEGER;
ALTER TABLE inventory_items ADD COLUMN minimum_stock_level INTEGER;
ALTER TABLE inventory_items ADD COLUMN is_fragile BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN dimensions_cm VARCHAR(50);

ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN application_version VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN environment_name VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN risk_score INTEGER;

ALTER TABLE project_logs ADD COLUMN transaction_id UUID;
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE project_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_logs ADD COLUMN feature_flag_status BOOLEAN;

INSERT INTO departments (dept_name, location_city, budget) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO departments (dept_name, location_city, budget) VALUES ('HR', 'Munich', 150000.00);
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO projects (project_name, project_status) VALUES ('Database Migration Phase 1', 'IN_PROGRESS');