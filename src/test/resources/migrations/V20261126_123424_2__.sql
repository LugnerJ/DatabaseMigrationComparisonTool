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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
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
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'Finance', 'Building C', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Marketing', 'Building D', 150000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-06-20', 70000.00, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_manager_id) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_manager_id) VALUES (502, 'Data Warehouse', '2024-02-01', '2025-02-01', 2, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1001, 501, 'Setup VPC', 101, '2024-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1002, 501, 'Migrate DB', 102, '2024-03-01', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 501, 101, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 501, 102, 'Developer', 40);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'Operations', 'Building E', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (6, 'Legal', 'Building F', 120000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (7, 'R&D', 'Building G', 600000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (8, 'Support', 'Building H', 90000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (9, 'Logistics', 'Building I', 110000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (10, 'Security', 'Building J', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-01-01', 92000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 4, '2022-05-12', 78000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (106, 'Fiona', 'Gallagher', 'fiona@company.com', 5, '2023-02-14', 68000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (107, 'George', 'Harris', 'george@company.com', 6, '2021-11-20', 105000.00, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, status) VALUES (108, 'Hannah', 'Abbott', 'hannah@company.com', 7, '2020-09-09', 115000.00, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_manager_id) VALUES (503, 'Market Analysis', '2024-03-01', '2024-06-01', 3, 105);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_manager_id) VALUES (504, 'Compliance Audit', '2024-04-01', '2024-09-01', 1, 107);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, project_manager_id) VALUES (505, 'Hardware Upgrade', '2024-05-01', '2024-11-01', 2, 108);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1003, 503, 'Collect Data', 105, '2024-04-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1004, 504, 'Review Policies', 107, '2024-05-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1005, 505, 'Order Server', 108, '2024-06-01', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 503, 105, 'Analyst', 20);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (4, 504, 107, 'Manager', 30);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (5, 505, 108, 'Lead', 50);