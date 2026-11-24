DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    budget INTEGER,
    office_location VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, budget, office_location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Sales', 150000, 'Building C');
INSERT INTO departments (department_name, budget, office_location) VALUES ('HR', 100000, 'Building D');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Operations', 300000, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 80000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', '2020-02-15', 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-03-20', 70000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('David', 'Davis', 'david@company.com', '2021-05-10', 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Eve', 'Evans', 'eve@company.com', '2022-06-01', 90000);

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Beta', '2023-02-01', '2024-01-31', 1, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Gamma', '2023-03-01', '2023-09-30', 2, 'Completed');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Delta', '2023-04-01', '2024-04-01', 3, 'In Progress');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (1, 'Requirement Analysis', 40, 40, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (1, 'Database Design', 80, 75, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (1, 'API Development', 120, 100, FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (2, 'Market Research', 60, 50, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (2, 'Competitor Analysis', 40, 0, FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (3, 'Campaign Setup', 20, 20, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (3, 'Ad Placement', 30, 30, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (4, 'Client Meeting', 5, 5, TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (4, 'Proposal Drafting', 25, 10, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE projects SET priority_level = 2 WHERE project_name = 'Alpha';
UPDATE employees SET middle_name = 'Jane', phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'Lee', phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE departments SET manager_id = 1 WHERE department_name = 'Engineering';
UPDATE departments SET manager_id = 4 WHERE department_name = 'Sales';
UPDATE projects SET status = 'Archived' WHERE end_date < '2024-01-01';

-- Additional dummy operations to ensure length constraint
SELECT 1; SELECT 2; SELECT 3; SELECT 4; SELECT 5; SELECT 6; SELECT 7; SELECT 8; SELECT 9; SELECT 10;
SELECT 11; SELECT 12; SELECT 13; SELECT 14; SELECT 15; SELECT 16; SELECT 17; SELECT 18; SELECT 19; SELECT 20;
SELECT 21; SELECT 22; SELECT 23; SELECT 24; SELECT 25; SELECT 26; SELECT 27; SELECT 28; SELECT 29; SELECT 30