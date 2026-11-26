DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    established_date DATE,
    internal_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_per_week INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE ON tasks TO employee_role;
GRANT SELECT, INSERT ON task_comments TO employee_role;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN office_room_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risks_identified TEXT;
ALTER TABLE projects ADD COLUMN key_milestones TEXT;
ALTER TABLE projects ADD COLUMN reporting_frequency TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name TEXT;
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 5000000, 'Building A', 'ENG-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 1000000, 'Building B', 'HR-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 2500000, 'Building C', 'MKT-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 3000000, 'Building D', 'FIN-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Operations', 4000000, 'Building E', 'OPS-01');

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'Junior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 90000, 'Marketing Lead');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 95000, 'CFO');

INSERT INTO projects (department_id, project_name, status, priority, budget_allocated, manager_id) VALUES (1, 'Cloud Migration', 'In Progress', 1, 500000, 1);
INSERT INTO projects (department_id, project_name, status, priority, budget_allocated, manager_id) VALUES (3, 'Global Campaign', 'Planning', 2, 250000, 4);

INSERT INTO tasks (project_id, assigned_to, title, description, complexity_level) VALUES (1, 1, 'Setup Cluster', 'Configure Kubernetes', 5);
INSERT INTO tasks (project_id, assigned_to, title, description, complexity_level) VALUES (1, 2, 'Write Documentation', 'Document API endpoints', 2);
INSERT INTO tasks (project_id, assigned_to, title, description, complexity_level) VALUES (2, 4, 'Market Research', 'Analyze competitors', 3);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Cluster initialized');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Documentation draft ready');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Research starting tomorrow');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_per_week) VALUES (1, 1, 'Architect', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_per_week) VALUES (1, 2, 'Developer', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_per_week) VALUES (2, 4, 'Lead', 30);