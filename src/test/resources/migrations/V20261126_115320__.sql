DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    summary TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_by INTEGER REFERENCES employees(id),
    old_value TEXT,
    new_value TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON projects TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-20', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'David', 'Wilson', 'david@company.com', '2022-02-01', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Eve', 'Davis', 'eve@company.com', '2023-01-10', 80000);

INSERT INTO projects (department_id, title, start_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', 'In Progress');
INSERT INTO projects (department_id, title, start_date, status) VALUES (1, 'API Refactoring', '2023-06-01', 'Planned');
INSERT INTO projects (department_id, title, start_date, status) VALUES (3, 'Summer Campaign', '2023-05-01', 'In Progress');

INSERT INTO tasks (project_id, assigned_to, summary, priority, deadline) VALUES (1, 1, 'Configure AWS VPC', 1, '2023-08-01 12:00:00');
INSERT INTO tasks (project_id, assigned_to, summary, priority, deadline) VALUES (1, 2, 'Setup RDS instance', 2, '2023-08-15 12:00:00');
INSERT INTO tasks (project_id, assigned_to, summary, priority, deadline) VALUES (3, 4, 'Design social media assets', 1, '2023-07-01 17:00:00');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Still working on VPC peering.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Waiting for marketing approval.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_proj_dept ON projects(department_id);

-- Dummy updates to verify table structures
UPDATE tasks SET actual_hours = 10 WHERE id = 1;
UPDATE projects SET description = 'Full cloud migration project' WHERE id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE departments SET manager_id = 1 WHERE id = 1;

-- Final consistency check of logic
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;