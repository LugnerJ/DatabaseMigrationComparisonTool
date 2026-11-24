DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hired_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    deadline TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_description TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building A', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building B', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'jdoe@example.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jsmith@example.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Johnson', 'ajohnson@example.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Brown', 'bbrown@example.com', 68000, 3);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Davis', 'cdavis@example.com', 72000, 4);

INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Brand Refresh', '2023-02-01', '2023-08-01', 'Active', 2);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Salary Review', '2023-03-01', '2023-05-01', 'Completed', 3);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Q3 Sales Strategy', '2023-07-01', '2023-09-30', 'Planning', 4);
INSERT INTO projects (project_name, start_date, end_date, status, department_id) VALUES ('Office Renovation', '2023-09-01', '2024-03-01', 'Planning', 5);

INSERT INTO tasks (title, description, priority, assigned_to, project_id, deadline) VALUES ('Setup Servers', 'Initialize cloud environment', 1, 1, 1, '2023-02-15 17:00:00');
INSERT INTO tasks (title, description, priority, assigned_to, project_id, deadline) VALUES ('Database Migration', 'Migrate data to Postgres', 1, 2, 1, '2023-03-15 17:00:00');
INSERT INTO tasks (title, description, priority, assigned_to, project_id, deadline) VALUES ('Design New Logo', 'Collaborate with agency', 2, 3, 2, '2023-04-15 17:00:00');
INSERT INTO tasks (title, description, priority, assigned_to, project_id, deadline) VALUES ('Review Salaries', 'Internal audit', 3, 4, 3, '2023-04-01 17:00:00');
INSERT INTO tasks (title, description, priority, assigned_to, project_id, deadline) VALUES ('Lead Generation', 'Call potential clients', 2, 5, 4, '2023-08-01 17:00:00');

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Server provisioning started.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for schema export.');
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Initial drafts received.');
INSERT INTO task_comments (task_id, comment_text) VALUES (4, 'Audits finalized.');
INSERT INTO task_comments (task_id, comment_text) VALUES (5, 'New prospect list added.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DBA');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'HR Analyst');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 5, 'Sales Rep');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_history ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_history ADD COLUMN user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'HQ';
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE task_history ALTER COLUMN change_description SET NOT NULL;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN author_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2)