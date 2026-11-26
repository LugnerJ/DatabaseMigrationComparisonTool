DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    role_name VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building D', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 800000.00);

INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 90000, 'Lead Dev');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 85000, 'Senior Dev');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-07-10', 70000, 'Analyst');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Bob', 'Wilson', 'bob.wilson@company.com', '2022-05-05', 65000, 'Rep');
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 'Eve', 'Davis', 'eve.davis@company.com', '2018-11-12', 120000, 'Scientist');

INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (1, 'Mobile App', '2023-02-01', '2023-08-01', 'Planned');
INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (2, 'Brand Campaign', '2023-03-01', '2023-06-01', 'Active');
INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (5, 'AI Research', '2023-01-01', '2025-01-01', 'Active');
INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (3, 'CRM Update', '2023-04-01', '2023-09-01', 'Active');

INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Setup DB', 1, 'Infrastructure setup');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'API Auth', 2, 'Security layer');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (2, 'UI Design', 1, 'Figma mockups');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (3, 'Market Research', 3, 'Consumer survey');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (5, 'Lead Training', 2, 'Sales force enablement');

INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (1, 1, '2023-01-05');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (2, 2, '2023-01-06');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (1, 2, '2023-01-06');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (3, 3, '2023-02-10');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (4, 4, '2023-03-15');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SLS-01' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';
UPDATE departments SET internal_code = 'RES-01' WHERE name = 'Research';

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 50 WHERE task_id = 5;

UPDATE project_assignments SET completion_percentage = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET completion_percentage = 50 WHERE assignment_id = 2;
UPDATE project_assignments SET completion_percentage = 25 WHERE assignment_id = 3;
UPDATE project_assignments SET completion_percentage = 10 WHERE assignment_id = 4;
UPDATE project_assignments SET completion_percentage = 0 WHERE assignment_id = 5;

ALTER TABLE employee_details ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE users_auth ALTER COLUMN role_name SET DEFAULT 'standard';

INSERT INTO users_auth (username, password_hash, role_name) VALUES ('admin', 'hash1', 'admin');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('john_d', 'hash2', 'manager');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('jane_s', 'hash3', 'developer');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('alice_b', 'hash4', 'developer');
INSERT INTO users_auth (username, password_hash, role_name) VALUES ('eve_d', 'hash5', 'manager');

ALTER TABLE employee_details RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE employee_details RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN cost_estimate TO budget_estimate;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO duration_hours;
ALTER TABLE project_assignments RENAME COLUMN completion_percentage TO progress_pct;