DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS resource_allocations;
DROP TABLE IF EXISTS skill_levels;
DROP TABLE IF EXISTS system_metadata;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    description TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE TABLE resource_allocations (
    allocation_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(200),
    quantity INTEGER,
    project_id INTEGER REFERENCES projects(project_id)
);

CREATE TABLE skill_levels (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100),
    rating_scale INTEGER
);

CREATE TABLE system_metadata (
    meta_id SERIAL PRIMARY KEY,
    version_label VARCHAR(50),
    deployment_date TIMESTAMP,
    environment_tag VARCHAR(20)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id UUID;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE configuration_settings ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE configuration_settings ADD COLUMN created_by VARCHAR(100);
ALTER TABLE resource_allocations ADD COLUMN allocated_by VARCHAR(100);
ALTER TABLE resource_allocations ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE skill_levels ADD COLUMN category VARCHAR(50);
ALTER TABLE skill_levels ADD COLUMN min_years_required INTEGER;
ALTER TABLE system_metadata ADD COLUMN patch_level INTEGER;
ALTER TABLE system_metadata ADD COLUMN server_cluster_id VARCHAR(50);

INSERT INTO configuration_settings (setting_key, setting_value, description) VALUES ('MAX_CONN', '100', 'Maximum pool connections');
INSERT INTO configuration_settings (setting_key, setting_value, description) VALUES ('TIMEOUT', '30', 'Transaction timeout');
INSERT INTO configuration_settings (setting_key, setting_value, description) VALUES ('ENCODING', 'UTF8', 'Database encoding');
INSERT INTO skill_levels (skill_name, rating_scale, category) VALUES ('Java', 5, 'Programming');
INSERT INTO skill_levels (skill_name, rating_scale, category) VALUES ('SQL', 5, 'Database');
INSERT INTO skill_levels (skill_name, rating_scale, category) VALUES ('Project Management', 4, 'Management');
INSERT INTO system_metadata (version_label, deployment_date, environment_tag) VALUES ('v1.0.0', CURRENT_TIMESTAMP, 'PROD');
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 150000.00);