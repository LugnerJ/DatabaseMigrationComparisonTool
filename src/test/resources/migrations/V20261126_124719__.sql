DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS task_definitions;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10)
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    status VARCHAR(50),
    metadata_info TEXT
);
CREATE TABLE task_definitions (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    priority INTEGER,
    estimated_hours INTEGER,
    category VARCHAR(50),
    is_recurring BOOLEAN DEFAULT FALSE,
    deadline_date DATE
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES task_definitions(task_id),
    log_entry TEXT,
    recorded_at TIMESTAMP,
    user_identifier VARCHAR(100),
    duration_minutes INTEGER,
    severity_level SMALLINT
);
CREATE TABLE employee_tasks (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    task_id INTEGER REFERENCES task_definitions(task_id),
    assigned_on DATE,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);
CREATE TABLE project_assignments (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    budget_allocated INTEGER,
    manager_name VARCHAR(255)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT ON task_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_role;
GRANT manager_role TO analyst_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_definitions ADD COLUMN IF NOT EXISTS dependencies_list TEXT;
ALTER TABLE task_definitions ADD COLUMN IF NOT EXISTS owner_department_id INTEGER;
ALTER TABLE task_logs ADD COLUMN IF NOT EXISTS approved_by VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE employee_tasks ADD COLUMN IF NOT EXISTS hours_worked INTEGER DEFAULT 0;
ALTER TABLE employee_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS priority_score INTEGER;
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Human Resources', 'Building B', 150000.00, 'HR-002');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building C', 250000.00, 'MKT-003');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Building A', 300000.00, 'SLS-004');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Support', 'Building D', 200000.00, 'SPT-005');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 'Senior Developer');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 'DevOps Engineer');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, job_title) VALUES (2, 'Alice', 'Brown', 'alice.brown@company.com', 'HR Manager');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, job_title) VALUES (3, 'Bob', 'White', 'bob.white@company.com', 'Marketing Lead');
INSERT INTO task_definitions (title, priority, estimated_hours, category) VALUES ('Database Migration', 1, 40, 'Backend');
INSERT INTO task_definitions (title, priority, estimated_hours, category) VALUES ('UI Refactoring', 2, 20, 'Frontend');
INSERT INTO task_definitions (title, priority, estimated_hours, category) VALUES ('Client Meeting', 3, 2, 'Communication');
INSERT INTO task_definitions (title, priority, estimated_hours, category) VALUES ('Security Patch', 1, 10, 'Security');
INSERT INTO project_assignments (project_name, start_date, end_date, budget_allocated) VALUES ('Phoenix', '2023-01-01', '2023-12-31', 100000);
INSERT INTO project_assignments (project_name, start_date, end_date, budget_allocated) VALUES ('Titan', '2023-06-01', '2024-06-01', 250000);
INSERT INTO project_assignments (project_name, start_date, end_date, budget_allocated) VALUES ('Atlas', '2023-09-01', '2025-09-01', 500000);
INSERT INTO task_logs (task_id, log_entry, duration_minutes, severity_level) VALUES (1, 'Setup initial environment', 60, 1);
INSERT INTO task_logs (task_id, log_entry, duration_minutes, severity_level) VALUES (1, 'Schema validation complete', 120, 1);
INSERT INTO task_logs (task_id, log_entry, duration_minutes, severity_level) VALUES (4, 'Critical security breach patched', 300, 5);
INSERT INTO employee_tasks (employee_id, task_id, assigned_on, is_completed) VALUES (1, 1, '2023-10-01', FALSE);
INSERT INTO employee_tasks (employee_id, task_id, assigned_on, is_completed) VALUES (2, 2, '2023-10-05', FALSE);
INSERT INTO employee_tasks (employee_id, task_id, assigned_on, is_completed) VALUES (1, 4, '2023-10-10', TRUE);
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employee_profiles SET salary = 95000 WHERE job_title = 'Senior Developer';
UPDATE task_definitions SET priority = 5 WHERE category = 'Frontend';
UPDATE project_assignments SET status = 'In Progress' WHERE project_name = 'Phoenix';
UPDATE task_logs SET severity_level = 2 WHERE duration_minutes > 60;
UPDATE employee_tasks SET completion_notes = 'Finished ahead of schedule' WHERE is_completed = TRUE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS team_size INTEGER;
ALTER TABLE task_definitions ADD COLUMN IF NOT EXISTS internal_notes TEXT;
UPDATE departments SET contact_email = 'info@company.com';
UPDATE project_assignments SET team_size = 10;
UPDATE employee_profiles SET home_address = '123 Main St';
UPDATE task_definitions SET internal_notes = 'High priority task';
COMMIT;