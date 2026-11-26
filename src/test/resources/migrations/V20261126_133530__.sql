DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    deadline DATE,
    priority SMALLINT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_date TIMESTAMP WITH TIME ZONE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2023-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, '2022-11-20');
INSERT INTO projects (title, deadline, priority) VALUES ('Migration Alpha', '2024-12-31', 1);
INSERT INTO projects (title, deadline, priority) VALUES ('Database Overhaul', '2025-06-01', 2);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Schema Design', 'Create tables for the migration', 40);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Data Import', 'Perform ETL from legacy system', 80);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'Audit', 'Security compliance audit', 20);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (1, 1, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (2, 2, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (1, 3, CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', 70000, '2023-05-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Bob', 'Wilson', 'bob.wilson@corp.com', 72000, '2023-06-15');
INSERT INTO projects (title, deadline, priority, status, progress_percentage) VALUES ('Market Research', '2024-09-30', 3, 'in-progress', 25);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (3, 'Surveys', 'Distribute client surveys', 50);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (3, 'Report', 'Generate summary report', 30);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (3, 4, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (4, 5, CURRENT_TIMESTAMP);
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000.00, 'Laboratory Wing');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 200000.00, 'Executive Floor');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Charlie', 'Davis', 'charlie.d@corp.com', 95000, '2021-02-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Diana', 'Evans', 'diana.e@corp.com', 110000, '2020-10-12');
INSERT INTO projects (title, deadline, priority, status, progress_percentage) VALUES ('Patent Filing', '2025-01-15', 1, 'planned', 0);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (4, 'Research', 'Document invention', 60);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (4, 'Legal Review', 'Verify patent validity', 40);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (5, 6, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (6, 7, CURRENT_TIMESTAMP);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;
UPDATE projects SET progress_percentage = 50 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE employees SET salary = salary * 1.03 WHERE salary >= 80000;
INSERT INTO departments (name, budget, location) VALUES ('Finance', 350000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Support', 120000.00, 'Building D');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (5, 'Edward', 'Foster', 'ed.f@corp.com', 88000, '2022-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (6, 'Fiona', 'Green', 'fiona.g@corp.com', 65000, '2023-08-05');
INSERT INTO projects (title, deadline, priority, status, progress_percentage) VALUES ('Budget Automation', '2025-02-28', 2, 'planned', 0);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (5, 'Integration', 'Link banking APIs', 100);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (5, 'Testing', 'QA for integration', 50);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (7, 8, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (8, 9, CURRENT_TIMESTAMP);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America' WHERE id IN (1, 2, 3);
UPDATE departments SET region = 'Europe' WHERE id IN (4, 5, 6);
UPDATE projects SET status = 'completed' WHERE deadline < CURRENT_DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE id IN (1, 2);
UPDATE projects SET category = 'General' WHERE id IN (3, 4, 5);
INSERT INTO departments (name, budget, location, region) VALUES ('Operations', 600000.00, 'Facility 1', 'Global');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (7, 'George', 'Harris', 'george.h@corp.com', 98000, '2021-12-01');
INSERT INTO projects (title, deadline, priority, status, progress_percentage, category) VALUES ('Inventory Cleanup', '2024-12-15', 2, 'in-progress', 60, 'Ops');
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (6, 'Scanning', 'Barcode inventory', 120);
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (9, 10, CURRENT_TIMESTAMP)