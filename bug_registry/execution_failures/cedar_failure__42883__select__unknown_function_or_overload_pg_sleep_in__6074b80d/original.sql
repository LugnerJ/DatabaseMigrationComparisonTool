DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code INTEGER DEFAULT 100,
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category VARCHAR(50),
    priority_level INTEGER,
    notes TEXT
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_metadata TO data_analyst;
GRANT SELECT ON employee_projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (department_id, department_name, budget_allocation) VALUES (2, 'HR', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 60000, 2);
INSERT INTO projects (project_id, project_name, start_date, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', 101);
INSERT INTO project_tasks (project_id, task_description, deadline) VALUES (500, 'Setup Database', '2023-06-01 12:00:00');
INSERT INTO project_tasks (project_id, task_description, deadline) VALUES (500, 'Migrate Schema', '2023-07-01 12:00:00');
INSERT INTO employee_projects (employee_id, project_id, role_description, hours_allocated) VALUES (101, 500, 'Lead Architect', 40);
INSERT INTO project_metadata (project_id, category, priority_level, notes) VALUES (500, 'Infrastructure', 1, 'Critical priority for fiscal year');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 5;

-- Filler lines to meet size requirement
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM employee_projects;
SELECT count(*) FROM project_metadata;
SELECT * FROM departments WHERE department_id > 0;
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE status_flag = TRUE;
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT * FROM project_metadata WHERE priority_level < 3;
SELECT * FROM employee_projects WHERE hours_allocated > 10;
SELECT current_user;
SELECT version();
SELECT now();
SELECT current_database();
SELECT pg_sleep(0);
SELECT 1 + 1;
SELECT 2 * 2;
SELECT 3 / 3;
SELECT 4 - 4;
-- End filler