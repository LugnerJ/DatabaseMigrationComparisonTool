DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 5000000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 2000000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'Human Resources', 'Building C', 1000000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (4, 'Finance', 'Building D', 3000000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (5, 'Sales', 'Building E', 4000000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', 1, 88000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', 2, 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (104, 'David', 'Davis', 'david.davis@corp.com', 3, 72000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (105, 'Eve', 'Evans', 'eve.evans@corp.com', 4, 92000);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', 101, 'IN PROGRESS');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (2, 'Brand Refresh', '2023-02-01', 103, 'PLANNING');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (3, 'HR Portal Update', '2023-03-01', 104, 'COMPLETED');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1001, 1, 'Setup Database Cluster', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1002, 1, 'Define Schema', 1, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1003, 2, 'Design New Logo', 2, 103);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1004, 3, 'Patch Access Control', 3, 104);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 2, 103, 'Marketing Specialist');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (4, 3, 104, 'HR Coordinator');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'JUNIOR';
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 40;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN email_address VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);