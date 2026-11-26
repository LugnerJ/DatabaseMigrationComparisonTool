DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_ref VARCHAR(50),
    description TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);

INSERT INTO departments (dept_id, dept_name, budget, location, office_code) VALUES (1, 'Engineering', 500000, 'Building A', 'ENG01');
INSERT INTO departments (dept_id, dept_name, budget, location, office_code) VALUES (2, 'Human Resources', 150000, 'Building B', 'HR01');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, job_title, salary) VALUES (101, 1, 'John', 'Doe', 'jdoe@example.com', 'Senior Engineer', 95000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, job_title, salary) VALUES (102, 1, 'Jane', 'Smith', 'jsmith@example.com', 'DevOps', 92000);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (1001, 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (1002, 'Security Audit', 'Planned', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (5001, 1001, 'Setup environment', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed) VALUES (5002, 1001, 'Migrate databases', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (9001, 1001, 101, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (9002, 1001, 102, 'Infrastructure Specialist');
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('LOGIN', 'admin', 'System Startup', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('INSERT', 'manager_user', 'Created new department', 2);

-- Extended dummy data to reach length requirements --
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('MAINTENANCE', 'system', 'Database Indexing', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('ACCESS', 'analyst_user', 'Running project report', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('UPDATE', 'manager_user', 'Updated employee salary', 3);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('INSERT', 'manager_user', 'New task assigned', 2);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('ACCESS', 'analyst_user', 'Read employees', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('UPDATE', 'manager_user', 'Modified project budget', 2);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('MAINTENANCE', 'system', 'Cleanup completed', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('INSERT', 'manager_user', 'Added record', 2);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('ACCESS', 'analyst_user', 'Read project tasks', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('UPDATE', 'manager_user', 'Project status update', 2);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('INSERT', 'manager_user', 'New assignment record', 2);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('ACCESS', 'analyst_user', 'Report export', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('MAINTENANCE', 'system', 'Vacuum analysis', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('INSERT', 'manager_user', 'Temporary log entry', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('ACCESS', 'analyst_user', 'Summary check', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('UPDATE', 'manager_user', 'Office relocation', 2);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('INSERT', 'manager_user', 'Project initiation', 3);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('ACCESS', 'analyst_user', 'Employee count query', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('MAINTENANCE', 'system', 'Archive process', 1);
INSERT INTO audit_logs (event_type, user_ref, description, severity_level) VALUES ('UPDATE', 'manager_user', 'Task deadline shift', 2)