DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE TABLE company_metadata (
    key_name VARCHAR(100) PRIMARY KEY,
    value_text TEXT,
    version_id INT,
    last_updated TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO staff_role;
GRANT staff_role TO app_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 150000);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building A', 300000);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building B', 250000);
INSERT INTO departments (name, office_location, budget) VALUES ('Support', 'Building C', 100000);
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Building D', 800000);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building E', 400000);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building A', 600000);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building D', 200000);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@corp.com', '2020-01-15', 95000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@corp.com', '2021-03-22', 88000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@corp.com', '2019-11-10', 75000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'David', 'Davis', 'david@corp.com', '2022-05-01', 70000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'Eve', 'Evans', 'eve@corp.com', '2018-08-30', 92000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (5, 'Frank', 'Fletcher', 'frank@corp.com', '2023-01-10', 65000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (6, 'Grace', 'Green', 'grace@corp.com', '2021-12-12', 60000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (7, 'Hank', 'Hill', 'hank@corp.com', '2017-04-15', 105000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (8, 'Ivy', 'Irving', 'ivy@corp.com', '2020-09-20', 98000, 'active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (9, 'Jack', 'Jackson', 'jack@corp.com', '2016-02-28', 85000, 'active');

INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Alpha Project', 'Core platform upgrade', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Beta Project', 'Marketing campaign revamp', '2024-02-01', '2024-06-01', 2, 3);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Gamma Project', 'Database migration', '2024-03-01', '2024-09-01', 1, 5);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Delta Project', 'HR portal maintenance', '2024-01-15', '2024-05-15', 3, 4);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Epsilon Project', 'Sales tools optimization', '2024-04-01', '2024-10-01', 2, 6);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Zeta Project', 'Security audit', '2024-05-01', '2024-08-01', 1, 8);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Eta Project', 'Cloud transition', '2024-06-01', '2025-06-01', 1, 10);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Theta Project', 'Customer feedback analysis', '2024-03-15', '2024-09-15', 2, 7);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Iota Project', 'Internal Wiki overhaul', '2024-07-01', '2024-12-01', 3, 2);
INSERT INTO projects (title, description, start_date, end_date, priority, manager_id) VALUES ('Kappa Project', 'Office network security', '2024-05-15', '2024-11-15', 2, 9);

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (1, 'Initial Design', '2024-02-01', 1, TRUE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (1, 'API Documentation', '2024-03-01', 2, FALSE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (2, 'Social Media Post Plan', '2024-03-01', 3, TRUE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (3, 'Backup Production', '2024-04-01', 5, FALSE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (4, 'Update Benefit Policy', '2024-02-15', 4, TRUE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (5, 'Sales CRM Integration', '2024-05-01', 6, FALSE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (6, 'Credential Reset', '2024-06-01', 8, FALSE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (7, 'Provision Cloud Server', '2024-07-01', 10, FALSE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (8, 'Survey Analysis', '2024-04-15', 7, TRUE);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, is_completed) VALUES (9, 'Wiki Content Migration', '2024-08-01', 2, FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Junior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Financial Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'HR Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 6, 'Sales Rep');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (6, 8, 'Legal Advisor');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (7, 10, 'Ops Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (8, 7, 'Support Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (9, 2, 'Technical Writer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN requires_external_funding BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description_info VARCHAR(1000);
ALTER TABLE departments ADD COLUMN head_of_dept INT;
ALTER TABLE departments ADD COLUMN establishment_year INT;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_level_req INT;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE company_metadata ADD COLUMN category VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN tags TEXT;
ALTER TABLE company_metadata ADD COLUMN created_by_user VARCHAR(100);