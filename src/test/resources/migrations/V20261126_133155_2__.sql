DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    internal_code VARCHAR(50),
    classification VARCHAR(50),
    audit_log TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO project_manager;
INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 88000);
INSERT INTO projects (project_name, manager_id, priority) VALUES ('Cloud Migration', 1, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Refactor Database', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Update API', 20);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Initial phase started', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', 4, 85000);
INSERT INTO projects (project_name, manager_id, priority) VALUES ('Q4 Sales Drive', 2, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Setup Ads', 50);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (2, 'Need more assets', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'Sales Associate');
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 2, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Miller', 'frank@company.com', 2, 80000);
INSERT INTO projects (project_name, manager_id, priority) VALUES ('Brand Refresh', 1, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Logo design', 30);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (3, 'Feedback requested', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 6, 'Copywriter');
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
UPDATE employees SET supervisor_id = 1 WHERE employee_id IN (2, 5);
UPDATE employees SET supervisor_id = 2 WHERE employee_id IN (4, 6);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Legal', 'Building E', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Taylor', 'grace@company.com', 5, 110000);
INSERT INTO projects (project_name, manager_id, priority) VALUES ('Compliance Review', 5, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (4, 'Policy Update', 100);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (4, 'Urgent', 5);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 7, 'Legal Counsel');
ALTER TABLE employees ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN end_date DATE;
UPDATE employees SET start_date = '2023-01-01' WHERE employee_id > 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'IT' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;
UPDATE projects SET category = 'Creative' WHERE project_id = 3;
UPDATE projects SET category = 'Legal' WHERE project_id = 4;
INSERT INTO departments (department_name, office_location, budget) VALUES ('Operations', 'Building F', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Heidi', 'Anderson', 'heidi@company.com', 6, 90000);
INSERT INTO projects (project_name, manager_id, priority) VALUES ('Office Expansion', 6, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (5, 'Permits', 60);
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (5, 'Pending approval', 6);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 8, 'Operations Manager');
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 20000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 15000.00 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 5;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_manager;
REVOKE INSERT ON departments FROM project_manager;
REVOKE UPDATE ON departments FROM project_manager;
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER;
UPDATE project_tasks SET assigned_user_id = 1 WHERE task_id = 1;
UPDATE project_tasks SET assigned_user_id = 2 WHERE task_id = 2;
UPDATE project_tasks SET assigned_user_id = 5 WHERE task_id = 3;
UPDATE project_tasks SET assigned_user_id = 7 WHERE task_id = 4;
UPDATE project_tasks SET assigned_user_id = 8 WHERE task_id = 5;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 4;
UPDATE project_tasks SET is_urgent = FALSE WHERE task_id != 4;
ALTER TABLE project_metadata ADD COLUMN version_number INTEGER DEFAULT 1;
INSERT INTO project_metadata (project_id, internal_code, classification, audit_log) VALUES (1, 'PROJ-001', 'Public', 'Created Jan 2023');
INSERT INTO project_metadata (project_id, internal_code, classification, audit_log) VALUES (2, 'PROJ-002', 'Private', 'Created Feb 2023');
INSERT INTO project_metadata (project_id, internal_code, classification, audit_log) VALUES (3, 'PROJ-003', 'Public', 'Created Mar 2023');
INSERT INTO project_metadata (project_id, internal_code, classification, audit_log) VALUES (4, 'PROJ-004', 'Confidential', 'Created Apr 2023');
INSERT INTO project_metadata (project_id, internal_code, classification, audit_log) VALUES (5, 'PROJ-005', 'Public', 'Created May 2023')