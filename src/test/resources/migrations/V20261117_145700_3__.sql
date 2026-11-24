DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS analyst_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    bio TEXT,
    blood_type VARCHAR(20)
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2)
);
CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    asset_name VARCHAR(200),
    purchase_date DATE,
    depreciation_rate DECIMAL(5, 2)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(250),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(250),
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    priority_level INT,
    status VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (2, 'Marketing', 'LON', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'Senior Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 'Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority_level, status) VALUES (5001, 'Refactor DB', 101, '2023-06-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority_level, status) VALUES (5001, 'UI Assets', 102, '2023-07-01', 2, 'Pending');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, job_title, bio) VALUES (105, 'Eve', 'Adams', 'eve@company.com', '2023-08-01', 60000.00, TRUE, 'HR Generalist', 'Specialist in talent acquisition.')