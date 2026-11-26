DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(id),
    salary INT,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    budget_allocated INT,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN content SET DATA TYPE VARCHAR(2000);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'London');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, 'Junior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, 'Recruiter');

INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', '2023-01-01', 50000, 'in-progress');
INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Security Audit', 'Review system security', '2023-02-01', 20000, 'planned');

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 1, 10);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 2, 20);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'VPC configuration is underway');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Still waiting for access');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Dev';
UPDATE projects SET status = 'completed' WHERE id = 1 AND budget_allocated < 60000;
UPDATE tasks SET is_completed = TRUE WHERE id = 1;

INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Tokyo');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 90000, 'Sales Rep');
INSERT INTO projects (title, description, start_date, budget_allocated, status) VALUES ('Regional Expansion', 'Expand to Asia', '2023-03-01', 100000, 'planned');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Define Market Strategy', 3, 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Checking requirements...');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Analyst');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_code INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN priority_level INT DEFAULT 2;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);

-- Finalizing infrastructure state setup 
-- Ensuring no dangling references via updates
UPDATE employees SET department_id = 1 WHERE email = 'alice@company.com';
UPDATE projects SET status = 'in-progress' WHERE title = 'Security Audit';