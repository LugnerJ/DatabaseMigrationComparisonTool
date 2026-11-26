DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS report_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE department_members (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    role_title VARCHAR(100),
    PRIMARY KEY (employee_id, department_id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    task_name VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE ROLE report_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT developer_role TO report_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000);
INSERT INTO departments (name, budget) VALUES ('HR', 150000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-20', 65000);
INSERT INTO projects (title, description, start_date, end_date, manager_id) VALUES ('Cloud Migration', 'Migrating servers to AWS', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, manager_id) VALUES ('Brand Refresh', 'Update company logo and site', '2023-06-01', '2023-09-01', 3);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 Setup', '2023-03-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 2 Migration', '2023-06-01');
INSERT INTO project_tasks (milestone_id, task_name, priority, status, assigned_to) VALUES (1, 'Define Infrastructure', 1, 'In Progress', 1);
INSERT INTO project_tasks (milestone_id, task_name, priority, status, assigned_to) VALUES (1, 'Configure Networking', 2, 'Pending', 2);
INSERT INTO project_tasks (milestone_id, task_name, priority, status, assigned_to) VALUES (2, 'Data Sync', 1, 'Pending', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting architecture design.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Need more resources for networking.');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 1, 160);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 2, 120);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (2, 3, 80);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_milestones ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline_extension DATE;
ALTER TABLE project_assignments ADD COLUMN roles_description TEXT;