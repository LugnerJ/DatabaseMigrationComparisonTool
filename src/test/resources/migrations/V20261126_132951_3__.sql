DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    manager_id INT
);

CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    tax_id VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    meta_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    client_name VARCHAR(255),
    priority_level INT,
    confidential BOOLEAN,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at DATE
);

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT ALL PRIVILEGES ON employees TO migration_admin;
GRANT ALL PRIVILEGES ON departments TO migration_admin;
GRANT ALL PRIVILEGES ON projects TO migration_admin;
GRANT ALL PRIVILEGES ON project_tasks TO migration_admin;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN lead_developer_id INT;
ALTER TABLE projects ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reporter_id INT;
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (1, 'Engineering', 'Building A', 101);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (2, 'Marketing', 'Building B', 102);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (3, 'HR', 'Building C', 103);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (4, 'Finance', 'Building D', 104);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (5, 'Operations', 'Building E', 105);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', '2019-11-05', 78000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (104, 'Bob', 'Wilson', 'b.wilson@company.com', '2022-06-12', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (105, 'Charlie', 'Davis', 'c.davis@company.com', '2023-01-01', 88000.00);

INSERT INTO projects (project_id, project_code, start_date, end_date, budget, status) VALUES (1, 'PRJ001', '2024-01-01', '2024-12-31', 500000.00, 'Active');
INSERT INTO projects (project_id, project_code, start_date, end_date, budget, status) VALUES (2, 'PRJ002', '2024-02-01', '2024-06-30', 250000.00, 'Planning');
INSERT INTO projects (project_id, project_code, start_date, end_date, budget, status) VALUES (3, 'PRJ003', '2023-05-01', '2025-05-01', 1000000.00, 'On-Hold');

INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date) VALUES (1, 1, 'Database Design', 40, 35, '2024-02-15');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date) VALUES (2, 1, 'API Development', 80, 85, '2024-03-15');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, due_date) VALUES (3, 2, 'UI Prototyping', 20, 18, '2024-03-01');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_at) VALUES (1, 1, 101, 'Lead Architect', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_at) VALUES (2, 1, 102, 'Backend Developer', '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_at) VALUES (3, 2, 105, 'Product Owner', '2024-02-01');