DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS internal_configurations;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS security_tokens;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS storage_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500),
    description TEXT,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20)
);

CREATE TABLE user_projects (
    rel_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    meta_id INTEGER REFERENCES project_metadata(meta_id),
    assigned_role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    meta_id INTEGER REFERENCES project_metadata(meta_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score SMALLINT
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE internal_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    is_encrypted BOOLEAN,
    last_updated TIMESTAMP
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50),
    access_level INTEGER
);

CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    token_string TEXT,
    expiry_date TIMESTAMP
);

CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    legal_name VARCHAR(255),
    tax_id VARCHAR(50),
    contact_email VARCHAR(255),
    tier_level SMALLINT
);

CREATE TABLE storage_locations (
    loc_id SERIAL PRIMARY KEY,
    room_number VARCHAR(20),
    building_code VARCHAR(20),
    is_climate_controlled BOOLEAN
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    loc_id INTEGER REFERENCES storage_locations(loc_id),
    item_name VARCHAR(255),
    quantity_on_hand INTEGER,
    last_restock_date DATE
);

INSERT INTO company_departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO company_departments (dept_name, dept_code) VALUES ('Operations', 'OPS');

ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE client_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE system_audit_logs ADD COLUMN session_id UUID;
ALTER TABLE inventory_items ADD COLUMN category_tag VARCHAR(50);

GRANT SELECT ON company_departments TO analyst_user;
GRANT SELECT, INSERT ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON client_profiles TO analyst_user;
GRANT SELECT, INSERT ON system_audit_logs TO manager_user;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_project_meta_status ON project_metadata(status_code);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_inventory_item_name ON inventory_items(item_name);

INSERT INTO system_audit_logs (action_type, target_table, performed_by) VALUES ('MIGRATION_INIT', 'ALL', 'SYSTEM_ADMIN');

INSERT INTO internal_configurations (config_key, config_value, is_encrypted, last_updated) VALUES ('APP_NAME', 'EnterpriseManager', FALSE, CURRENT_TIMESTAMP);
INSERT INTO internal_configurations (config_key, config_value, is_encrypted, last_updated) VALUES ('RETENTION_DAYS', '365', FALSE, CURRENT_TIMESTAMP);

INSERT INTO user_roles (role_name, access_level) VALUES ('ADMIN', 10);
INSERT INTO user_roles (role_name, access_level) VALUES ('EDITOR', 5);
INSERT INTO user_roles (role_name, access_level) VALUES ('VIEWER', 1);

INSERT INTO storage_locations (room_number, building_code, is_climate_controlled) VALUES ('101', 'B1', TRUE);
INSERT INTO storage_locations (room_number, building_code, is_climate_controlled) VALUES ('102', 'B1', FALSE);

INSERT INTO inventory_items (loc_id, item_name, quantity_on_hand, category_tag) VALUES (1, 'Server Rack', 15, 'HARDWARE');
INSERT INTO inventory_items (loc_id, item_name, quantity_on_hand, category_tag) VALUES (2, 'Office Chair', 50, 'FURNITURE');

INSERT INTO project_metadata (project_title, description, priority_level, status_code) VALUES ('System Audit', 'Auditing internal processes', 1, 'ACTIVE');

INSERT INTO employees (dept_id, first_name, last_name, email, seniority_level) VALUES (1, 'Jane', 'Doe', 'jdoe@example.com', 3);
INSERT INTO employees (dept_id, first_name, last_name, email, seniority_level) VALUES (2, 'John', 'Smith', 'jsmith@example.com', 2);

INSERT INTO project_tasks (meta_id, task_name, due_date, is_completed, complexity_score, priority_label) VALUES (1, 'Database Cleanup', '2024-12-31', FALSE, 5, 'HIGH');
INSERT INTO project_tasks (meta_id, task_name, due_date, is_completed, complexity_score, priority_label) VALUES (1, 'Security Review', '2024-11-30', FALSE, 8, 'CRITICAL');

INSERT INTO client_profiles (legal_name, tax_id, contact_email, tier_level) VALUES ('ACME Corp', 'TX12345', 'contact@acme.com', 1);
INSERT INTO client_profiles (legal_name, tax_id, contact_email, tier_level) VALUES ('Globex', 'TX67890', 'info@globex.com', 2);

INSERT INTO user_projects (emp_id, meta_id, assigned_role, hours_allocated) VALUES (1, 1, 'Lead', 120);

ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN request_source VARCHAR(100);
ALTER TABLE internal_configurations ADD COLUMN description TEXT;
ALTER TABLE user_roles ADD COLUMN permissions_scope VARCHAR(255);
ALTER TABLE client_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE storage_locations ADD COLUMN max_capacity INTEGER;

INSERT INTO system_audit_logs (action_type, target_table, performed_by) VALUES ('MIGRATION_COMPLETE', 'ALL', 'SYSTEM_ADMIN');