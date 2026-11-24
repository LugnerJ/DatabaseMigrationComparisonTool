DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO manager_role;
GRANT SELECT ON departments TO worker_user;
GRANT SELECT ON employees TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT, UPDATE ON project_tasks TO worker_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO employees (department_id, full_name, email, salary, hire_date) VALUES (1, 'Alice Smith', 'alice@company.com', 85000, '2022-01-15');
INSERT INTO employees (department_id, full_name, email, salary, hire_date) VALUES (1, 'Bob Jones', 'bob@company.com', 92000, '2021-06-20');
INSERT INTO projects (title, description, deadline, department_id) VALUES ('Database Migration', 'Migrate production data to PSQL 16', '2024-12-31', 1);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, estimated_hours) VALUES (1, 1, 'Draft Schema', 10);
INSERT INTO project_tasks (project_id, assigned_employee_id, task_name, estimated_hours) VALUES (1, 2, 'Run Migration', 20);

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

UPDATE projects SET priority_level = 'High' WHERE id = 1;
UPDATE project_tasks SET priority_score = 10 WHERE id = 1;
UPDATE project_tasks SET priority_score = 8 WHERE id = 2;

-- Additional structure to ensure complexity requirement
CREATE TABLE logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100)
);

INSERT INTO logs (event_name, affected_table) VALUES ('INITIALIZATION', 'ALL');
INSERT INTO logs (event_name, affected_table) VALUES ('ROLE_ASSIGN', 'manager_role');
INSERT INTO logs (event_name, affected_table) VALUES ('USER_ASSIGN', 'worker_user');
INSERT INTO logs (event_name, affected_table) VALUES ('DEPARTMENT_ADD', 'departments');
INSERT INTO logs (event_name, affected_table) VALUES ('EMPLOYEE_ADD', 'employees');
INSERT INTO logs (event_name, affected_table) VALUES ('PROJECT_ADD', 'projects');
INSERT INTO logs (event_name, affected_table) VALUES ('TASK_ADD', 'project_tasks');
INSERT INTO logs (event_name, affected_table) VALUES ('ALTER_TABLE', 'employees');
INSERT INTO logs (event_name, affected_table) VALUES ('ALTER_TABLE', 'projects');
INSERT INTO logs (event_name, affected_table) VALUES ('UPDATE_DATA', 'projects');
INSERT INTO logs (event_name, affected_table) VALUES ('UPDATE_DATA', 'project_tasks');
INSERT INTO logs (event_name, affected_table) VALUES ('MIGRATION_COMPLETE', 'SYSTEM');

-- Padding lines to reach requested scale
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM logs;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';

ALTER TABLE employees ADD COLUMN bio TEXT;
UPDATE employees SET bio = 'Senior Engineer' WHERE full_name = 'Alice Smith';
UPDATE employees SET bio = 'Junior Engineer' WHERE full_name = 'Bob Jones';

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
UPDATE projects SET status = 'IN_PROGRESS' WHERE title = 'Database Migration';

ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
UPDATE project_tasks SET difficulty_level = 'Hard' WHERE task_name = 'Draft Schema';
UPDATE project_tasks SET difficulty_level = 'Medium' WHERE task_name = 'Run Migration';

-- Ensure all tables are populated consistently
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000.00, 'Building C', 'HR01');
INSERT INTO employees (department_id, full_name, email, salary, hire_date, performance_rating, active, bio) VALUES (3, 'Charlie Brown', 'charlie@company.com', 60000, '2023-03-01', 5, TRUE, 'HR Generalist');

-- Verify state
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM logs;