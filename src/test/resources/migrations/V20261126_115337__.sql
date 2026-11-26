DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE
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
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Tokyo', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Berlin', 3000000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 3, 60000.00);

INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Migration Alpha', '2024-01-01', 'In Progress', 500000.00);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Security Audit', '2024-02-15', 'Planned', 150000.00);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Global Launch', '2024-03-01', 'Active', 1000000.00);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (1, 1, 'Define Schema', 'Setup base tables', '2024-02-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (1, 2, 'Index Optimization', 'Optimize query plans', '2024-02-10 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (2, 3, 'Audit logs', 'Verify log storage', '2024-03-01 12:00:00');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good so far.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Finalizing now.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for production access.');

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 3, 'Security Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE tasks RENAME COLUMN description TO details;
ALTER TABLE projects RENAME COLUMN status TO workflow_state;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_routing_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE employees ADD COLUMN workspace_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;