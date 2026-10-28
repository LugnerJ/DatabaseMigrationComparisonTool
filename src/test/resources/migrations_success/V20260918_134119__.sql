DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    performance_rating SMALLINT,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_role VARCHAR(100),
    contribution_percent SMALLINT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_admin;
GRANT analyst_role TO bob_analyst;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000, 'ENG-01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Building B', 100000, 'HR-01');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, performance_rating, phone_number) 
VALUES (1, 'Alice', 'Admin', 'alice@company.com', 95000, '2020-01-01', 5, '555-0101');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, performance_rating, phone_number) 
VALUES (1, 'Bob', 'Analyst', 'bob@company.com', 75000, '2021-06-15', 4, '555-0202');

INSERT INTO projects (name, start_date, end_date, priority, status, manager_id, cost_center) 
VALUES ('Migration Project', '2023-01-01', '2024-01-01', 1, 'active', 1, 'CC-99');

INSERT INTO project_members (project_id, employee_id, assigned_role, contribution_percent) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_members (project_id, employee_id, assigned_role, contribution_percent) VALUES (1, 2, 'Developer', 80);

INSERT INTO project_tasks (project_id, title, description, deadline, is_completed, assigned_to, estimated_hours)
VALUES (1, 'Setup DB', 'Initialize database schema', '2023-02-01', TRUE, 1, 10);
INSERT INTO project_tasks (project_id, title, description, deadline, is_completed, assigned_to, estimated_hours)
VALUES (1, 'Run Migrations', 'Execute SQL migration scripts', '2023-03-01', FALSE, 2, 20);

ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN workspace_id INTEGER;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE departments SET office_number = '101' WHERE name = 'Engineering';
UPDATE employees SET workspace_id = 501 WHERE first_name = 'Alice';
UPDATE projects SET security_level = 2 WHERE name = 'Migration Project';
UPDATE project_tasks SET priority_label = 'High' WHERE title = 'Run Migrations';

COMMIT;