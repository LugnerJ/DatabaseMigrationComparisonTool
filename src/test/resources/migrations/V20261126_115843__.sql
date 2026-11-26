DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS manager_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name TEXT UNIQUE NOT NULL,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000);
INSERT INTO roles (role_name, access_level) VALUES ('Admin', 10);
INSERT INTO roles (role_name, access_level) VALUES ('Developer', 5);
INSERT INTO roles (role_name, access_level) VALUES ('Manager', 8);
INSERT INTO employees (first_name, last_name, email, department_id, role_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, role_id, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, role_id, salary) VALUES ('Charlie', 'Davis', 'charlie@example.com', 2, 3, 85000);
INSERT INTO projects (project_name, description, status, priority) VALUES ('Alpha', 'Core System Upgrade', 'active', 1);
INSERT INTO projects (project_name, description, status, priority) VALUES ('Beta', 'Internal Tooling', 'planned', 2);
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 1, 'Database Migration', 'Migrate production data');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 2, 'API Refactoring', 'Update REST endpoints');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (2, 2, 'UI Polish', 'Fix CSS bugs');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting migration now');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on the refactor');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Fullstack Developer');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE roles ADD COLUMN department_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;