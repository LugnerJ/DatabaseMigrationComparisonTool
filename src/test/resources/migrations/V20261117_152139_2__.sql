DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    salary_grade INTEGER,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    dependencies TEXT,
    tag_list TEXT[]
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN status_flag INTEGER;

ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);

INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Core software development');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Campaigns and Growth');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@example.com', 2);
INSERT INTO projects (title, status, manager_id) VALUES ('Legacy Migration', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Database Schema Setup');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Migration Scripting');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Data Validation');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Unit Testing');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Integration Testing');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Deploy to Staging');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Final Documentation');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Post-deployment Monitoring');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Client Handover');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Budget Reconciliation');