DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    head_of_dept VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    region_code INTEGER,
    office_floor INTEGER,
    contact_email VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    status VARCHAR(20),
    manager_id INTEGER,
    years_of_service INTEGER,
    bonus_percentage NUMERIC(5,2),
    work_phone VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    due_date DATE,
    created_at TIMESTAMP,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_status VARCHAR(50),
    tags VARCHAR(200),
    is_milestone BOOLEAN
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_ts TIMESTAMP,
    is_private BOOLEAN
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    user_id INTEGER,
    event_time TIMESTAMP,
    affected_table VARCHAR(100),
    row_id INTEGER,
    details TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    severity_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    role_assigned VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    is_lead BOOLEAN,
    approval_status VARCHAR(50),
    notes TEXT
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(3);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT INSERT, UPDATE ON tasks TO manager_role;
GRANT INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT ON audit_logs TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'HR', 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2);
INSERT INTO tasks (task_id, project_name, assigned_to, priority_level) VALUES (1, 'Cloud Migration', 101, 1);
INSERT INTO tasks (task_id, project_name, assigned_to, priority_level) VALUES (2, 'Policy Audit', 102, 2);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned) VALUES (1, 101, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_assigned) VALUES (2, 102, 2, 'Compliance Officer');
INSERT INTO audit_logs (log_id, event_type, user_id, event_time) VALUES (1, 'LOGIN', 101, CURRENT_TIMESTAMP);
INSERT INTO audit_logs (log_id, event_type, user_id, event_time) VALUES (2, 'DATA_MOD', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, commenter_id, content) VALUES (1, 1, 101, 'Started migration');
INSERT INTO task_comments (comment_id, task_id, commenter_id, content) VALUES (2, 2, 102, 'Reviewing policies');