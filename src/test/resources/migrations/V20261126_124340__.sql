DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    activity_desc TEXT,
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    is_billable BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE
);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 82000, 'Active');
INSERT INTO work_logs (emp_id, activity_desc, hours_worked, log_date, is_billable) VALUES (101, 'System Architecture Review', 8.5, '2023-10-01', TRUE);
INSERT INTO work_logs (emp_id, activity_desc, hours_worked, log_date, is_billable) VALUES (102, 'Social Media Campaign', 6.0, '2023-10-01', FALSE);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31');
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON work_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(200);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN task_category VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN submission_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE work_logs ALTER COLUMN hours_worked SET DEFAULT 0.0;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments RENAME COLUMN location TO office_location;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE work_logs RENAME COLUMN activity_desc TO summary;
ALTER TABLE project_assignments RENAME COLUMN start_date TO project_start;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN elevator_access BOOLEAN;
ALTER TABLE departments ADD COLUMN cafeteria_access BOOLEAN;
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN error_log TEXT;
ALTER TABLE work_logs ADD COLUMN re_submitted BOOLEAN;
ALTER TABLE work_logs ADD COLUMN comment_field TEXT;
ALTER TABLE work_logs ADD COLUMN remote_work BOOLEAN;
ALTER TABLE work_logs ADD COLUMN device_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN archive_status BOOLEAN;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO manager_user;