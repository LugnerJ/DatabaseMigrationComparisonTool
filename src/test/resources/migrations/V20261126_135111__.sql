DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    status VARCHAR(50)
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    performed_at TIMESTAMP,
    performed_by VARCHAR(100),
    affected_id INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 5000000.00, 'New York', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 1000000.00, 'San Francisco', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 2500000.00, 'Chicago', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 3000000.00, 'Austin', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Operations', 4000000.00, 'Seattle', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1, 'Senior Engineer', NULL);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 82000.00, 1, 'Junior Engineer', 101);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-10', 78000.00, 2, 'HR Manager', NULL);
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana@company.com', '2022-05-05', 85000.00, 3, 'Marketing Lead', NULL);
INSERT INTO employees VALUES (105, 'Edward', 'Frank', 'edward@company.com', '2023-08-12', 72000.00, 4, 'Sales Associate', 104);

INSERT INTO project_assignments VALUES (1001, 101, 'Cloud Migration', '2023-01-01', '2024-12-31', 100, 'Active');
INSERT INTO project_assignments VALUES (1002, 102, 'Security Patching', '2024-02-01', '2024-06-01', 50, 'Active');
INSERT INTO project_assignments VALUES (1003, 103, 'Employee Wellness', '2023-06-01', '2024-06-01', 25, 'Completed');
INSERT INTO project_assignments VALUES (1004, 104, 'Global Brand Refresh', '2024-01-15', '2025-01-15', 75, 'Active');
INSERT INTO project_assignments VALUES (1005, 105, 'Regional Sales Push', '2024-03-01', '2024-09-01', 100, 'Active');

INSERT INTO employee_performance VALUES (5001, 101, '2024-01-10', 5, 'Executive Board', 'Excellent performance on cloud migration.');
INSERT INTO employee_performance VALUES (5002, 102, '2024-01-15', 4, 'Alice Smith', 'Good technical contribution.');
INSERT INTO employee_performance VALUES (5003, 103, '2024-02-01', 3, 'CEO', 'Needs to improve recruitment speed.');
INSERT INTO employee_performance VALUES (5004, 104, '2024-02-10', 5, 'Executive Board', 'Outstanding marketing strategy.');
INSERT INTO employee_performance VALUES (5005, 105, '2024-03-05', 4, 'Diana Evans', 'Strong sales performance this quarter.');

INSERT INTO audit_logs VALUES (9001, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 101);
INSERT INTO audit_logs VALUES (9002, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 102);
INSERT INTO audit_logs VALUES (9003, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 103);
INSERT INTO audit_logs VALUES (9004, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 104);
INSERT INTO audit_logs VALUES (9005, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 105);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;

UPDATE departments SET contact_email = 'engineering@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'hr@company.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'marketing@company.com' WHERE dept_id = 3;
UPDATE departments SET contact_email = 'sales@company.com' WHERE dept_id = 4;
UPDATE departments SET contact_email = 'ops@company.com' WHERE dept_id = 5;

UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 1001;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 1002;
UPDATE project_assignments SET priority_level = 3 WHERE assignment_id = 1003;
UPDATE project_assignments SET priority_level = 1 WHERE assignment_id = 1004;
UPDATE project_assignments SET priority_level = 2 WHERE assignment_id = 1005;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);

UPDATE employee_performance SET self_assessment = 'I am satisfied with my progress' WHERE review_id = 5001;
UPDATE employee_performance SET self_assessment = 'Learning new systems' WHERE review_id = 5002;
UPDATE employee_performance SET self_assessment = 'Working on compliance' WHERE review_id = 5003;
UPDATE employee_performance SET self_assessment = 'Great team collaboration' WHERE review_id = 5004;
UPDATE employee_performance SET self_assessment = 'Exceeded targets' WHERE review_id = 5005;

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_performance ALTER COLUMN rating SET NOT NULL;