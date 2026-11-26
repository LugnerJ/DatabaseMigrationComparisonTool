DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES 
(1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'ENG'),
(2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 'MKT'),
(3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000.00, 'ENG'),
(4, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 68000.00, 'SALES'),
(5, 'Edward', 'Norton', 'edward@company.com', '2023-01-10', 75000.00, 'MKT');

INSERT INTO departments (dept_name, location, budget, manager_id) VALUES 
('Engineering', 'Building A', 500000.00, 1),
('Marketing', 'Building B', 300000.00, 2),
('Sales', 'Building C', 250000.00, 4);

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status) VALUES 
('Cloud Migration', '2023-02-01', '2023-12-31', 150000.00, 'IN_PROGRESS'),
('Mobile App Launch', '2023-04-01', '2023-09-30', 80000.00, 'PLANNED'),
('Brand Refresh', '2023-05-15', '2023-11-30', 50000.00, 'IN_PROGRESS');

INSERT INTO project_tasks (project_id, task_description, priority_level, assigned_to, due_date, is_completed) VALUES 
(1, 'Setup AWS environment', 1, 1, '2023-03-01 17:00:00', TRUE),
(1, 'Migrate database schema', 1, 3, '2023-06-01 17:00:00', FALSE),
(2, 'Design wireframes', 2, 5, '2023-05-01 17:00:00', TRUE),
(2, 'API integration', 1, 3, '2023-08-01 17:00:00', FALSE),
(3, 'Update logo vectors', 3, 2, '2023-06-15 17:00:00', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101', office_floor = 1, remote_work = TRUE WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', office_floor = 2, remote_work = FALSE WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', office_floor = 1, remote_work = TRUE WHERE employee_id = 3;
UPDATE projects SET manager_id = 1, priority = 'HIGH', client_name = 'TechCorp' WHERE project_id = 1;
UPDATE projects SET manager_id = 5, priority = 'MEDIUM', client_name = 'RetailCo' WHERE project_id = 2;
UPDATE projects SET manager_id = 2, priority = 'LOW', client_name = 'GlobalBrand' WHERE project_id = 3;
UPDATE departments SET internal_code = 'ENG01', cost_center = 1001 WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01', cost_center = 2001 WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SAL01', cost_center = 3001 WHERE dept_id = 3;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 35, review_needed = FALSE WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 120, actual_hours = 0, review_needed = TRUE WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20, actual_hours = 20, review_needed = FALSE WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 10, review_needed = FALSE WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 10, actual_hours = 5, review_needed = TRUE WHERE task_id = 5;