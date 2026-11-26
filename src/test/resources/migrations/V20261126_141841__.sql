DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    priority INTEGER,
    deadline DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_assignments(id),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES project_assignments(id),
    role_name VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT developer_role TO junior_dev;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('IT', 450000, 'Seattle');
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, '2021-06-10');
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('Bob', 'White', 'bob.white@corp.com', 82000, '2022-02-01');
INSERT INTO project_assignments (title, priority, deadline, status) VALUES ('Cloud Migration', 1, '2024-12-31', 'Active');
INSERT INTO project_assignments (title, priority, deadline, status) VALUES ('Database Optimization', 2, '2024-11-15', 'Pending');
INSERT INTO project_assignments (title, priority, deadline, status) VALUES ('Frontend Redesign', 3, '2025-01-20', 'Active');
INSERT INTO project_assignments (title, priority, deadline, status) VALUES ('Security Audit', 1, '2024-10-05', 'Completed');
INSERT INTO project_tasks (project_id, description, is_completed, estimated_hours) VALUES (1, 'Define architecture', TRUE, 40);
INSERT INTO project_tasks (project_id, description, is_completed, estimated_hours) VALUES (1, 'Migrate RDS', FALSE, 120);
INSERT INTO project_tasks (project_id, description, is_completed, estimated_hours) VALUES (2, 'Index analysis', FALSE, 30);
INSERT INTO project_tasks (project_id, description, is_completed, estimated_hours) VALUES (3, 'Component library', FALSE, 200);
INSERT INTO project_tasks (project_id, description, is_completed, estimated_hours) VALUES (4, 'Pen testing', TRUE, 80);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employee_departments ADD COLUMN role_type VARCHAR(50);
ALTER TABLE employee_projects ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
INSERT INTO employee_projects (employee_id, project_id, role_name, start_date) VALUES (1, 1, 'Lead', '2024-01-01');
INSERT INTO employee_projects (employee_id, project_id, role_name, start_date) VALUES (2, 2, 'Architect', '2024-02-01');
INSERT INTO employee_projects (employee_id, project_id, role_name, start_date) VALUES (3, 3, 'Designer', '2024-03-01');
INSERT INTO employee_projects (employee_id, project_id, role_name, start_date) VALUES (4, 4, 'Consultant', '2024-04-01');
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE project_assignments SET status = 'Archived' WHERE deadline < CURRENT_DATE;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
DELETE FROM employee_projects WHERE role_name = 'Consultant' AND start_date < '2024-01-01';
DELETE FROM project_tasks WHERE estimated_hours < 5;
DELETE FROM departments WHERE name = 'Marketing' AND budget = 0;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM junior_dev;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON project_assignments TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE employee_projects ADD COLUMN completion_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE employee_departments ADD COLUMN is_primary_dept BOOLEAN;
COMMIT;