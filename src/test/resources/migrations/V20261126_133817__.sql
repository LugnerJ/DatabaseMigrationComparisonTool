DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER,
    status TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SAL', 250000);
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HR', 100000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john@example.com', 1, '2020-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 1, '2021-05-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice@example.com', 2, '2019-11-20', 75000);

INSERT INTO projects (name, description, start_date, end_date, manager_id) VALUES ('Alpha', 'Core Platform', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (name, description, start_date, end_date, manager_id) VALUES ('Beta', 'Client Portal', '2023-06-01', '2024-06-01', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');

INSERT INTO project_tasks (project_id, title, priority, status, deadline, assigned_to) VALUES (1, 'Design Database', 1, 'In Progress', '2023-12-31', 1);
INSERT INTO project_tasks (project_id, title, priority, status, deadline, assigned_to) VALUES (1, 'Setup CI/CD', 2, 'Pending', '2024-01-15', 2);
INSERT INTO project_tasks (project_id, title, priority, status, deadline, assigned_to) VALUES (2, 'Gather Requirements', 1, 'Done', '2023-07-01', 3);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN location TEXT;

UPDATE employees SET middle_name = 'Middle' WHERE id > 0;
UPDATE projects SET progress_percentage = 50 WHERE id = 1;
UPDATE projects SET progress_percentage = 80 WHERE id = 2;
UPDATE departments SET location = 'New York' WHERE id = 1;
UPDATE departments SET location = 'San Francisco' WHERE id = 2;
UPDATE departments SET location = 'London' WHERE id = 3;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';

COMMIT;