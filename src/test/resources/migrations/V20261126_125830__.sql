DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active_status BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    timestamp_created TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE,
    role_description VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
GRANT SELECT ON task_comments TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN regional_office_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
INSERT INTO departments VALUES (1, 'Engineering', 'NYC-01', 500000.00, CURRENT_TIMESTAMP, NULL, FALSE);
INSERT INTO departments VALUES (2, 'Marketing', 'SF-02', 250000.00, CURRENT_TIMESTAMP, NULL, FALSE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, '2022-01-01', 95000, TRUE, NULL, 'Jane Doe', '555-0101');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'asmith@example.com', 2, '2022-02-01', 88000, TRUE, 'Marie', 'Bob Smith', '555-0102');
INSERT INTO projects VALUES (1001, 'Cloud Migration', 101, '2023-01-01', '2023-12-31', 1, 100000.00, 'REF-99', 'Primary project');
INSERT INTO project_tasks VALUES (5001, 1001, 'Setup infrastructure', 101, CURRENT_TIMESTAMP, 50, 40, 30, FALSE);
INSERT INTO task_comments VALUES (9001, 5001, 101, 'Initial setup started', CURRENT_TIMESTAMP, 1, '/data/logs/9001.txt', 0);
INSERT INTO project_assignments VALUES (7001, 1001, 101, '2023-01-01', 'Lead Architect', 100, 'BILL-001', 'Full-time');