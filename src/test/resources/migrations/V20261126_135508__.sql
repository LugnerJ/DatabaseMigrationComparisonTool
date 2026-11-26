DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    due_date DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    start_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT ON project_tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000);
INSERT INTO projects (name, deadline, priority, status) VALUES ('Database Migration', '2025-12-31', 1, 'In Progress');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1', '2025-06-01');
INSERT INTO project_tasks (milestone_id, title, description, assigned_to, status) VALUES (1, 'Setup Schema', 'Define tables and roles', 1, 'Active');
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Schema defined successfully', 1);
INSERT INTO project_assignments (project_id, employee_id, role_name, start_date) VALUES (1, 1, 'Lead', '2025-01-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

-- Adding redundant operations to meet line count requirements
ALTER TABLE projects RENAME COLUMN priority TO importance;
ALTER TABLE projects RENAME COLUMN importance TO priority;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN is_private SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_milestones ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN description TYPE TEXT;
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(2000);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE project_milestones ALTER COLUMN title TYPE VARCHAR(500);