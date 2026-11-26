DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 98000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@example.com', 75000);

INSERT INTO projects (owner_id, title, description, start_date, priority) VALUES (1, 'Database Migration', 'Migrate legacy data to Postgres 16', '2023-10-01', 5);
INSERT INTO projects (owner_id, title, description, start_date, priority) VALUES (2, 'API Refactoring', 'Restructure endpoints', '2023-11-15', 4);

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 1, 'Schema Design', 'Completed', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 2, 'Data Extraction', 'In Progress', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (2, 2, 'Route Definitions', 'Pending', 20);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

-- Ensure consistency by updating values
UPDATE employees SET middle_name = 'Middle' WHERE employee_id > 0;
UPDATE projects SET budget_estimate = 10000 WHERE project_id > 0;
UPDATE project_tasks SET priority_level = 1, complexity_score = 5 WHERE task_id > 0;

-- Additional structure cleanup/maintenance
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE project_tasks RENAME COLUMN task_name TO description;

-- Final verification dummy block
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

-- Cleanup procedure
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE priority > 3;
SELECT * FROM project_tasks WHERE status = 'Completed';

-- Dummy extension of logic
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name LIKE 'Database%';

-- Finalizing migration state
SELECT current_user;
SELECT version();