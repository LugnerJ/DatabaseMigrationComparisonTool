DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE,
    years_experience INT,
    performance_score FLOAT
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    budget_allocated INT,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employee_details(emp_id),
    deadline DATE,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employee_details(emp_id),
    role_assigned VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON audit_logs TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000, 'Boston');

INSERT INTO employee_details (dept_id, first_name, last_name, email, salary, hire_date, years_experience, performance_score) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15', 5, 4.8);
INSERT INTO employee_details (dept_id, first_name, last_name, email, salary, hire_date, years_experience, performance_score) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, '2021-03-22', 3, 4.5);
INSERT INTO employee_details (dept_id, first_name, last_name, email, salary, hire_date, years_experience, performance_score) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, '2019-11-05', 4, 4.2);
INSERT INTO employee_details (dept_id, first_name, last_name, email, salary, hire_date, years_experience, performance_score) VALUES (3, 'David', 'Wilson', 'david@company.com', 80000, '2022-07-19', 2, 4.0);
INSERT INTO employee_details (dept_id, first_name, last_name, email, salary, hire_date, years_experience, performance_score) VALUES (4, 'Eve', 'Davis', 'eve@company.com', 70000, '2018-05-30', 6, 4.9);

INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 100000, 'In Progress');
INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 2, 50000, 'Planning');
INSERT INTO projects (name, start_date, end_date, priority, budget_allocated, status) VALUES ('Sales Automation', '2023-02-01', '2023-11-01', 3, 75000, 'In Progress');

INSERT INTO project_tasks (proj_id, title, description, assigned_to, deadline, estimated_hours, completed) VALUES (1, 'Setup AWS', 'Configure VPC and EC2 instances', 1, '2023-03-01', 40, TRUE);
INSERT INTO project_tasks (proj_id, title, description, assigned_to, deadline, estimated_hours, completed) VALUES (1, 'Data Migration', 'Migrate production databases', 2, '2023-06-01', 80, FALSE);
INSERT INTO project_tasks (proj_id, title, description, assigned_to, deadline, estimated_hours, completed) VALUES (2, 'Design Logo', 'Create new company logo assets', 3, '2023-07-01', 20, FALSE);
INSERT INTO project_tasks (proj_id, title, description, assigned_to, deadline, estimated_hours, completed) VALUES (3, 'CRM Setup', 'Integrate Salesforce with internal apps', 4, '2023-08-01', 60, FALSE);

INSERT INTO project_assignments (proj_id, emp_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (proj_id, emp_id, role_assigned) VALUES (1, 2, 'Engineer');
INSERT INTO project_assignments (proj_id, emp_id, role_assigned) VALUES (2, 3, 'Lead Designer');
INSERT INTO project_assignments (proj_id, emp_id, role_assigned) VALUES (3, 4, 'Sales Liaison');

INSERT INTO audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'departments', 'admin', 'Created Engineering department');
INSERT INTO audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'employee_details', 'admin', 'Onboarded Alice Smith');
INSERT INTO audit_logs (event_type, entity_name, performed_by, details) VALUES ('CREATE', 'projects', 'admin', 'Started Cloud Migration');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN total_spent NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);