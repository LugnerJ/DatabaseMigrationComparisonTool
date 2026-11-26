DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    internal_code CHAR(10),
    region_id INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(150),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    emergency_contact VARCHAR(255),
    employment_status VARCHAR(50)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completion_date TIMESTAMP,
    status VARCHAR(50),
    category VARCHAR(50),
    assigned_by VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    cost_center VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE,
    supervisor_approval_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identifier VARCHAR(100),
    affected_table VARCHAR(100),
    record_id INTEGER,
    change_summary TEXT,
    severity_level INTEGER,
    ip_address VARCHAR(45),
    session_id VARCHAR(100)
);

CREATE ROLE analyst_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO reporting_user;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON employee_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN secondary_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_group VARCHAR(100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN skill_set TEXT;

ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employee_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN version_tag VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN penalty_clause_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_reference_number VARCHAR(100);

ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN processed_status VARCHAR(20);

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 5000000.00, 'New York', 'John Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Human Resources', 1500000.00, 'Chicago', 'Jane Doe');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 2500000.00, 'San Francisco', 'Robert Brown');

INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Johnson', 'alice@company.com', 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Smith', 'bob@company.com', 'Junior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Charlie', 'Davis', 'charlie@company.com', 'HR Specialist');

INSERT INTO employee_tasks (employee_id, task_name, priority, status) VALUES (1, 'Refactor Auth Module', 1, 'In Progress');
INSERT INTO employee_tasks (employee_id, task_name, priority, status) VALUES (2, 'Database Indexing', 2, 'Pending');
INSERT INTO employee_tasks (employee_id, task_name, priority, status) VALUES (3, 'Policy Review', 3, 'Completed');

INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (1, 'Alpha', 120);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (1, 'Beta', 80);
INSERT INTO project_assignments (employee_id, project_name, hours_allocated) VALUES (2, 'Alpha', 160);

INSERT INTO audit_logs (event_type, user_identifier, affected_table) VALUES ('TABLE_CREATE', 'admin', 'departments');
INSERT INTO audit_logs (event_type, user_identifier, affected_table) VALUES ('TABLE_CREATE', 'admin', 'employees');
INSERT INTO audit_logs (event_type, user_identifier, affected_table) VALUES ('USER_CREATE', 'admin', 'reporting_user');

ALTER TABLE departments ADD COLUMN extra_info_1 TEXT;
ALTER TABLE departments ADD COLUMN extra_info_2 TEXT;
ALTER TABLE departments ADD COLUMN extra_info_3 TEXT;
ALTER TABLE departments ADD COLUMN extra_info_4 TEXT;
ALTER TABLE departments ADD COLUMN extra_info_5 TEXT;

ALTER TABLE employees ADD COLUMN extra_val_1 INTEGER;
ALTER TABLE employees ADD COLUMN extra_val_2 INTEGER;
ALTER TABLE employees ADD COLUMN extra_val_3 INTEGER;
ALTER TABLE employees ADD COLUMN extra_val_4 INTEGER;
ALTER TABLE employees ADD COLUMN extra_val_5 INTEGER;

UPDATE departments SET location = 'Remote' WHERE name = 'Marketing';
UPDATE employees SET salary = 95000 WHERE job_title = 'Senior Developer';
UPDATE employee_tasks SET priority = 1 WHERE priority = 0;
UPDATE project_assignments SET is_billable = TRUE WHERE project_name = 'Alpha';
UPDATE audit_logs SET severity_level = 1 WHERE event_type = 'USER_CREATE';

GRANT ALL ON departments TO reporting_user;
GRANT ALL ON employees TO reporting_user;
GRANT ALL ON employee_tasks TO reporting_user;
GRANT ALL ON project_assignments TO reporting_user;
GRANT ALL ON audit_logs TO reporting_user;

CREATE TABLE schema_version_log (version_id SERIAL PRIMARY KEY, applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, migration_name VARCHAR(255));
INSERT INTO schema_version_log (migration_name) VALUES ('v1.0.0_initial_schema');