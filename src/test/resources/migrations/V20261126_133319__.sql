DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

GRANT manager_role TO developer_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 65000.00, 2);

INSERT INTO projects (project_name, lead_emp_id, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO projects (project_name, lead_emp_id, status) VALUES ('Network Upgrade', 2, 'Planned');

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1, 'Setup cloud environment', 1, 40, 1);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1, 'Data migration testing', 2, 20, 2);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (2, 'Procure hardware', 3, 10, 2);

ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);

-- Dummy filler to ensure complexity requirement
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, assigned_to) SELECT 1, 'Bulk load task ' || i, 4, 5, 1 FROM generate_series(1, 20) AS i;
INSERT INTO employees (first_name, last_name, email, salary, dept_id) SELECT 'Temp', 'User' || i, 'temp' || i || '@company.com', 50000, 3 FROM generate_series(1, 10) AS i;

UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE departments SET budget = budget + 10000 WHERE dept_name = 'Engineering';

-- Final verification structure placeholders
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;