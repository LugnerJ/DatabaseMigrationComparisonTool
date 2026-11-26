DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    department_code VARCHAR(10)
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    preferences_code VARCHAR(50),
    last_login TIMESTAMP,
    is_active BOOLEAN
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    budget INT,
    start_date DATE,
    end_date DATE,
    status_flag VARCHAR(20)
);

CREATE TABLE project_details (
    detail_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    description TEXT,
    priority_level INT,
    estimated_hours INT,
    location_code VARCHAR(10)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    completion_percentage INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated INT,
    assignment_role VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 80000, 'HR');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-02-15', 75000, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-03-20', 90000, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (4, 'David', 'Davis', 'david@company.com', '2019-11-05', 85000, 'FIN');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (5, 'Eve', 'Evans', 'eve@company.com', '2023-01-10', 95000, 'MKT');

INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status_flag) VALUES (101, 'Alpha', 500000, '2024-01-01', '2024-12-31', 'ACTIVE');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status_flag) VALUES (102, 'Beta', 750000, '2024-02-01', '2025-01-31', 'PENDING');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status_flag) VALUES (103, 'Gamma', 250000, '2024-03-01', '2024-09-30', 'ACTIVE');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (1, 101, 'Setup Database', 2, '2024-03-01', 100);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (2, 101, 'Design UI', 3, '2024-04-01', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (3, 102, 'Market Research', 5, '2024-05-01', 50);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (4, 103, 'Budget Review', 4, '2024-06-01', 20);

INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated, assignment_role) VALUES (1, 1, 2, 40, 'Lead');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated, assignment_role) VALUES (2, 2, 3, 120, 'Developer');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated, assignment_role) VALUES (3, 3, 5, 60, 'Consultant');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated, assignment_role) VALUES (4, 4, 4, 20, 'Analyst');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN billing_rate INT;

UPDATE employees SET salary = salary + 5000 WHERE department_code = 'IT';
UPDATE projects SET budget = budget * 1.1 WHERE status_flag = 'ACTIVE';
UPDATE project_tasks SET completion_percentage = 100 WHERE due_date < '2024-04-01';
UPDATE project_assignments SET billing_rate = 100 WHERE assignment_role = 'Lead';
UPDATE project_assignments SET billing_rate = 80 WHERE assignment_role = 'Developer';
UPDATE project_assignments SET billing_rate = 120 WHERE assignment_role = 'Consultant';
UPDATE project_assignments SET billing_rate = 90 WHERE assignment_role = 'Analyst';

INSERT INTO user_profiles (profile_id, employee_id, bio, preferences_code, last_login, is_active) VALUES (1, 1, 'HR Manager with 10 years experience.', 'EN', CURRENT_TIMESTAMP, TRUE);
INSERT INTO user_profiles (profile_id, employee_id, bio, preferences_code, last_login, is_active) VALUES (2, 2, 'Lead Developer specialized in PostgreSQL.', 'EN', CURRENT_TIMESTAMP, TRUE);
INSERT INTO user_profiles (profile_id, employee_id, bio, preferences_code, last_login, is_active) VALUES (3, 3, 'Full Stack developer.', 'FR', CURRENT_TIMESTAMP, TRUE);
INSERT INTO user_profiles (profile_id, employee_id, bio, preferences_code, last_login, is_active) VALUES (4, 4, 'Financial expert.', 'EN', CURRENT_TIMESTAMP, TRUE);
INSERT INTO user_profiles (profile_id, employee_id, bio, preferences_code, last_login, is_active) VALUES (5, 5, 'Marketing specialist.', 'ES', CURRENT_TIMESTAMP, TRUE);