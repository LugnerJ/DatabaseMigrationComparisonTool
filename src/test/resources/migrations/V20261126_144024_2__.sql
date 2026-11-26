DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', 60000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Diana', 'Evans', 'diana.evans@company.com', 95000, 3);

INSERT INTO projects (title, description, deadline, priority) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2024-12-31', 1);
INSERT INTO projects (title, description, deadline, priority) VALUES ('HR Portal Redesign', 'Update the employee self-service portal', '2024-09-30', 2);
INSERT INTO projects (title, description, deadline, priority) VALUES ('Market Analysis', 'Review competitor activities', '2024-08-15', 3);

INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (1, 'Database Schema Setup', 'completed', 1);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (1, 'Load Balancer Config', 'in-progress', 2);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (2, 'Design UI', 'pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (3, 'Data Extraction', 'completed', 4);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Systems Engineer', 160);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'HR Consultant', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 4, 'Marketing Lead', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN salary TO base_pay;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE company_projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME TO corporate_departments;
ALTER TABLE corporate_departments RENAME COLUMN location TO office_location;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE tasks RENAME COLUMN task_name TO description;
ALTER TABLE project_assignments RENAME TO assignments;
ALTER TABLE assignments RENAME COLUMN role_description TO job_role;