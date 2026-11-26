DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    performance_rating INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    executed_by VARCHAR(50),
    table_name VARCHAR(50),
    previous_value TEXT,
    new_value TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (2, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (4, 'Sales', 'Austin', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_limit) VALUES (5, 'Research', 'Boston', 600000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_rating) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Developer', 5);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_rating) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000, 'Developer', 4);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_rating) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000, 'Designer', 4);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_rating) VALUES (104, 3, 'Diana', 'Prince', 'diana@company.com', '2022-06-12', 70000, 'Recruiter', 5);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_rating) VALUES (105, 4, 'Evan', 'Wright', 'evan@company.com', '2023-01-10', 65000, 'Agent', 3);

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, status) VALUES (1, 101, 'Apollo', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, status) VALUES (2, 102, 'Apollo', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, status) VALUES (3, 103, 'Branding', '2023-02-01', '2023-06-01', 'Complete');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, status) VALUES (4, 104, 'Hiring', '2023-03-01', '2024-03-01', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, status) VALUES (5, 105, 'Sales Surge', '2023-04-01', '2023-09-01', 'Active');

INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('INIT', 'admin', 'departments', NULL, 'Created initial schema');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('INIT', 'admin', 'employees', NULL, 'Created initial dataset');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('INIT', 'admin', 'project_assignments', NULL, 'Created assignment data');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('SETUP', 'admin', 'roles', 'none', 'Created analyst_user');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('SETUP', 'admin', 'roles', 'none', 'Created manager_user');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN manager_notes TEXT;

UPDATE employees SET middle_name = 'X' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Y' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Z' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET city = 'New York' WHERE emp_id = 101;
UPDATE employees SET city = 'New York' WHERE emp_id = 102;
UPDATE employees SET city = 'San Francisco' WHERE emp_id = 103;
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'RND' WHERE dept_id = 5;

INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('UPDATE', 'admin', 'employees', 'null', 'Added extra columns');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('UPDATE', 'admin', 'departments', 'null', 'Added internal codes');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('UPDATE', 'admin', 'project_assignments', 'null', 'Added tracking metrics');

ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN deliverables TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN tag_list TEXT;

UPDATE departments SET floor_number = 5 WHERE dept_id = 1;
UPDATE departments SET floor_number = 2 WHERE dept_id = 2;
UPDATE departments SET floor_number = 1 WHERE dept_id = 3;
UPDATE departments SET floor_number = 4 WHERE dept_id = 4;
UPDATE departments SET floor_number = 3 WHERE dept_id = 5;
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_id = 1;
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_id = 2;
UPDATE departments SET is_remote_friendly = FALSE WHERE dept_id = 3;
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_id = 4;
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_id = 5;

INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Finalized migration');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'All tables updated');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Audit completed');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Ready for production');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Tables indexed');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Schema consistent');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Permissions verified');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Cleanup finished');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Exit routine');
INSERT INTO audit_logs (event_type, executed_by, table_name, previous_value, new_value) VALUES ('MAINTENANCE', 'admin', 'system', 'clean', 'Success');