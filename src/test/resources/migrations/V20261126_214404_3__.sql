DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS logs;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_level INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    priority_rank INTEGER
);

CREATE TABLE logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    entity_name VARCHAR(100),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON logs TO admin_user;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (4, 'Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_limit) VALUES (5, 'Sales', 'Building E', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 5, 'Software Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@example.com', 1, '2021-03-22', 4, 'DevOps');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@example.com', 2, '2019-11-05', 3, 'SEO Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (104, 'Diana', 'Evans', 'diana@example.com', 3, '2022-07-19', 2, 'Recruiter');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (105, 'Edward', 'Frank', 'edward@example.com', 4, '2018-05-30', 5, 'Accountant');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_rank) VALUES (1, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1000, 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_rank) VALUES (2, 102, 'Security Audit', '2023-02-01', '2023-06-01', 500, 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_rank) VALUES (3, 103, 'Social Media Campaign', '2023-03-15', '2023-09-15', 300, 3);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_rank) VALUES (4, 104, 'Hiring Drive', '2023-04-01', '2023-10-01', 200, 4);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, hours_allocated, priority_rank) VALUES (5, 105, 'Q3 Financial Report', '2023-07-01', '2023-08-01', 150, 5);

INSERT INTO logs (action_type, entity_name, description) VALUES ('CREATE', 'departments', 'Initialized department records');
INSERT INTO logs (action_type, entity_name, description) VALUES ('CREATE', 'employees', 'Initialized employee records');
INSERT INTO logs (action_type, entity_name, description) VALUES ('CREATE', 'project_assignments', 'Initialized assignment records');
INSERT INTO logs (action_type, entity_name, description) VALUES ('GRANT', 'admin_user', 'Granted full access to admin');
INSERT INTO logs (action_type, entity_name, description) VALUES ('GRANT', 'data_analyst', 'Granted read access to analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN internal_rate NUMERIC(10, 2);

ALTER TABLE logs ADD COLUMN user_responsible VARCHAR(50);
ALTER TABLE logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE logs ADD COLUMN category VARCHAR(50);
ALTER TABLE logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE logs ADD COLUMN ip_address VARCHAR(45);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE departments SET department_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET department_code = 'MKT' WHERE dept_id = 2;
UPDATE departments SET department_code = 'HR' WHERE dept_id = 3;
UPDATE departments SET department_code = 'FIN' WHERE dept_id = 4;
UPDATE departments SET department_code = 'SAL' WHERE dept_id = 5;

UPDATE project_assignments SET internal_rate = 150.00 WHERE assignment_id = 1;
UPDATE project_assignments SET internal_rate = 120.00 WHERE assignment_id = 2;
UPDATE project_assignments SET internal_rate = 100.00 WHERE assignment_id = 3;
UPDATE project_assignments SET internal_rate = 90.00 WHERE assignment_id = 4;
UPDATE project_assignments SET internal_rate = 200.00 WHERE assignment_id = 5;

UPDATE logs SET user_responsible = 'system_admin' WHERE log_id BETWEEN 1 AND 5;
UPDATE logs SET severity_level = 2 WHERE log_id = 4;
UPDATE logs SET category = 'DATABASE' WHERE log_id BETWEEN 1 AND 3;
UPDATE logs SET category = 'SECURITY' WHERE log_id BETWEEN 4 AND 5;
UPDATE logs SET application_version = '1.0.0' WHERE log_id BETWEEN 1 AND 5;