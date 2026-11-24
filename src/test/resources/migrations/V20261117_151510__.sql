DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    status VARCHAR(20),
    start_date DATE,
    deadline DATE,
    description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building A', 50000.00);
INSERT INTO departments (name, location, budget) VALUES ('Development', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 20000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 2, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 95000);
INSERT INTO projects (project_name, status, start_date, deadline, description) VALUES ('Cloud Migration', 'In Progress', '2023-01-01', '2024-01-01', 'Moving on-prem to cloud');
INSERT INTO projects (project_name, status, start_date, deadline, description) VALUES ('Data Pipeline', 'Planned', '2023-06-01', '2024-06-01', 'Building ETL');
INSERT INTO project_tasks (project_id, title, priority, due_date, is_completed) VALUES (1, 'Initial Analysis', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, priority, due_date, is_completed) VALUES (1, 'Refactoring', 2, '2023-05-01', FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Analysis complete.', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Project Architect');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building D', 30000.00, 'MKT-01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Operations', 'Building E', 45000.00, 'OPS-01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Security', 'Building F', 60000.00, 'SEC-01');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2022-05-10', 92000, '555-0101');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES ('Bob', 'Davis', 'bob.davis@corp.com', 3, '2022-06-15', 78000, '555-0102');
INSERT INTO projects (project_name, status, start_date, deadline, description, priority_level) VALUES ('Security Audit', 'Active', '2023-09-01', '2023-12-01', 'External audit', 1);
INSERT INTO project_tasks (project_id, title, priority, due_date, is_completed, estimated_hours) VALUES (3, 'Patching', 1, '2023-10-01', FALSE, 40);
INSERT INTO project_tasks (project_id, title, priority, due_date, is_completed, estimated_hours) VALUES (3, 'Testing', 2, '2023-11-01', FALSE, 20);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (3, 'Review pending', 2, 1);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (3, 2, 'Lead Auditor', '2023-09-01');
UPDATE departments SET budget = budget * 1.1 WHERE id > 0;
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 2;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE project_tasks SET priority = 3 WHERE project_id = 1 AND is_completed = TRUE;
UPDATE task_comments SET comment_text = 'Updated: ' || comment_text WHERE id > 0;
UPDATE project_assignments SET role_description = 'Senior ' || role_description WHERE id > 0;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN full_name_cached VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, location, budget, internal_code, active_flag) VALUES ('Executive', 'Tower 1', 500000.00, 'EXEC-01', TRUE);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, full_name_cached) VALUES ('Charlie', 'Miller', 'charlie.miller@corp.com', 4, '2023-01-01', 150000, '555-0999', 'Charlie Miller');
INSERT INTO projects (project_name, status, start_date, deadline, description, priority_level, client_name) VALUES ('Big Plan', 'Concept', '2024-01-01', '2025-01-01', 'Strategic expansion', 1, 'Acme Corp');
INSERT INTO project_tasks (project_id, title, priority, due_date, is_completed, estimated_hours, assignee_id) VALUES (4, 'Strategy Meeting', 1, '2024-02-01', FALSE, 5, 3);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level, edited_at) VALUES (5, 'Approved', 3, 2, CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, is_primary_role) VALUES (4, 3, 'Project Sponsor', '2024-01-01', TRUE);
UPDATE employees SET full_name_cached = first_name || ' ' || last_name WHERE full_name_cached IS NULL;
UPDATE projects SET client_name = 'Internal' WHERE client_name IS NULL;
UPDATE project_tasks SET estimated_hours = estimated_hours + 10 WHERE priority = 1;
UPDATE task_comments SET edited_at = CURRENT_TIMESTAMP WHERE edited_at IS NULL;
UPDATE project_assignments SET is_primary_role = FALSE WHERE role_description LIKE '%Assistant%';
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
INSERT INTO departments (name, location, budget, internal_code, active_flag, regional_office_code) VALUES ('Sales', 'Building G', 75000.00, 'SAL-01', TRUE, 'NA');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, full_name_cached, emergency_contact) VALUES ('Dana', 'White', 'dana.white@corp.com', 5, '2023-02-01', 65000, '555-8888', 'Dana White', 'Contact Person A');
INSERT INTO projects (project_name, status, start_date, deadline, description, priority_level, client_name, milestone_date) VALUES ('Quarterly Review', 'Planned', '2023-10-01', '2023-10-15', 'Financial audit', 2, 'External', '2023-10-07');
INSERT INTO project_tasks (project_id, title, priority, due_date, is_completed, estimated_hours, assignee_id, dependency_task_id) VALUES (5, 'Prepare Docs', 1, '2023-10-05', FALSE, 10, 4, NULL);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level, edited_at, attachment_path) VALUES (6, 'Drafts ready', 4, 1, CURRENT_TIMESTAMP, '/files/draft.pdf');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, is_primary_role, end_date) VALUES (5, 4, 'Consultant', '2023-10-01', TRUE, '2023-10-31');
UPDATE departments SET regional_office_code = 'EU' WHERE location = 'Building A';
UPDATE employees SET emergency_contact = 'None' WHERE emergency_contact IS NULL;
UPDATE projects SET milestone_date = deadline WHERE milestone_date IS NULL;
UPDATE project_tasks SET dependency_task_id = 1 WHERE id = 2;
UPDATE task_comments SET attachment_path = 'none' WHERE attachment_path IS NULL;
UPDATE project_assignments SET end_date = '2024-12-31' WHERE end_date IS NULL;
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
INSERT INTO departments (name, location, budget, internal_code, active_flag, regional_office_code, currency_code) VALUES ('Logistics', 'Building H', 40000.00, 'LOG-01', TRUE, 'AS', 'USD');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, full_name_cached, emergency_contact, skill_set) VALUES ('Eve', 'Black', 'eve.black@corp.com', 6, '2023-03-01', 55000, '555-7777', 'Eve Black', 'Contact Person B', 'Logistics Planning');
INSERT INTO projects (project_name, status, start_date, deadline, description, priority_level, client_name, milestone_date, is_confidential) VALUES ('Vendor Integration', 'Active', '2023-11-01', '2024-02-01', 'Connecting external APIs', 2, 'Vendor X', '2023-12-15', TRUE);
INSERT INTO project_tasks (project_id, title, priority, due_date, is_completed, estimated_hours, assignee_id, dependency_task_id, task_type) VALUES (6, 'API Setup', 1, '2023-11-15', FALSE, 15, 5, NULL, 'Technical');
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level, edited_at, attachment_path, reaction_count) VALUES (7, 'API keys received', 5, 2, CURRENT_TIMESTAMP, '/keys/api.txt', 5);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, is_primary_role, end_date, performance_rating) VALUES (6, 5, 'Integration Lead', '2023-11-01', TRUE, '2024-02-01', 5);
UPDATE departments SET currency_code = 'EUR' WHERE regional_office_code = 'EU';
UPDATE employees SET skill_set = 'Basic' WHERE skill_set IS NULL;
UPDATE projects SET is_confidential = TRUE WHERE project_name LIKE '%Security%';
UPDATE project_tasks SET task_type = 'General' WHERE task_type IS NULL;
UPDATE task_comments SET reaction_count = reaction_count + 1 WHERE id > 0;
UPDATE project_assignments SET performance_rating = 3 WHERE performance_rating IS NULL;