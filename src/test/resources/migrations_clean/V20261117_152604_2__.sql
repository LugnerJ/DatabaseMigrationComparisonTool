DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@example.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@example.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@example.com', 75000, 2);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Alpha', 'Core Infrastructure', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Beta', 'Market Expansion', '2023-02-01', 2);

INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Setup Servers', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Load Balancing', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Campaign Launch', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;

UPDATE projects SET progress = 10 WHERE title = 'Alpha';
UPDATE projects SET progress = 5 WHERE title = 'Beta';
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';

DELETE FROM project_tasks WHERE completed = TRUE;

INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Database Migration', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Social Media Blast', 3);

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'departments');
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'projects');

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Consultant');

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
UPDATE project_tasks SET due_date = '2024-12-31';

INSERT INTO departments (name, location, budget) VALUES ('HR', 'Berlin', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Diana', 'Prince', 'diana@example.com', 90000, 3);

GRANT SELECT, INSERT ON audit_log TO project_manager;
GRANT SELECT ON audit_log TO data_analyst;

INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'employees');
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'departments');

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE status = 'planned';
SELECT * FROM departments WHERE budget > 200000;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
UPDATE employees SET middle_name = 'Middle' WHERE id = 1;

INSERT INTO project_tasks (project_id, title, assigned_to, completed) VALUES (2, 'Review Budget', 3, FALSE);
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'project_tasks');

SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
UPDATE projects SET priority_level = 2 WHERE title = 'Alpha';

INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'projects');

SELECT * FROM audit_log ORDER BY log_time DESC;