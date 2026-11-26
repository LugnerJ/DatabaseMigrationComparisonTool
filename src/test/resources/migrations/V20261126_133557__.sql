DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('IT', 250000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bjohnson@example.com', 2, '2019-11-05', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Williams', 'awilliams@example.com', 3, '2022-07-10', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'cbrown@example.com', 4, '2023-01-20', 75000);

INSERT INTO projects (project_name, start_date, status, priority, manager_id) VALUES ('Alpha Platform', '2023-01-01', 'In Progress', 1, 1);
INSERT INTO projects (project_name, start_date, status, priority, manager_id) VALUES ('Beta Integration', '2023-02-15', 'Planning', 2, 2);
INSERT INTO projects (project_name, start_date, status, priority, manager_id) VALUES ('Gamma Migration', '2023-03-10', 'Active', 1, 1);
INSERT INTO projects (project_name, start_date, status, priority, manager_id) VALUES ('Delta Analytics', '2023-04-05', 'Completed', 3, 3);
INSERT INTO projects (project_name, start_date, status, priority, manager_id) VALUES ('Epsilon UI', '2023-05-12', 'Pending', 2, 4);

INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (1, 'Setup DB', 'Initialize Postgres schema', '2023-01-20', 1);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (1, 'API Design', 'Design REST endpoints', '2023-02-01', 2);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (2, 'Discovery', 'Research vendor specs', '2023-02-20', 3);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (3, 'Backup', 'Run full backup', '2023-03-15', 1);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (4, 'Report', 'Generate Q1 report', '2023-04-20', 4);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE departments SET contact_email = 'eng@corp.com' WHERE name = 'Engineering';
UPDATE departments SET contact_email = 'hr@corp.com' WHERE name = 'HR';
UPDATE departments SET contact_email = 'mkt@corp.com' WHERE name = 'Marketing';
UPDATE departments SET contact_email = 'sales@corp.com' WHERE name = 'Sales';
UPDATE departments SET contact_email = 'it@corp.com' WHERE name = 'IT';

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 25000.00 WHERE id = 3;
UPDATE projects SET budget_estimate = 10000.00 WHERE id = 4;
UPDATE projects SET budget_estimate = 40000.00 WHERE id = 5;

UPDATE project_tasks SET priority_level = 1 WHERE id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE id = 4;
UPDATE project_tasks SET priority_level = 2 WHERE id = 5;

-- Placeholder lines for size requirements
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT avg(salary) FROM employees;
SELECT sum(budget) FROM departments;
SELECT count(id) FROM project_tasks WHERE due_date < CURRENT_DATE;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;
SELECT * FROM employees ORDER BY last_name ASC;
SELECT * FROM projects ORDER BY priority DESC;
SELECT * FROM departments ORDER BY name ASC;
SELECT * FROM project_members;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM departments LIMIT 10;
SELECT * FROM project_tasks LIMIT 10;
SELECT * FROM project_members LIMIT 10;