DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Building C', CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', 85000.00, '2020-01-15', 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', 72000.00, '2021-03-22', 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 95000.00, '2019-07-10', 2);

INSERT INTO projects VALUES (1, 'Cloud Migration', 50000.00, '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects VALUES (2, 'Brand Refresh', 25000.00, '2023-06-01', '2023-09-30', 'planned');

INSERT INTO tasks VALUES (1, 1, 'Analyze legacy architecture', 3, 40);
INSERT INTO tasks VALUES (2, 1, 'Provision cloud infrastructure', 2, 80);
INSERT INTO tasks VALUES (3, 2, 'Design new logo', 1, 20);

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead Engineer', '2023-01-05');
INSERT INTO project_assignments VALUES (2, 102, 1, 'Developer', '2023-01-05');
INSERT INTO project_assignments VALUES (3, 103, 2, 'Creative Director', '2023-06-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET priority_level = 5 WHERE project_id = 1;
UPDATE projects SET priority_level = 3 WHERE project_id = 2;

UPDATE tasks SET due_date = '2023-12-01' WHERE task_id = 1;
UPDATE tasks SET due_date = '2023-12-15' WHERE task_id = 2;
UPDATE tasks SET due_date = '2023-09-01' WHERE task_id = 3;

UPDATE departments SET budget_limit = 1000000.00 WHERE dept_id = 1;
UPDATE departments SET budget_limit = 500000.00 WHERE dept_id = 2;
UPDATE departments SET budget_limit = 750000.00 WHERE dept_id = 3;

UPDATE project_assignments SET hourly_rate = 75.00 WHERE assignment_id = 1;
UPDATE project_assignments SET hourly_rate = 50.00 WHERE assignment_id = 2;
UPDATE project_assignments SET hourly_rate = 90.00 WHERE assignment_id = 3;

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN task_description TO details;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE project_assignments RENAME COLUMN role_name TO position;

COMMENT ON TABLE employees IS 'Table storing staff details';
COMMENT ON TABLE projects IS 'Table storing corporate projects';
COMMENT ON COLUMN employees.salary IS 'Annual compensation';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget';

INSERT INTO employees (emp_id, first_name, last_name, contact_email, salary, hire_date, dept_id, phone_number, active) VALUES (104, 'Diana', 'Prince', 'diana@example.com', 120000.00, '2022-11-01', 3, '555-9999', TRUE);
INSERT INTO projects (project_id, title, budget, start_date, end_date, status, priority_level, client_contact) VALUES (3, 'Security Audit', 40000.00, '2024-01-01', '2024-03-31', 'planned', 5, 'Security Team');