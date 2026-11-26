DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER DEFAULT 1,
    department_id INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);

ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billed BOOLEAN;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO departments (dept_name, location, budget_limit, building_code, floor_number, is_remote_friendly) VALUES ('Engineering', 'Building A', 500000.00, 'A1', 1, TRUE);
INSERT INTO departments (dept_name, location, budget_limit, building_code, floor_number, is_remote_friendly) VALUES ('Research', 'Building B', 750000.00, 'B2', 2, FALSE);

INSERT INTO employees (first_name, last_name, email, department_id, phone_number, office_room, internal_rank) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '555-0101', 'Room 101', 'Senior');
INSERT INTO employees (first_name, last_name, email, department_id, phone_number, office_room, internal_rank) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, '555-0202', 'Room 202', 'Lead');

INSERT INTO projects (project_name, start_date, deadline, manager_id, status, progress_percentage, priority_level) VALUES ('Alpha Phase', '2023-01-01', '2024-01-01', 1, 'active', 25, 'High');

INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours, assignee_id, description) VALUES (1, 'Initial Setup', 1, 40, 1, 'Setting up the environment');

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_project_manager ON projects(manager_id);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN external_tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN complexity_factor REAL;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score REAL;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);