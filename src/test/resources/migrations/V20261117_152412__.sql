DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    managed_by INTEGER,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    internal_id UUID DEFAULT gen_random_uuid(),
    short_name VARCHAR(10)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE,
    personal_email VARCHAR(255),
    office_phone VARCHAR(20),
    emergency_contact_name VARCHAR(200)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    budget_limit NUMERIC(15, 2),
    client_name VARCHAR(200),
    is_billable BOOLEAN DEFAULT TRUE,
    description TEXT,
    category_id INTEGER,
    phase_count INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    assigned_hours INTEGER,
    hourly_rate NUMERIC(10, 2)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(20),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    milestone_id INTEGER,
    dependency_task_id INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO migration_user;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code, short_name) VALUES ('Engineering', 'ENG-01', 'ENG');
INSERT INTO departments (name, code, short_name) VALUES ('Human Resources', 'HR-01', 'HR');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 'HR Manager');
INSERT INTO projects (id, project_name, status, owner_id) VALUES (1, 'Core System Upgrade', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Setup Environment', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Write Documentation', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Final Review', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Security Audit', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Deployment', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Monitoring', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'User Acceptance', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Bug Fixing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Optimization', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Refactoring', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Backups', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Logging', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Security Patching', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Cache Clearing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Asset Minification', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Image Compression', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Unit Testing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Integration Testing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'E2E Testing', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Manual Testing', 1);