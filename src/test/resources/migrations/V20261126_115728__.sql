DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, 'Bob');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', 1, '2022-01-01', 80000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, '2022-02-01', 85000, 'Active');
INSERT INTO projects VALUES (1, 'Alpha', 'Initial project', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO tasks VALUES (1001, 1, 'Refactor DB', 101, '2023-06-01', 'In Progress', 40);
INSERT INTO tasks VALUES (1002, 1, 'Fix Bugs', 102, '2023-07-01', 'Open', 20);

ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(50);

INSERT INTO task_comments (task_id, content, author_id, created_at) VALUES (1001, 'Started working', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, content, author_id, created_at) VALUES (1001, 'Approaching completion', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 102, 'Support', '2023-01-01');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET budget_allocated = 200000 WHERE project_id = 1;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1001;
UPDATE departments SET active_flag = TRUE WHERE department_id = 1;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO departments VALUES (3, 'Finance', 'Building C', 250000.00, CURRENT_TIMESTAMP, 'Charlie');
INSERT INTO employees VALUES (103, 'Mike', 'Jones', 'mike@company.com', 3, '2023-03-01', 75000, 'Active');
INSERT INTO projects VALUES (2, 'Beta', 'Finance automation', '2023-05-01', '2024-05-01', 2, 3);
INSERT INTO tasks VALUES (1003, 2, 'Audit data', 103, '2023-08-01', 'Open', 60);
INSERT INTO task_comments (task_id, content, author_id, created_at) VALUES (1003, 'Review pending', 103, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (2, 103, 'Analyst', '2023-05-01');