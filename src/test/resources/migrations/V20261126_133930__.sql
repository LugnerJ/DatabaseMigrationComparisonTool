DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    employee_id INTEGER,
    role_name VARCHAR(100),
    access_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    hours_allocated INTEGER,
    assignment_date TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_roles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_roles ADD COLUMN permissions_json TEXT;
ALTER TABLE employee_roles ADD COLUMN last_updated_by INTEGER;
ALTER TABLE employee_roles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN access_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN device_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 'medium';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_roles ALTER COLUMN training_status SET DEFAULT 'pending';
ALTER TABLE project_assignments ALTER COLUMN is_remote SET DEFAULT FALSE;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Building E');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2021-03-10', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', '2022-07-01', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2018-11-12', 4);
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Onboarding Portal', '2023-02-01', 2, 2);
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Market Research', '2023-03-01', 3, 3);
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Sales Automation', '2023-04-01', 1, 4);
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Budget Audit', '2023-05-01', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Server Setup', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Database Migration', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (2, 'Design UI', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (3, 'Analyze Competitors', 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (4, 'Implement CRM', 5);