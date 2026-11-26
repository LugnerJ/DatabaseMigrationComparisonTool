DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_ref INTEGER REFERENCES departments(dept_id),
    salary_level INTEGER,
    hire_date DATE,
    active_status BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_code VARCHAR(20) UNIQUE,
    title VARCHAR(200),
    manager_id INTEGER REFERENCES employee_details(emp_id),
    start_date DATE,
    end_date DATE,
    priority_index INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_ref INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_ref INTEGER REFERENCES project_tasks(task_id),
    emp_ref INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    hours_logged INTEGER,
    updated_at TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 101, 500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Marketing', 102, 250000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('HR', 103, 150000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Finance', 104, 300000.00);
INSERT INTO employee_details (first_name, last_name, dept_ref, salary_level, hire_date) VALUES ('Alice', 'Smith', 1, 5, '2020-01-15');
INSERT INTO employee_details (first_name, last_name, dept_ref, salary_level, hire_date) VALUES ('Bob', 'Johnson', 1, 4, '2021-03-22');
INSERT INTO employee_details (first_name, last_name, dept_ref, salary_level, hire_date) VALUES ('Charlie', 'Brown', 2, 3, '2022-06-10');
INSERT INTO projects (proj_code, title, manager_id, start_date, priority_index) VALUES ('PRJ001', 'Database Migration', 1, '2023-01-01', 1);
INSERT INTO projects (proj_code, title, manager_id, start_date, priority_index) VALUES ('PRJ002', 'Cloud Transition', 2, '2023-02-01', 2);
INSERT INTO project_tasks (proj_ref, task_name, estimated_hours, assigned_to) VALUES (1, 'Schema Design', 40, 1);
INSERT INTO project_tasks (proj_ref, task_name, estimated_hours, assigned_to) VALUES (1, 'Query Optimization', 80, 2);
INSERT INTO project_tasks (proj_ref, task_name, estimated_hours, assigned_to) VALUES (2, 'Storage Migration', 120, 1);
INSERT INTO project_assignments (task_ref, emp_ref, role_description, hours_logged) VALUES (1, 1, 'Lead Developer', 35);
INSERT INTO project_assignments (task_ref, emp_ref, role_description, hours_logged) VALUES (2, 2, 'Junior Dev', 75);
INSERT INTO project_assignments (task_ref, emp_ref, role_description, hours_logged) VALUES (3, 1, 'Lead Developer', 100);
ALTER TABLE employee_details ADD COLUMN email_address VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Sales', 105, 400000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Support', 106, 200000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Legal', 107, 100000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Ops', 108, 350000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('R&D', 109, 600000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Logistics', 110, 250000.00);
INSERT INTO projects (proj_code, title, manager_id, start_date, priority_index) VALUES ('PRJ003', 'Legacy Cleanup', 1, '2023-05-01', 3);
INSERT INTO projects (proj_code, title, manager_id, start_date, priority_index) VALUES ('PRJ004', 'Security Audit', 2, '2023-06-01', 1);
INSERT INTO projects (proj_code, title, manager_id, start_date, priority_index) VALUES ('PRJ005', 'Website Revamp', 3, '2023-07-01', 2);
INSERT INTO project_tasks (proj_ref, task_name, estimated_hours, assigned_to) VALUES (3, 'Code Refactor', 200, 2);
INSERT INTO project_tasks (proj_ref, task_name, estimated_hours, assigned_to) VALUES (4, 'Vulnerability Scanning', 50, 1);
INSERT INTO project_tasks (proj_ref, task_name, estimated_hours, assigned_to) VALUES (5, 'Frontend CSS', 60, 3);
INSERT INTO project_assignments (task_ref, emp_ref, role_description, hours_logged) VALUES (4, 2, 'Senior Developer', 150);
INSERT INTO project_assignments (task_ref, emp_ref, role_description, hours_logged) VALUES (5, 1, 'Consultant', 45);
INSERT INTO project_assignments (task_ref, emp_ref, role_description, hours_logged) VALUES (6, 3, 'Designer', 55);