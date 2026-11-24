DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS reporting_service_app;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email_address TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    preferred_language TEXT DEFAULT 'en_US',
    security_clearance_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code TEXT UNIQUE NOT NULL,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_flag TEXT DEFAULT 'PLANNED'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    effort_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_type TEXT,
    allocated_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_metadata TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_app;

GRANT SELECT ON TABLE departments TO reporting_service_app;
GRANT SELECT ON TABLE employees TO reporting_service_app;
GRANT SELECT ON TABLE projects TO reporting_service_app;
GRANT SELECT ON TABLE project_tasks TO reporting_service_app;
GRANT SELECT ON TABLE project_assignments TO reporting_service_app;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE projects ADD COLUMN secondary_status TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN division_code TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;

INSERT INTO departments (department_name, office_location) VALUES ('Engineering', 'New York');
INSERT INTO employees (full_name, email_address) VALUES ('John Doe', 'john.doe@corp.com');
INSERT INTO projects (project_code, project_name, start_date) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1, 1, 'Database Schema Setup');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema initialized.');
INSERT INTO project_assignments (project_id, employee_id, role_type) VALUES (1, 1, 'Lead Architect');

CREATE INDEX idx_emp_email ON employees(email_address);
CREATE INDEX idx_proj_code ON projects(project_code);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_assignment_proj ON project_assignments(project_id);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_meta_emp ON users_metadata(employee_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_proj_status ON projects(status_flag);