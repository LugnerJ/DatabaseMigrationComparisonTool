DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    job_title VARCHAR(50)
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    hours_worked NUMERIC(5, 2),
    log_date DATE DEFAULT CURRENT_DATE,
    verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Chicago', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Austin', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Research', 'Boston', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00, '2020-01-15', 1, 'Active', 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 92000.00, '2019-05-20', 1, 'Active', 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 60000.00, '2021-03-10', 2, 'Active', 'HR Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (104, 'Diana', 'Miller', 'diana@company.com', 75000.00, '2020-11-05', 3, 'Active', 'Sales Mgr');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (105, 'Edward', 'Wilson', 'edward@company.com', 95000.00, '2018-09-12', 5, 'Active', 'Scientist');

INSERT INTO work_logs (emp_id, task_description, hours_worked, log_date, verified) VALUES (101, 'Feature Development', 8.0, '2023-10-01', TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, log_date, verified) VALUES (101, 'Bug Fixing', 4.5, '2023-10-02', TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, log_date, verified) VALUES (102, 'System Architecture', 7.0, '2023-10-01', TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, log_date, verified) VALUES (103, 'Payroll Processing', 6.0, '2023-10-01', FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, log_date, verified) VALUES (104, 'Client Meeting', 3.0, '2023-10-02', TRUE);

INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (101, 'Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (102, 'Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (105, 'Beta', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (104, 'Gamma', '2023-09-01', '2023-12-01', 3);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (103, 'Delta', '2023-10-01', '2023-10-31', 4);

ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN project_id INTEGER;
ALTER TABLE work_logs ADD COLUMN approver_id INTEGER;
ALTER TABLE work_logs ADD COLUMN comment TEXT;
ALTER TABLE work_logs ADD COLUMN entry_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN stage VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN deliverables TEXT;

UPDATE employees SET manager_id = 102 WHERE emp_id = 101;
UPDATE employees SET manager_id = 102 WHERE emp_id = 105;
UPDATE employees SET skill_level = 'Senior' WHERE salary > 90000;
UPDATE employees SET skill_level = 'Junior' WHERE salary <= 90000;
UPDATE employees SET bonus_percentage = 10.00 WHERE job_title = 'Lead Dev';
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'RSH-01' WHERE dept_id = 5;
UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE departments SET region = 'West' WHERE dept_id = 2;
UPDATE departments SET region = 'Midwest' WHERE dept_id = 3;
UPDATE departments SET region = 'South' WHERE dept_id = 4;
UPDATE departments SET region = 'East' WHERE dept_id = 5;
UPDATE work_logs SET entry_mode = 'Manual' WHERE log_id = 1;
UPDATE work_logs SET entry_mode = 'Automated' WHERE log_id > 1;
UPDATE project_assignments SET stage = 'Initiation' WHERE priority_level = 1;
UPDATE project_assignments SET stage = 'Planning' WHERE priority_level = 2;
UPDATE project_assignments SET stage = 'Execution' WHERE priority_level > 2;
UPDATE project_assignments SET budget_allocated = 50000.00 WHERE project_name = 'Alpha';
UPDATE project_assignments SET budget_allocated = 25000.00 WHERE project_name = 'Beta';
UPDATE project_assignments SET budget_allocated = 10000.00 WHERE project_name = 'Gamma';
UPDATE project_assignments SET budget_allocated = 5000.00 WHERE project_name = 'Delta';

CREATE TABLE audit_trail (
    event_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(50)
);

INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('work_logs', 'INSERT', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('employees', 'UPDATE', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('departments', 'UPDATE', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('work_logs', 'UPDATE', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('employees', 'DELETE', 'admin');
INSERT INTO audit_trail (table_name, action, user_identity) VALUES ('departments', 'DELETE', 'admin');

CREATE TABLE office_locations (
    office_id SERIAL PRIMARY KEY,
    office_code VARCHAR(10),
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    capacity INTEGER
);

INSERT INTO office_locations (office_code, address_line1, city, capacity) VALUES ('NYC', '1st Ave', 'New York', 200);
INSERT INTO office_locations (office_code, address_line1, city, capacity) VALUES ('SFO', 'Market St', 'San Francisco', 150);
INSERT INTO office_locations (office_code, address_line1, city, capacity) VALUES ('CHI', 'Michigan Ave', 'Chicago', 100);
INSERT INTO office_locations (office_code, address_line1, city, capacity) VALUES ('AUS', 'Congress Ave', 'Austin', 80);
INSERT INTO office_locations (office_code, address_line1, city, capacity) VALUES ('BOS', 'Main St', 'Boston', 120);

CREATE TABLE certifications (
    cert_id SERIAL PRIMARY KEY,
    cert_name VARCHAR(100),
    issue_date DATE,
    expiry_date DATE,
    emp_id INTEGER
);

INSERT INTO certifications (cert_name, issue_date, expiry_date, emp_id) VALUES ('AWS Certified', '2023-01-01', '2026-01-01', 101);
INSERT INTO certifications (cert_name, issue_date, expiry_date, emp_id) VALUES ('PMP', '2022-05-01', '2025-05-01', 102);
INSERT INTO certifications (cert_name, issue_date, expiry_date, emp_id) VALUES ('SHRM', '2021-08-01', '2024-08-01', 103);
INSERT INTO certifications (cert_name, issue_date, expiry_date, emp_id) VALUES ('Sales Pro', '2023-02-01', '2026-02-01', 104);
INSERT INTO certifications (cert_name, issue_date, expiry_date, emp_id) VALUES ('PhD Science', '2017-06-01', '2099-12-31', 105);

ALTER TABLE certifications ADD COLUMN provider VARCHAR(100);
ALTER TABLE certifications ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE certifications ADD COLUMN notes TEXT;
ALTER TABLE certifications ADD COLUMN verified_by_hr BOOLEAN DEFAULT FALSE;
ALTER TABLE certifications ADD COLUMN registration_number VARCHAR(50);

UPDATE certifications SET provider = 'AWS' WHERE cert_name = 'AWS Certified';
UPDATE certifications SET provider = 'PMI' WHERE cert_name = 'PMP';
UPDATE certifications SET provider = 'SHRM' WHERE cert_name = 'SHRM';
UPDATE certifications SET provider = 'Salesforce' WHERE cert_name = 'Sales Pro';
UPDATE certifications SET provider = 'University' WHERE cert_name = 'PhD Science';

GRANT ALL PRIVILEGES ON TABLE office_locations TO manager_role;
GRANT ALL PRIVILEGES ON TABLE certifications TO manager_role;
GRANT ALL PRIVILEGES ON TABLE audit_trail TO manager_role;

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM work_logs;
SELECT * FROM project_assignments;
SELECT * FROM office_locations;
SELECT * FROM certifications;
SELECT * FROM audit_trail;