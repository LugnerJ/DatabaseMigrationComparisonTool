DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_limit DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    head_of_department VARCHAR(100),
    dept_code CHAR(5)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_remote BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(150),
    emergency_contact VARCHAR(255),
    social_security_num VARCHAR(20)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority_level INTEGER,
    deadline TIMESTAMP,
    status_code VARCHAR(20),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    review_required BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES employee_tasks(task_id),
    project_code VARCHAR(50),
    start_date DATE,
    end_date DATE,
    billing_rate NUMERIC(12, 2),
    manager_id INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    notes TEXT,
    phase_tag VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT,
    affected_row_id INTEGER,
    severity_level VARCHAR(20),
    request_id VARCHAR(50)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employee_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN manager_review_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN machine_hostname VARCHAR(255);

INSERT INTO departments (dept_id, dept_name, budget_limit, office_location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget_limit, office_location) VALUES (2, 'Human Resources', 150000.00, 'Building B');
INSERT INTO employees (full_name, email, salary_grade, dept_id, job_title) VALUES ('John Doe', 'john.doe@corp.com', 5, 1, 'Senior Developer');
INSERT INTO employees (full_name, email, salary_grade, dept_id, job_title) VALUES ('Jane Smith', 'jane.smith@corp.com', 6, 1, 'Tech Lead');
INSERT INTO employee_tasks (emp_id, task_description, priority_level, status_code) VALUES (1, 'Optimize database queries', 1, 'IN_PROGRESS');
INSERT INTO employee_tasks (emp_id, task_description, priority_level, status_code) VALUES (2, 'Design architecture', 1, 'NOT_STARTED');
INSERT INTO project_assignments (task_id, project_code, billing_rate, completion_percentage) VALUES (1, 'PROJ-101', 150.00, 25.5);
INSERT INTO project_assignments (task_id, project_code, billing_rate, completion_percentage) VALUES (2, 'PROJ-102', 200.00, 0.0);
INSERT INTO audit_logs (table_name, action_type, executed_by, severity_level) VALUES ('employees', 'INSERT', 'admin', 'INFO');
INSERT INTO audit_logs (table_name, action_type, executed_by, severity_level) VALUES ('departments', 'INSERT', 'admin', 'INFO');

ALTER TABLE employees ALTER COLUMN full_name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_tasks ALTER COLUMN task_description SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN project_code SET DATA TYPE VARCHAR(100);
ALTER TABLE audit_logs ALTER COLUMN action_type SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN is_remote SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE employee_tasks ALTER COLUMN review_required SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN is_billable SET DEFAULT FALSE;
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DATA TYPE VARCHAR(50);