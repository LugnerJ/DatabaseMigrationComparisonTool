DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Chicago');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);

INSERT INTO projects (title, start_date, status, budget_allocated) VALUES ('Migration Alpha', '2023-01-01', 'In Progress', 50000);
INSERT INTO projects (title, start_date, status, budget_allocated) VALUES ('Beta Release', '2023-06-01', 'Planned', 75000);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (1, 1, 'Database Schema', 'Define all tables', '2023-02-01');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (1, 2, 'API Setup', 'Construct REST endpoints', '2023-02-15');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting schema work now', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for schema to be approved', 2);

INSERT INTO departments (name, budget, location) VALUES ('Operations', 300000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Seattle');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 150000, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000, 'Denver');
INSERT INTO departments (name, budget, location) VALUES ('Research', 600000, 'Seattle');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Dana', 'White', 'dana@company.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Eve', 'Adams', 'eve@company.com', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (5, 'Frank', 'Wright', 'frank@company.com', 110000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (6, 'Grace', 'Hopper', 'grace@company.com', 120000);

INSERT INTO projects (title, start_date, status, budget_allocated) VALUES ('Data Warehouse', '2023-08-01', 'Planned', 200000);
INSERT INTO projects (title, start_date, status, budget_allocated) VALUES ('Security Audit', '2023-09-01', 'Open', 30000);
INSERT INTO projects (title, start_date, status, budget_allocated) VALUES ('Marketing Campaign', '2023-10-01', 'Planned', 50000);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (2, 3, 'Draft Plan', 'Write scope', '2023-09-15');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (3, 4, 'Budget Analysis', 'Check costs', '2023-09-20');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Reviewing the draft', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Need more info', 4);

ALTER TABLE employees ADD COLUMN address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 4, 'Analyst');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Finished';
UPDATE tasks SET severity_level = 'Low' WHERE severity_level IS NULL;