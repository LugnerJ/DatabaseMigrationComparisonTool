DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget_code INTEGER,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_title VARCHAR(100),
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;

INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (name, location, budget_code) VALUES ('Human Resources', 'Building B', 1002);
INSERT INTO departments (name, location, budget_code) VALUES ('Finance', 'Building C', 1003);
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building D', 1004);
INSERT INTO departments (name, location, budget_code) VALUES ('Sales', 'Building E', 1005);

INSERT INTO employees (first_name, last_name, email, salary_level, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 5, 1);
INSERT INTO employees (first_name, last_name, email, salary_level, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 4, 1);
INSERT INTO employees (first_name, last_name, email, salary_level, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 2);
INSERT INTO employees (first_name, last_name, email, salary_level, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', 6, 3);
INSERT INTO employees (first_name, last_name, email, salary_level, department_id) VALUES ('Edward', 'Norton', 'edward@company.com', 4, 4);

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-06-01', 1, 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Database Upgrade', '2024-02-01', '2024-07-01', 2, 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('HR Portal', '2024-03-01', '2024-08-01', 3, 3, 'planned');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Marketing Campaign', '2024-04-01', '2024-09-01', 2, 5, 'planned');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Audit 2024', '2024-05-01', '2024-10-01', 1, 4, 'in-progress');

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1, 'Architect infrastructure', 1, '2024-02-01 17:00:00', 40.00, 35.50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1, 'Network setup', 2, '2024-02-15 17:00:00', 20.00, 15.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (2, 'Backup existing', 2, '2024-02-20 17:00:00', 10.00, 8.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (3, 'Requirement gathering', 3, '2024-03-15 17:00:00', 30.00, 0.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (5, 'Prepare ledger', 4, '2024-05-20 17:00:00', 50.00, 10.00);

INSERT INTO project_assignments (employee_id, project_id, role_title, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (employee_id, project_id, role_title, allocation_percentage) VALUES (2, 1, 'Systems Engineer', 50);
INSERT INTO project_assignments (employee_id, project_id, role_title, allocation_percentage) VALUES (2, 2, 'DB Admin', 50);
INSERT INTO project_assignments (employee_id, project_id, role_title, allocation_percentage) VALUES (3, 3, 'HR Specialist', 100);
INSERT INTO project_assignments (employee_id, project_id, role_title, allocation_percentage) VALUES (4, 5, 'Internal Auditor', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;

UPDATE projects SET description = 'Full cloud infrastructure migration' WHERE project_id = 1;
UPDATE projects SET description = 'Upgrading legacy database to latest version' WHERE project_id = 2;
UPDATE projects SET description = 'Employee self-service portal development' WHERE project_id = 3;
UPDATE projects SET description = 'Social media marketing push' WHERE project_id = 4;
UPDATE projects SET description = 'Annual company financial audit' WHERE project_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR001' WHERE department_id = 2;
UPDATE departments SET internal_code = 'FIN01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'MKT01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'SAL01' WHERE department_id = 5;

UPDATE project_tasks SET priority = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 2;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 3;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 4;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 5;