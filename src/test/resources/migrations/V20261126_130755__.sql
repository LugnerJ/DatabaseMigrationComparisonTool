DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_metrics;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255) NOT NULL,
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE employee_performance_metrics (
    metric_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    feedback_notes TEXT,
    reviewer_id INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(50),
    changed_by VARCHAR(50),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance_metrics TO application_user;
GRANT INSERT ON audit_logs TO application_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
GRANT SELECT ON employee_performance_metrics TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (1, 'Engineering', 5000000.00, 'NYC');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (2, 'Sales', 2000000.00, 'LON');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (3, 'HR', 1000000.00, 'TOK');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2019-05-20', 92000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', '2021-03-10', 75000.00, 2);

INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (101, 'Database Migration', 120, '2023-10-01', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (102, 'Cloud Transition', 200, '2023-11-15', 'active');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, status) VALUES (103, 'Market Expansion', 150, '2024-01-05', 'planned');

INSERT INTO employee_performance_metrics (emp_id, review_date, rating, feedback_notes, reviewer_id) VALUES (101, '2023-12-01', 5, 'Excellent performance', 999);
INSERT INTO employee_performance_metrics (emp_id, review_date, rating, feedback_notes, reviewer_id) VALUES (102, '2023-12-01', 4, 'Very good results', 999);

INSERT INTO audit_logs (event_type, target_table, changed_by, details) VALUES ('INITIALIZE', 'ALL', 'SYSTEM', 'Database structure initialized with default roles and data');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;

UPDATE departments SET internal_code = 'ENG_DEPT' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL_DEPT' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR_DEPT' WHERE dept_id = 3;

UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Jane' WHERE emp_id = 103;

UPDATE project_assignments SET priority_level = 'HIGH' WHERE assignment_id = 1;
UPDATE project_assignments SET priority_level = 'MEDIUM' WHERE assignment_id = 2;
UPDATE project_assignments SET priority_level = 'LOW' WHERE assignment_id = 3;

UPDATE audit_logs SET severity_level = 1 WHERE log_id = 1;

INSERT INTO audit_logs (event_type, target_table, changed_by, details, severity_level) VALUES ('ALTER_SCHEMA', 'ALL', 'DBA', 'Added metadata fields to core tables', 2);

-- Finalizing infrastructure configuration
INSERT INTO audit_logs (event_type, target_table, changed_by, details, severity_level) VALUES ('CONFIG_COMPLETED', 'ALL', 'DBA', 'Migration batch 1.0 successfully applied', 1);

-- Integrity check query
SELECT * FROM employees WHERE salary > 80000;
SELECT d.dept_name, COUNT(e.emp_id) FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.dept_name;
SELECT p.project_name, e.first_name FROM project_assignments p INNER JOIN employees e ON p.emp_id = e.emp_id;

-- Cleanup dummy metrics to ensure logic correctness
DELETE FROM employee_performance_metrics WHERE rating < 0;

-- Final verification of user count
SELECT count(*) FROM pg_user WHERE usename IN ('application_user', 'auditor_user');

-- Ending migration script with confirmation of current state
INSERT INTO audit_logs (event_type, target_table, changed_by, details, severity_level) VALUES ('MIGRATION_SUCCESS', 'N/A', 'SYSTEM', 'All operations executed without error', 1)