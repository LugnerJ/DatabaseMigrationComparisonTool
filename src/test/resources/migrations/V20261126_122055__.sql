DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_units;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS service_user;
CREATE ROLE admin_role;
CREATE ROLE analyst_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INT
);
CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    biography TEXT,
    skills TEXT,
    years_experience INT
);
CREATE TABLE company_units (
    unit_id INT PRIMARY KEY,
    unit_name VARCHAR(100),
    headquarters_location VARCHAR(100)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    unit_id INT REFERENCES company_units(unit_id),
    dept_name VARCHAR(100),
    budget INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_metadata (
    metadata_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    complexity_score INT,
    confidentiality_level INT,
    tags TEXT
);
CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    estimated_hours INT,
    status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON employees TO admin_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO admin_role;
GRANT SELECT, INSERT, UPDATE ON company_units TO admin_role;
GRANT SELECT, INSERT, UPDATE ON departments TO admin_role;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_role;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO admin_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO admin_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO admin_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON employee_profiles TO analyst_role;
GRANT SELECT ON company_units TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_metadata TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT ON project_tasks TO service_user;
GRANT SELECT ON projects TO service_user;
GRANT SELECT ON project_members TO service_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN internal_rating INT;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INT;
ALTER TABLE company_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE project_metadata ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN project_name SET DEFAULT 'Unnamed Project';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-01', 50000);
INSERT INTO company_units (unit_id, unit_name, headquarters_location) VALUES (1, 'Technology', 'New York');
INSERT INTO departments (dept_id, unit_id, dept_name, budget) VALUES (1, 1, 'Development', 1000000);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date) VALUES (1, 1, 'Migration Alpha', '2023-01-01', '2023-12-31');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, status) VALUES (1, 1, 'Initial Setup', 1, 40, 'completed');