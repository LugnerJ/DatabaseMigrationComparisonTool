DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    status VARCHAR(20) DEFAULT 'pending',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    entity_id INTEGER,
    performed_by VARCHAR(50),
    change_details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'San Francisco', 400000);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 70000);

INSERT INTO projects (title, description, priority, budget_estimate) VALUES ('Cloud Migration', 'Migrate servers to AWS', 1, 50000);
INSERT INTO projects (title, description, priority, budget_estimate) VALUES ('HR Portal Update', 'Update employee self-service', 2, 20000);
INSERT INTO projects (title, description, priority, budget_estimate) VALUES ('Q4 Sales Campaign', 'Global sales outreach', 1, 100000);
INSERT INTO projects (title, description, priority, budget_estimate) VALUES ('Security Audit', 'Review system vulnerabilities', 3, 30000);
INSERT INTO projects (title, description, priority, budget_estimate) VALUES ('Office Renovation', 'Redesign floor plan', 4, 75000);

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Analyze existing architecture', 'completed', 20);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Setup AWS environment', 'in-progress', 40);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 3, 'Draft new handbook', 'pending', 15);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (3, 4, 'Coordinate regional leads', 'pending', 60);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (4, 1, 'Run penetration tests', 'in-progress', 30);

INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('CREATE', 'PROJECT', 1, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('UPDATE', 'TASK', 1, 'alice');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'EMPLOYEE', 5, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('DELETE', 'TASK', 0, 'admin');
INSERT INTO audit_logs (event_type, entity_name, entity_id, performed_by) VALUES ('UPDATE', 'PROJECT', 3, 'diana');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'DevOps Engineer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 3, 'HR Coordinator', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (3, 4, 'Sales Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (4, 1, 'Security Consultant', 20);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Analysis complete', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for credentials', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Needs further review', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Waiting for regional input', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Running baseline scan', 1);