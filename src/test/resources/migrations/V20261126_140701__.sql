DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    job_title TEXT,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employee_profiles(emp_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT NOT NULL,
    table_name TEXT NOT NULL,
    record_id INTEGER,
    changed_by TEXT,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    allocation_percentage INTEGER DEFAULT 100
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employee_profiles TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_tasks TO app_user;
GRANT SELECT ON task_comments TO app_user;
GRANT INSERT ON task_comments TO app_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Legal', 'LGL');
INSERT INTO departments (dept_name, dept_code) VALUES ('Product', 'PRD');
INSERT INTO departments (dept_name, dept_code) VALUES ('Support', 'SPT');
INSERT INTO departments (dept_name, dept_code) VALUES ('IT', 'ITM');

INSERT INTO employee_profiles (dept_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-01');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2020-02-01');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, hire_date) VALUES (2, 'Bob', 'Brown', 'bob.brown@company.com', '2020-03-01');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, hire_date) VALUES (3, 'Alice', 'White', 'alice.white@company.com', '2020-04-01');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, hire_date) VALUES (4, 'Charlie', 'Black', 'charlie.black@company.com', '2020-05-01');

INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 50000.00, 'in-progress');
INSERT INTO projects (name, budget, status) VALUES ('Market Research', 25000.00, 'planned');
INSERT INTO projects (name, budget, status) VALUES ('Legacy System Cleanup', 10000.00, 'backlog');

INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Migrate DB', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (2, 3, 'Survey Creation', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (3, 1, 'Delete Old Servers', 3);

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'departments', 1, 'sysadmin');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'departments', 2, 'sysadmin');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'departments', 3, 'sysadmin');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'projects', 1, 'manager');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'projects', 2, 'manager');

ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE employee_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();