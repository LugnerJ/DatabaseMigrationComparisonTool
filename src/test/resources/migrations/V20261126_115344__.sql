DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    start_date DATE,
    due_date DATE,
    completion_percentage INTEGER,
    description TEXT,
    notes TEXT,
    category VARCHAR(100),
    tags VARCHAR(255)
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    action_taken TEXT,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100),
    result_code INTEGER,
    duration_minutes INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255),
    is_lead BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON task_logs TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT manager_role TO dev_user;

INSERT INTO departments (name, budget, location, description) VALUES ('Engineering', 500000.00, 'Building A', 'Software development and infrastructure');
INSERT INTO departments (name, budget, location, description) VALUES ('Data Science', 300000.00, 'Building B', 'Analytics and machine learning');
INSERT INTO departments (name, budget, location, description) VALUES ('HR', 100000.00, 'Building C', 'Human resources management');
INSERT INTO departments (name, budget, location, description) VALUES ('Finance', 200000.00, 'Building D', 'Financial planning and reporting');
INSERT INTO departments (name, budget, location, description) VALUES ('Sales', 400000.00, 'Building E', 'Customer relations and sales');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Senior Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000.00, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 90000.00, 'Data Scientist');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Diana', 'Prince', 'diana@company.com', 92000.00, 'Analyst');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Edward', 'Norton', 'edward@company.com', 75000.00, 'HR Manager');

INSERT INTO tasks (employee_id, title, priority, category) VALUES (1, 'Refactor Database', 1, 'Development');
INSERT INTO tasks (employee_id, title, priority, category) VALUES (2, 'API Integration', 2, 'Development');
INSERT INTO tasks (employee_id, title, priority, category) VALUES (3, 'Run ML Model', 1, 'Data Science');
INSERT INTO tasks (employee_id, title, priority, category) VALUES (4, 'Quarterly Report', 3, 'Analytics');
INSERT INTO tasks (employee_id, title, priority, category) VALUES (5, 'Process Payroll', 1, 'Administrative');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN budget_impact NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN tools_used VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;

INSERT INTO task_logs (task_id, action_taken, performed_by, result_code) VALUES (1, 'Database migration started', 'admin', 0);
INSERT INTO task_logs (task_id, action_taken, performed_by, result_code) VALUES (2, 'API documentation updated', 'admin', 0);
INSERT INTO task_logs (task_id, action_taken, performed_by, result_code) VALUES (3, 'Model training initiated', 'admin', 0);
INSERT INTO task_logs (task_id, action_taken, performed_by, result_code) VALUES (4, 'Data aggregation complete', 'admin', 0);
INSERT INTO task_logs (task_id, action_taken, performed_by, result_code) VALUES (5, 'Payroll records verified', 'admin', 0);

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE employees SET seniority_level = 'Mid' WHERE salary <= 90000;
UPDATE employees SET remote_enabled = TRUE WHERE dept_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE tasks SET estimated_hours = 20 WHERE priority = 2;
UPDATE tasks SET estimated_hours = 10 WHERE priority = 3;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN regional_hq BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN board_representative VARCHAR(255);
ALTER TABLE departments ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'DS-01' WHERE name = 'Data Science';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';
UPDATE departments SET internal_code = 'FIN-01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'SAL-01' WHERE name = 'Sales';

ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_bracket VARCHAR(20);

UPDATE employees SET employee_type = 'Full-Time';
UPDATE employees SET password_reset_required = FALSE;
UPDATE employees SET failed_login_attempts = 0;
UPDATE employees SET account_locked = FALSE;

ALTER TABLE task_logs ADD COLUMN request_origin VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN error_message TEXT;
ALTER TABLE task_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE task_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE task_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE task_logs ADD COLUMN priority_level VARCHAR(20);

UPDATE task_logs SET priority_level = 'Normal';
UPDATE task_logs SET retry_count = 0;
UPDATE task_logs SET latency_ms = 0;

ALTER TABLE project_assignments ADD COLUMN external_contractor_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;

UPDATE project_assignments SET approval_status = 'Pending';
UPDATE project_assignments SET utilization_percentage = 100;
UPDATE project_assignments SET overtime_hours = 0;
UPDATE project_assignments SET training_required = FALSE;