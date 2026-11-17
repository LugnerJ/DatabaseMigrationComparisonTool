DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS viewer_user;
CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE ROLE viewer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    join_date DATE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-01', 50000.00, 10);
INSERT INTO departments (department_id, department_name, location, manager_id) VALUES (10, 'Engineering', 'New York', 1);
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, department_id) VALUES (100, 'Cloud Migration', 100000.00, '2023-01-01', '2023-12-31', 10);
INSERT INTO project_members (member_id, project_id, employee_id, role_description, join_date) VALUES (500, 100, 1, 'Lead Architect', '2023-01-05');
INSERT INTO project_tasks (task_id, project_id, task_name, status, priority, assigned_to, due_date) VALUES (1000, 100, 'Database Schema Design', 'Completed', 1, 1, '2023-02-01');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_charter_url TEXT;
GRANT SELECT ON employees TO viewer_user;
GRANT SELECT ON departments TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO editor_role;
GRANT SELECT, INSERT, UPDATE ON projects TO editor_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT editor_role TO viewer_user;
GRANT manager_role TO editor_role;