DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_role TO intern_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (dept_name, budget, location) VALUES ('Sales', 300000.00, 'Chicago');
INSERT INTO departments (dept_name, budget, location) VALUES ('HR', 100000.00, 'Austin');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 200000.00, 'Boston');

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@example.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob@example.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@example.com', 70000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('David', 'Davis', 'david@example.com', 65000, 3);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Eve', 'Wilson', 'eve@example.com', 95000, 5);

INSERT INTO projects (proj_name, start_date, end_date, manager_id, budget_allocated) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 1, 50000);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, budget_allocated) VALUES ('Beta Launch', '2023-06-01', '2024-06-01', 2, 75000);

INSERT INTO tasks (proj_id, title, description, assigned_to) VALUES (1, 'Setup DB', 'Initialize database schema', 1);
INSERT INTO tasks (proj_id, title, description, assigned_to) VALUES (1, 'Refactor API', 'Cleanup existing controllers', 2);
INSERT INTO tasks (proj_id, title, description, assigned_to) VALUES (2, 'Design UI', 'Create mockups', 3);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still working on controllers.');

INSERT INTO project_assignments (emp_id, proj_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (emp_id, proj_id, role_description, allocation_percentage) VALUES (2, 1, 'Backend Dev', 100);
INSERT INTO project_assignments (emp_id, proj_id, role_description, allocation_percentage) VALUES (3, 2, 'Designer', 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN complexity INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_per_week INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);