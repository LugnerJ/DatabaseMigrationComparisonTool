DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    hq_address VARCHAR(500),
    contact_email VARCHAR(255),
    website_url VARCHAR(255)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    head_of_department VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP,
    completion_date TIMESTAMP,
    description TEXT,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    project_code VARCHAR(50),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    resource_type VARCHAR(50),
    billing_rate INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON companies TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO companies (name, industry, established_date, tax_identifier, hq_address, contact_email) VALUES ('Tech Corp', 'Software', '2000-01-01', 'TX-12345', '123 Main St', 'hr@techcorp.com');
INSERT INTO departments (company_id, name, budget, location_code) VALUES (1, 'Engineering', 5000000.00, 'ENG-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'jdoe@techcorp.com', '2020-05-15', 85000, 'Developer');
INSERT INTO tasks (employee_id, title, priority_level, estimated_hours, description) VALUES (1, 'Database Migration', 1, 40, 'Perform migration of legacy data');
INSERT INTO project_assignments (task_id, project_code, allocation_percentage, start_date, resource_type, billing_rate) VALUES (1, 'PRJ-99', 100, '2023-10-01', 'FullTime', 150);

INSERT INTO companies (name, industry, established_date, tax_identifier, hq_address, contact_email) VALUES ('Data Solutions', 'Analysis', '2010-02-15', 'TX-67890', '456 Oak Ave', 'info@datasol.com');
INSERT INTO departments (company_id, name, budget, location_code) VALUES (2, 'Analytics', 2500000.00, 'ANA-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jsmith@datasol.com', '2021-08-20', 92000, 'Data Scientist');
INSERT INTO tasks (employee_id, title, priority_level, estimated_hours, description) VALUES (2, 'Model Training', 2, 80, 'Train machine learning models');
INSERT INTO project_assignments (task_id, project_code, allocation_percentage, start_date, resource_type, billing_rate) VALUES (2, 'PRJ-100', 50, '2023-11-01', 'Contractor', 200);

INSERT INTO companies (name, industry, established_date, tax_identifier, hq_address, contact_email) VALUES ('Cloud Infra', 'Infrastructure', '2015-06-10', 'TX-11223', '789 Pine Rd', 'admin@cloudinfra.com');
INSERT INTO departments (company_id, name, budget, location_code) VALUES (3, 'Ops', 3000000.00, 'OPS-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Robert', 'Brown', 'rbrown@cloudinfra.com', '2019-03-12', 78000, 'SysAdmin');
INSERT INTO tasks (employee_id, title, priority_level, estimated_hours, description) VALUES (3, 'Server Patching', 1, 20, 'System critical security updates');
INSERT INTO project_assignments (task_id, project_code, allocation_percentage, start_date, resource_type, billing_rate) VALUES (3, 'PRJ-101', 100, '2023-12-01', 'FullTime', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN invoice_status VARCHAR(50);
ALTER TABLE companies ADD COLUMN region VARCHAR(50);

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE employees SET office_phone = '555-0101' WHERE employee_id = 1;
UPDATE tasks SET severity_score = 10 WHERE task_id = 1;
UPDATE tasks SET is_flagged = TRUE WHERE task_id = 1;
UPDATE departments SET internal_code = 'D-001' WHERE department_id = 1;
UPDATE project_assignments SET invoice_status = 'Pending' WHERE assignment_id = 1;
UPDATE companies SET region = 'North' WHERE company_id = 1;

UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 2;
UPDATE employees SET office_phone = '555-0102' WHERE employee_id = 2;
UPDATE tasks SET severity_score = 8 WHERE task_id = 2;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 2;
UPDATE departments SET internal_code = 'D-002' WHERE department_id = 2;
UPDATE project_assignments SET invoice_status = 'Paid' WHERE assignment_id = 2;
UPDATE companies SET region = 'South' WHERE company_id = 2;

UPDATE employees SET middle_name = 'James' WHERE employee_id = 3;
UPDATE employees SET office_phone = '555-0103' WHERE employee_id = 3;
UPDATE tasks SET severity_score = 5 WHERE task_id = 3;
UPDATE tasks SET is_flagged = FALSE WHERE task_id = 3;
UPDATE departments SET internal_code = 'D-003' WHERE department_id = 3;
UPDATE project_assignments SET invoice_status = 'Pending' WHERE assignment_id = 3;
UPDATE companies SET region = 'East' WHERE company_id = 3;

DELETE FROM project_assignments WHERE assignment_id = 0;
DELETE FROM tasks WHERE task_id = 0;
DELETE FROM employees WHERE employee_id = 0;
DELETE FROM departments WHERE department_id = 0;
DELETE FROM companies WHERE company_id = 0;

SELECT * FROM companies;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM tasks;
SELECT * FROM project_assignments;