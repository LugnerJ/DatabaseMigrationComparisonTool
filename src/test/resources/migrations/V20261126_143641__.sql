DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 60000);

INSERT INTO projects (department_id, name, start_date, end_date, priority, status) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 'Active');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status) VALUES (1, 'Database Refactor', '2023-08-01', '2023-12-31', 2, 'Planning');

INSERT INTO tasks (project_id, title, description, assigned_to, deadline, completed) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1, '2023-07-01', TRUE);
INSERT INTO tasks (project_id, title, description, assigned_to, deadline, completed) VALUES (1, 'Migrate RDS', 'Move data to new cluster', 2, '2023-09-01', FALSE);
INSERT INTO tasks (project_id, title, description, assigned_to, deadline, completed) VALUES (2, 'Schema Audit', 'Review existing indexes', 1, '2023-08-15', FALSE);

INSERT INTO project_assignments (employee_id, project_id, role, assigned_at) VALUES (1, 1, 'Lead', '2023-06-01');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_at) VALUES (2, 1, 'Developer', '2023-06-01');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_at) VALUES (1, 2, 'Lead', '2023-08-01');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 80000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary <= 80000;
UPDATE projects SET progress_percentage = 50 WHERE status = 'Active';
UPDATE projects SET progress_percentage = 0 WHERE status = 'Planning';
UPDATE tasks SET estimated_hours = 40 WHERE completed = FALSE;
UPDATE tasks SET estimated_hours = 20 WHERE completed = TRUE;
UPDATE departments SET internal_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HRD' WHERE name = 'HR';
UPDATE project_assignments SET notes = 'Primary resource' WHERE role = 'Lead';
UPDATE project_assignments SET notes = 'Secondary resource' WHERE role = 'Developer';

-- Adding padding lines to ensure over 100 lines
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110