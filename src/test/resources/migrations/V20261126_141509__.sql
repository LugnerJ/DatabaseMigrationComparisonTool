DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS access_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50),
    action VARCHAR(100),
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 'ACTIVE');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 'ACTIVE');
INSERT INTO projects (project_id, dept_id, name, start_date, end_date, priority, budget_allocated) VALUES (500, 1, 'Alpha Migration', '2023-01-01', '2023-12-31', 1, 50000);
INSERT INTO project_tasks (task_id, project_id, task_name, description, deadline, is_completed) VALUES (1001, 500, 'Define Schema', 'Setup primary structure', '2023-02-01 12:00:00', TRUE);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT INSERT ON access_logs TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN compliance_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_owner VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE access_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE access_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE access_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE access_logs ADD COLUMN browser_info TEXT;
ALTER TABLE access_logs ADD COLUMN payload_summary TEXT;

INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'INITIAL_MIGRATION', 'INFO', 'REQ-001');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'TABLE_ALTERATION', 'INFO', 'REQ-002');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'USER_CREATION', 'INFO', 'REQ-003');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'PERMISSION_GRANT', 'INFO', 'REQ-004');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'SCHEMA_VALIDATION', 'INFO', 'REQ-005');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'INDEX_OPTIMIZATION', 'INFO', 'REQ-006');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'DATA_SEEDING', 'INFO', 'REQ-007');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'CLEANUP_TEMP', 'INFO', 'REQ-008');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'COMPLIANCE_CHECK', 'INFO', 'REQ-009');
INSERT INTO access_logs (user_name, action, severity_level, request_id) VALUES ('sys_admin', 'FINAL_COMMIT', 'INFO', 'REQ-010');