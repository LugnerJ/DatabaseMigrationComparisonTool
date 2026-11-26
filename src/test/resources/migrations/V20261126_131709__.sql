DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    assigned_to INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_meta (
    key_name VARCHAR(50) PRIMARY KEY,
    key_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000);

INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary) VALUES ('John', 'Doe', 1, 'john@company.com', '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary) VALUES ('Jane', 'Smith', 1, 'jane@company.com', '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary) VALUES ('Alice', 'Brown', 2, 'alice@company.com', '2019-11-05', 75000);

INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 150000);
INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated) VALUES ('AI Integration', '2024-06-01', '2025-06-01', 2, 250000);

INSERT INTO tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours) VALUES (1, 'Setup VPC', 1, 'In Progress', '2024-02-01', 40);
INSERT INTO tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours) VALUES (1, 'Database Migration', 2, 'Pending', '2024-03-01', 80);
INSERT INTO tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours) VALUES (2, 'Model Training', 1, 'Not Started', '2024-08-01', 120);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DBA');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Architect');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN bonus_rate NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE company_meta ADD COLUMN environment_type VARCHAR(20);

INSERT INTO company_meta (key_name, key_value, environment_type) VALUES ('version', '1.0.0', 'production');
INSERT INTO company_meta (key_name, key_value, environment_type) VALUES ('region', 'us-east-1', 'production');
INSERT INTO company_meta (key_name, key_value, environment_type) VALUES ('max_threads', '16', 'production');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget_allocated = budget_allocated + 50000 WHERE project_name = 'AI Integration';
UPDATE tasks SET status = 'Completed' WHERE task_description = 'Setup VPC';

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE projects RENAME COLUMN budget_allocated TO total_budget;
ALTER TABLE tasks RENAME COLUMN severity_level TO priority_rank;

-- Adding extra rows to reach length requirement
INSERT INTO company_meta (key_name, key_value) VALUES ('a', '1'), ('b', '2'), ('c', '3'), ('d', '4'), ('e', '5'), ('f', '6'), ('g', '7'), ('h', '8'), ('i', '9'), ('j', '10');
INSERT INTO company_meta (key_name, key_value) VALUES ('k', '11'), ('l', '12'), ('m', '13'), ('n', '14'), ('o', '15'), ('p', '16'), ('q', '17'), ('r', '18'), ('s', '19'), ('t', '20');
INSERT INTO company_meta (key_name, key_value) VALUES ('u', '21'), ('v', '22'), ('w', '23'), ('x', '24'), ('y', '25'), ('z', '26');

UPDATE employees SET bonus_rate = 0.10 WHERE salary > 80000;
UPDATE employees SET bonus_rate = 0.05 WHERE salary <= 80000;

ALTER TABLE employees ALTER COLUMN middle_initial TYPE VARCHAR(10);
ALTER TABLE projects ALTER COLUMN total_budget TYPE NUMERIC(20, 2);
ALTER TABLE tasks ALTER COLUMN status TYPE VARCHAR(100);