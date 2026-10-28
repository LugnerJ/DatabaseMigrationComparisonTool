DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS warehouse_items;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS clients;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(100),
    config_value VARCHAR(500),
    is_active BOOLEAN
);

CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    key_name VARCHAR(100),
    value_data TEXT,
    updated_at TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location_name VARCHAR(255),
    capacity INTEGER
);

CREATE TABLE warehouse_items (
    item_id SERIAL PRIMARY KEY,
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    item_name VARCHAR(255),
    stock_count INTEGER
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    item_name VARCHAR(255),
    quantity INTEGER,
    reorder_level INTEGER
);

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    industry VARCHAR(100)
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    full_name VARCHAR(255),
    phone_number VARCHAR(50)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'In Progress');
INSERT INTO warehouses (location_name, capacity) VALUES ('North Hub', 1000);
INSERT INTO system_configurations (config_key, config_value, is_active) VALUES ('env', 'prod', TRUE);
INSERT INTO application_settings (key_name, value_data) VALUES ('theme', 'dark');
INSERT INTO clients (company_name, industry) VALUES ('Global Tech', 'Software');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE warehouse_items ADD COLUMN last_audit_date DATE;
ALTER TABLE clients ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE system_configurations ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE warehouses ALTER COLUMN capacity SET DEFAULT 0;
ALTER TABLE inventory_items ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE client_contacts ALTER COLUMN phone_number SET DEFAULT '000-000-0000';