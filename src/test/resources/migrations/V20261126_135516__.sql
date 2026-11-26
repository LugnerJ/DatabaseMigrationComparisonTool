DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status TEXT DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 92000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', 60000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, status) VALUES (5001, 'Alpha Migration', '2023-01-01', 150000.00, 'active');
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, status) VALUES (5002, 'Beta Launch', '2023-06-01', 75000.00, 'planned');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (9001, 5001, 'Database Schema Setup', 3, 101, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, deadline) VALUES (9002, 5001, 'API Integration', 2, 102, '2023-03-20');
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (1, 9001, 'Initial phase completed.', 101);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (2, 9002, 'Waiting for API documentation.', 102);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 5001, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 5001, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 5002, 103, 'Marketing Coordinator');
ALTER TABLE employees ADD COLUMN phone_number TEXT DEFAULT NULL;
ALTER TABLE projects ADD COLUMN last_reviewed_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_percent INTEGER DEFAULT 100;
ALTER TABLE departments ADD COLUMN region_code CHAR(3) DEFAULT 'USA';
ALTER TABLE employees ADD COLUMN performance_rating INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN priority_level TEXT DEFAULT 'Medium';
ALTER TABLE project_tasks ADD COLUMN estimated_hours REAL DEFAULT 0.0;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN access_level TEXT DEFAULT 'Read-Only';
ALTER TABLE departments ADD COLUMN description TEXT DEFAULT '';
ALTER TABLE employees ADD COLUMN secondary_email TEXT DEFAULT NULL;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN visibility_mode TEXT DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN notes TEXT DEFAULT '';