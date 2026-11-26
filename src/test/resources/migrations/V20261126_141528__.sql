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
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 65000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Wilson', 'bob.w@corp.com', 3, 70000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, 75000, 'Financial Analyst');

INSERT INTO projects (project_name, status, priority, budget_allocated) VALUES ('Migration Alpha', 'In Progress', 1, 50000);
INSERT INTO projects (project_name, status, priority, budget_allocated) VALUES ('Database Overhaul', 'Planning', 2, 75000);
INSERT INTO projects (project_name, status, priority, budget_allocated) VALUES ('Cloud Deployment', 'Testing', 1, 120000);
INSERT INTO projects (project_name, status, priority, budget_allocated) VALUES ('Security Audit', 'Active', 1, 40000);
INSERT INTO projects (project_name, status, priority, budget_allocated) VALUES ('Mobile App Update', 'Active', 3, 60000);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 2, 80);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Dependency Mapping', 1, 20);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Infrastructure Setup', 2, 100);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (4, 'Vulnerability Scan', 1, 30);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial design looks good.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for data export.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Need more requirements.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Cloud access granted.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Scan completed with no issues.', 1);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'DevOps Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 1, 'Security Liaison');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);