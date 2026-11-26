DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    budget_allocated INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_name VARCHAR(50),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action_type VARCHAR(20),
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (dept_id, dept_name, dept_code, budget, is_active) VALUES (1, 'Engineering', 'ENG', 500000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, dept_code, budget, is_active) VALUES (2, 'Marketing', 'MKT', 250000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, dept_code, budget, is_active) VALUES (3, 'Human Resources', 'HR', 100000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, dept_code, budget, is_active) VALUES (4, 'Operations', 'OPS', 300000.00, TRUE);
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 'active');
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 82000, 1, 'active');
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 70000, 2, 'active');
INSERT INTO employee_details (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-05-01', 88000, 4, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_allocated) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 150000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_allocated) VALUES (502, 'New Website', '2023-06-01', '2023-11-30', 2, 102, 75000);
INSERT INTO project_tasks (task_id, project_id, task_title, description, assigned_to, due_date, is_completed) VALUES (1001, 501, 'Setup Servers', 'Provision production environment', 101, '2023-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_title, description, assigned_to, due_date, is_completed) VALUES (1002, 501, 'Data Sync', 'Migrate user databases', 102, '2023-03-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_title, description, assigned_to, due_date, is_completed) VALUES (1003, 502, 'UI Design', 'Create mobile responsive layout', 103, '2023-07-15', FALSE);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employee_details ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN termination_date DATE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE employee_details ADD COLUMN education_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN event_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE employee_details ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time INTEGER;
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(15);
ALTER TABLE employee_details ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN leave_balance INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN host_name VARCHAR(100)