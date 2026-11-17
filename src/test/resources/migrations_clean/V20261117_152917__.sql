DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;
CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_path VARCHAR(512),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO staff_user;
GRANT SELECT, INSERT, UPDATE ON employees TO staff_user;
GRANT SELECT, INSERT, UPDATE ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Bob Johnson', 'bob@company.com', 85000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', 75000);
INSERT INTO projects (manager_id, name, deadline, status) VALUES (1, 'Alpha', '2025-12-31', 'active');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Database Migration', 'Perform the schema update', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Testing', 'Run unit tests', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration script finalized');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Verified constraints');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'QA Engineer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
INSERT INTO departments (name, budget, manager_name) VALUES ('Operations', 400000.00, 'Diana Prince');
INSERT INTO departments (name, budget, manager_name) VALUES ('Legal', 200000.00, 'Bruce Wayne');
INSERT INTO departments (name, budget, manager_name) VALUES ('Research', 600000.00, 'Barry Allen');
INSERT INTO employees (department_id, full_name, email, salary, phone_number) VALUES (3, 'Eve White', 'eve@company.com', 60000, '555-0101');
INSERT INTO employees (department_id, full_name, email, salary, phone_number) VALUES (4, 'Frank Castle', 'frank@company.com', 70000, '555-0102');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Deployment', 'Push to production', 1, 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Bug found in module A');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Bug fixed');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 3, 'Marketing Lead');
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
INSERT INTO projects (manager_id, name, deadline, status, budget_estimate) VALUES (1, 'Beta', '2026-06-30', 'planned', 100000.00);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'Design', 'Create mockups', 3, 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Design approved');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Project Lead');
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
INSERT INTO employees (department_id, full_name, email, salary, phone_number) VALUES (5, 'Grace Hopper', 'grace@company.com', 99000, '555-9999');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'API Integration', 'Connect to legacy system', 1, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Waiting for API documentation');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Senior Developer');
ALTER TABLE projects ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
INSERT INTO departments (name, budget, manager_name, head_count_target) VALUES ('Maintenance', 120000.00, 'Clark Kent', 10);
INSERT INTO employees (department_id, full_name, email, salary, phone_number) VALUES (1, 'Hal Jordan', 'hal@company.com', 88000, '555-8888');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Refactoring', 'Clean up code', 2, 15);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 3, 'Refactoring complete');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 4, 'Consultant');
ALTER TABLE task_attachments ADD COLUMN uploaded_by_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
INSERT INTO projects (manager_id, name, deadline, status, budget_estimate, category) VALUES (2, 'Gamma', '2026-12-31', 'active', 50000.00, 'Innovation');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Prototyping', 'Build hardware proto', 1, 100);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 2, 'Hardware arrival delayed');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 2, 'Hardware Engineer');
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
INSERT INTO employees (department_id, full_name, email, salary, phone_number) VALUES (2, 'Barry Allen', 'barry@company.com', 92000, '555-7777');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Testing', 'Lab test', 2, 30);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 2, 'Passed');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Lab Specialist');
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN risks TEXT;
INSERT INTO projects (manager_id, name, deadline, status, budget_estimate, category) VALUES (3, 'Delta', '2027-01-01', 'planned', 250000.00, 'Research');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (4, 'Feasibility', 'Check constraints', 1, 50);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 3, 'Constraints defined');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 3, 'Researcher');
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
INSERT INTO employees (department_id, full_name, email, salary, phone_number) VALUES (5, 'Arthur Curry', 'arthur@company.com', 82000, '555-6666');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (4, 'Report', 'Document findings', 2, 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9, 3, 'Final report sent');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 6, 'Sales Lead')