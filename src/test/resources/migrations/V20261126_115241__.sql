DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-07-10', 65000.00, TRUE);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, last_login) VALUES (1, 1, 'Senior Developer', ARRAY['SQL', 'Java', 'Python'], '2023-10-01 09:00:00');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, last_login) VALUES (2, 2, 'Data Analyst', ARRAY['SQL', 'Tableau'], '2023-10-01 10:30:00');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, last_login) VALUES (3, 3, 'QA Engineer', ARRAY['Selenium', 'Java'], '2023-10-01 11:15:00');
INSERT INTO departments (dept_id, dept_name, location) VALUES (10, 'Engineering', 'New York');
INSERT INTO departments (dept_id, dept_name, location) VALUES (20, 'Analytics', 'San Francisco');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, budget) VALUES (100, 10, 'Cloud Migration', '2023-01-01', '2024-01-01', 500000.00);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, budget) VALUES (101, 20, 'BI Reporting', '2023-06-01', '2023-12-31', 250000.00);
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 100, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 100, 3, 'Member');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 101, 2, 'Lead');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (1, 100, 'Database Schema Setup', 1, '2023-11-01 17:00:00', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (2, 100, 'API Integration', 2, '2023-12-01 17:00:00', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (3, 101, 'Dashboard Design', 1, '2023-11-15 17:00:00', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (4, 101, 'Testing', 3, '2023-12-15 17:00:00', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN office_id INT;
ALTER TABLE project_members ADD COLUMN joined_at DATE;