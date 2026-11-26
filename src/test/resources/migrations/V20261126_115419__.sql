DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(department_id),
    performance_rating SMALLINT,
    access_level VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority_level SMALLINT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hourly_rate INTEGER
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, dept_id, performance_rating, access_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 5, 'Admin');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, dept_id, performance_rating, access_level) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 82000, 1, 4, 'User');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (500, 'Cloud Migration', '2023-06-01', '2024-06-01', 101, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (501, 'Market Research', '2023-09-01', '2023-12-01', 102, 'Planned', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1001, 500, 'Setup Server Infrastructure', 101, '2023-07-01', 40, 35);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1002, 500, 'Database Schema Design', 102, '2023-07-15', 60, 55);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hourly_rate) VALUES (2001, 500, 101, 'Lead Architect', 150);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hourly_rate) VALUES (2002, 500, 102, 'Backend Developer', 100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN office_desk_number INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimated INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_duration_weeks INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(500)