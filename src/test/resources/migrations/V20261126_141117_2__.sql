DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role VARCHAR(50),
    start_date DATE
);

CREATE TABLE users_audit (
    audit_id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    operation VARCHAR(20),
    operation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_audit TO app_admin;

GRANT SELECT ON departments TO app_read_only;
GRANT SELECT ON employee_details TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON project_assignments TO app_read_only;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Finance', 'Building E', 400000.00);

INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Junior Engineer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'HR Manager');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (104, 'David', 'Wilson', 'david@company.com', 3, '2022-06-10', 65000, 'Marketer');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, '2023-01-20', 75000, 'Sales Rep');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (501, 'Migration Project', '2023-01-01', '2023-12-31', 'In Progress', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (502, 'Security Audit', '2023-02-01', '2023-06-01', 'Completed', 101, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (503, 'Office Renovation', '2023-05-01', '2023-09-01', 'Planned', 103, 3);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN address TEXT;
ALTER TABLE employee_details ADD COLUMN city VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN technical_lead_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users_audit ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_audit ADD COLUMN user_agent TEXT;
ALTER TABLE users_audit ADD COLUMN schema_name VARCHAR(50);
ALTER TABLE users_audit ADD COLUMN table_name VARCHAR(50);
ALTER TABLE users_audit ADD COLUMN row_id INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN jira_ticket_link TEXT;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN points_value INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_time_of_day TIME;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hardware_allocated VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE users_audit ADD COLUMN session_id UUID;
ALTER TABLE users_audit ADD COLUMN transaction_id BIGINT;
ALTER TABLE users_audit ADD COLUMN command_type VARCHAR(50);
ALTER TABLE users_audit ADD COLUMN application_name VARCHAR(100);
ALTER TABLE users_audit ADD COLUMN server_hostname VARCHAR(100);