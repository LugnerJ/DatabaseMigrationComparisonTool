DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id),
    phone_number VARCHAR(20)
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    hours_worked NUMERIC(5, 2),
    log_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    emp_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON work_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON work_logs TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, office_location, budget, description) VALUES ('Engineering', 'Building A', 500000, 'Software Development');
INSERT INTO departments (name, office_location, budget, description) VALUES ('Marketing', 'Building B', 200000, 'Public Relations');
INSERT INTO departments (name, office_location, budget, description) VALUES ('HR', 'Building C', 100000, 'Human Resources');
INSERT INTO departments (name, office_location, budget, description) VALUES ('Finance', 'Building D', 300000, 'Financial Operations');
INSERT INTO departments (name, office_location, budget, description) VALUES ('Legal', 'Building E', 150000, 'Legal Affairs');

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 90000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title, manager_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 75000, 'Junior Developer', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 2, 80000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title, manager_id) VALUES ('David', 'Davis', 'david@company.com', '2022-09-01', 3, 65000, 'HR Assistant', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Eve', 'Evans', 'eve@company.com', '2018-11-30', 4, 95000, 'Finance Manager');

INSERT INTO work_logs (emp_id, task_description, hours_worked, status) VALUES (1, 'Architecting migration', 8.5, 'Completed');
INSERT INTO work_logs (emp_id, task_description, hours_worked, status) VALUES (2, 'Implementing endpoints', 7.0, 'In Progress');
INSERT INTO work_logs (emp_id, task_description, hours_worked, status) VALUES (3, 'SEO Campaign', 6.5, 'Completed');
INSERT INTO work_logs (emp_id, task_description, hours_worked, status) VALUES (4, 'Onboarding process', 4.0, 'In Progress');
INSERT INTO work_logs (emp_id, task_description, hours_worked, status) VALUES (5, 'Quarterly Audit', 9.0, 'Completed');

INSERT INTO project_assignments (project_name, emp_id, start_date, end_date, priority_level) VALUES ('Alpha Project', 1, '2023-01-01', '2023-12-31', 1);
INSERT INTO project_assignments (project_name, emp_id, start_date, end_date, priority_level) VALUES ('Beta Project', 2, '2023-02-01', '2023-11-30', 2);
INSERT INTO project_assignments (project_name, emp_id, start_date, end_date, priority_level) VALUES ('Gamma Project', 3, '2023-03-01', '2023-09-30', 3);
INSERT INTO project_assignments (project_name, emp_id, start_date, end_date, priority_level) VALUES ('Delta Project', 4, '2023-04-01', '2023-08-31', 2);
INSERT INTO project_assignments (project_name, emp_id, start_date, end_date, priority_level) VALUES ('Epsilon Project', 5, '2023-05-01', '2023-07-31', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);

ALTER TABLE work_logs ADD COLUMN complexity_score INTEGER;
ALTER TABLE work_logs ADD COLUMN reviewed_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE work_logs ADD COLUMN project_id INTEGER;
ALTER TABLE work_logs ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE work_logs ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;

ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN requirements_doc_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN current_phase VARCHAR(50);