DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'OPEN',
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks TO manager_role;
GRANT SELECT ON employees, departments TO developer_role;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('IT Support', 100000, 'Seattle');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 85000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, 60000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('David', 'Wilson', 'david@example.com', 3, 70000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Eve', 'Davis', 'eve@example.com', 5, 55000, 'Tech Support');

INSERT INTO projects (name, description, start_date, budget_allocated, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2024-01-01', 50000, 1);
INSERT INTO projects (name, description, start_date, budget_allocated, manager_id) VALUES ('New Website', 'Redesign portal', '2024-02-01', 30000, 2);
INSERT INTO projects (name, description, start_date, budget_allocated, manager_id) VALUES ('CRM Upgrade', 'Upgrade customer db', '2024-03-01', 25000, 1);

INSERT INTO tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Setup VPC', 1, 'IN_PROGRESS');
INSERT INTO tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'DB Migration', 2, 'TODO');
INSERT INTO tasks (project_id, assigned_to, title, priority, status) VALUES (2, 2, 'UI Mockups', 1, 'DONE');
INSERT INTO tasks (project_id, assigned_to, title, priority, status) VALUES (3, 1, 'Security Review', 3, 'TODO');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started with VPC peering.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Looks good, keep going.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Design approved.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 1, 'Consultant');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNED';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN is_department_head_available BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_internal_only BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);