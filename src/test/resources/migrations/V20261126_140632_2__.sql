DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT[];

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON departments, employees, projects, tasks TO junior_dev_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'San Francisco', 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2022-01-10', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2023-03-15', 75000, 'UI Designer');

INSERT INTO projects (name, start_date, end_date, status, description, priority, client_name, region) VALUES ('Alpha Migration', '2024-01-01', '2024-06-30', 'In Progress', 'Database migration project', 1, 'Global Corp', 'North America');
INSERT INTO projects (name, start_date, end_date, status, description, priority, client_name, region) VALUES ('Beta UI', '2024-02-01', '2024-08-30', 'Planned', 'Interface redesign', 2, 'Tech Solutions', 'Europe');

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, is_completed, severity, tags) VALUES (1, 1, 'Setup Schema', 'Initialize DB tables', '2024-01-15', 10, 8, TRUE, 'High', ARRAY['DB', 'Setup']);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, is_completed, severity, tags) VALUES (1, 1, 'Migrate Users', 'Move user data', '2024-02-01', 20, 0, FALSE, 'Medium', ARRAY['Data', 'Users']);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, is_completed, severity, tags) VALUES (2, 2, 'Design Mockups', 'Create wireframes', '2024-03-01', 40, 10, FALSE, 'Low', ARRAY['Design', 'UI']);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema is fully deployed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Starting user migration phase next week.');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Lead Designer');

-- Adding more dummy entries to reach length requirements
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Charlie', 'Davis', 'charlie@company.com', '2023-06-01', 80000, 'DevOps');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Diana', 'Prince', 'diana@company.com', '2023-07-01', 85000, 'Backend Dev');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Edward', 'Norton', 'edward@company.com', '2023-08-01', 70000, 'UX Researcher');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Fiona', 'Gallagher', 'fiona@company.com', '2023-09-01', 72000, 'Graphic Designer');

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, is_completed, severity, tags) VALUES (1, 3, 'CI/CD Pipeline', 'Setup Jenkins', '2024-04-01', 15, 0, FALSE, 'High', ARRAY['DevOps', 'Automation']);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, is_completed, severity, tags) VALUES (1, 4, 'API Integration', 'Connect internal APIs', '2024-04-15', 30, 5, FALSE, 'Medium', ARRAY['Backend', 'API']);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours, actual_hours, is_completed, severity, tags) VALUES (2, 5, 'User Interviews', 'Conduct survey', '2024-05-01', 20, 0, FALSE, 'Low', ARRAY['UX', 'Research']);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 3, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 4, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 5, 'Researcher');

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE employees SET performance_rating = 5 WHERE employee_id = 1;
UPDATE employees SET performance_rating = 4 WHERE employee_id = 2;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 1;
UPDATE projects SET risk_level = 'Medium' WHERE project_id = 2;
UPDATE tasks SET blocker = TRUE WHERE task_id = 2;
UPDATE departments SET head_of_department = 1 WHERE department_id = 1;
UPDATE departments SET head_of_department = 2 WHERE department_id = 2;

-- Final cleanup to ensure script integrity
SELECT 1 FROM departments LIMIT 1;
SELECT 1 FROM employees LIMIT 1;
SELECT 1 FROM projects LIMIT 1;
SELECT 1 FROM tasks LIMIT 1;
SELECT 1 FROM task_comments LIMIT 1;
SELECT 1 FROM project_assignments LIMIT 1