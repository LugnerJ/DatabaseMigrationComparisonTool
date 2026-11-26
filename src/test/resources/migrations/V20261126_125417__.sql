DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_member_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    priority INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO staff_member_user;
GRANT SELECT ON employees TO staff_member_user;
GRANT SELECT ON projects TO staff_member_user;
GRANT SELECT, UPDATE(status) ON tasks TO staff_member_user;
GRANT SELECT, INSERT ON task_comments TO staff_member_user;
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG001');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Marketing', 'Building B', 200000.00, 'MKT001');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2021-03-22', 75000, 'active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, description, budget_limit) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Migrating on-prem servers to cloud', 150000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1, '2023-02-01', 'pending', 40);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial phase started', 1);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Project Coordinator');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Provision Database', 'Setup PostgreSQL instance', 1, '2023-03-01', 'in_progress', 20);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for credentials', 1);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 1, '2022-05-10', 90000, 'active');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('HR', 'Building C', 100000.00, 'HR001');
INSERT INTO projects (project_name, start_date, end_date, manager_id, description, budget_limit) VALUES ('Website Redesign', '2023-06-01', '2023-12-01', 2, 'New corporate website', 50000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (2, 'Draft UI', 'Mockups for new portal', 2, '2023-07-01', 'pending', 30);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Initial drafts uploaded', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Designer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Brown', 'bob.b@example.com', 1, '2023-01-01', 82000, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'API Dev', 'Develop REST endpoints', 3, '2023-04-01', 'pending', 60);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Starting API development', 3);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 3, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 2, '2022-11-15', 72000, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (2, 'Copywriting', 'Content creation for pages', 4, '2023-08-01', 'pending', 25);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (5, 'Need copy guidelines', 4);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Content Writer');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Support', 'Building D', 80000.00, 'SPT001');
INSERT INTO projects (project_name, start_date, end_date, manager_id, description, budget_limit) VALUES ('Training Program', '2023-09-01', '2023-12-01', 1, 'Internal training', 20000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (3, 'Create Materials', 'Slide decks', 3, '2023-10-01', 'pending', 15);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (6, 'Materials planning phase', 3);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 3, 'Instructor');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Dana', 'Evans', 'dana.e@example.com', 3, '2021-09-01', 65000, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (3, 'Schedule Rooms', 'Booking', 5, '2023-09-15', 'pending', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (7, 'Rooms reserved', 5);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Coordinator');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Testing', 'QA phase', 3, '2023-11-01', 'pending', 40);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (8, 'Ready for QA', 1);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 3, 'Tester');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Sales', 'Building E', 120000.00, 'SLS001');
INSERT INTO projects (project_name, start_date, end_date, manager_id, description, budget_limit) VALUES ('Client Outreach', '2023-10-01', '2023-12-31', 2, 'Outreach campaign', 30000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (4, 'Lead Generation', 'Finding leads', 2, '2023-11-01', 'pending', 50);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (9, 'Prospect list ready', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 2, 'Sales Lead');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (4, 'Client Emails', 'Sending emails', 5, '2023-11-15', 'pending', 20);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (10, 'Campaign sent', 5);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 5, 'Support');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Eve', 'Foster', 'eve.f@example.com', 4, '2022-02-01', 68000, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (4, 'Follow up calls', 'Calling leads', 6, '2023-12-01', 'pending', 30);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (11, 'Started calling', 6);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 6, 'Support');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Legal', 'Building F', 95000.00, 'LGL001');
INSERT INTO projects (project_name, start_date, end_date, manager_id, description, budget_limit) VALUES ('Contract Review', '2023-11-01', '2023-11-30', 1, 'Reviewing vendor contracts', 10000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (5, 'Analyze terms', 'Contract analysis', 1, '2023-11-15', 'pending', 10);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (12, 'Contract received', 1);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 1, 'Reviewer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Frank', 'Green', 'frank.g@example.com', 5, '2020-07-20', 95000, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (5, 'Sign off', 'Signing process', 7, '2023-11-20', 'pending', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (13, 'Approved', 7);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 7, 'Legal Counsel');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Finance', 'Building G', 250000.00, 'FIN001');
INSERT INTO projects (project_name, start_date, end_date, manager_id, description, budget_limit) VALUES ('Year End Audit', '2023-12-01', '2023-12-31', 7, 'Annual audit', 40000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (6, 'Prepare docs', 'Financial reports', 7, '2023-12-15', 'pending', 40);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (14, 'Preparation initiated', 7);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (6, 7, 'Auditor');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Grace', 'Hall', 'grace.h@example.com', 6, '2019-04-10', 105000, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, status, estimated_hours) VALUES (6, 'Review books', 'Verification', 8, '2023-12-25', 'pending', 30);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (15, 'Books reconciled', 8);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (6, 8, 'Finance Officer');