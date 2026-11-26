DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS document_versions;
DROP TABLE IF EXISTS documents;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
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
    description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    label VARCHAR(50)
);
CREATE TABLE documents (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    category_id INTEGER REFERENCES categories(id)
);
CREATE TABLE document_versions (
    id SERIAL PRIMARY KEY,
    document_id INTEGER REFERENCES documents(id),
    version_number INTEGER,
    content TEXT,
    created_by INTEGER REFERENCES employees(id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE configuration_settings (
    key_name VARCHAR(100) PRIMARY KEY,
    value_text VARCHAR(1000),
    is_enabled BOOLEAN
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON documents TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON document_versions TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON configuration_settings TO migration_app_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-01', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-02-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2019-05-10', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('David', 'Davis', 'david@example.com', 3, '2022-03-20', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Eve', 'Evans', 'eve@example.com', 4, '2023-01-10', 80000);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Project Alpha', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Project Beta', '2024-06-01', '2025-06-01', 2);
INSERT INTO categories (label) VALUES ('Internal');
INSERT INTO categories (label) VALUES ('Public');
INSERT INTO categories (label) VALUES ('Confidential');
INSERT INTO configuration_settings (key_name, value_text, is_enabled) VALUES ('max_connections', '100', TRUE);
INSERT INTO configuration_settings (key_name, value_text, is_enabled) VALUES ('timeout_seconds', '30', TRUE);
INSERT INTO configuration_settings (key_name, value_text, is_enabled) VALUES ('maintenance_mode', 'false', FALSE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE documents ADD COLUMN created_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE categories ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN username VARCHAR(100);
ALTER TABLE configuration_settings ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE documents ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE document_versions ADD COLUMN comment TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN effort_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);