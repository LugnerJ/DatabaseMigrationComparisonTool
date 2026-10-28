DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(20)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN billing_rate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN internal_code CHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 'ENG');
INSERT INTO employees (first_name, last_name, email, salary, department_code) VALUES ('Bob', 'Johnson', 'bob@company.com', 72000.00, 'ENG');
INSERT INTO projects (project_name, status, priority_level, client_name) VALUES ('Alpha', 'In Progress', 1, 'ClientX');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, priority_rank) VALUES (1, 'Setup DB', 1, 10, 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial migration complete.', 1);
INSERT INTO project_assignments (task_id, employee_id, allocation_percentage) VALUES (1, 2, 50);
UPDATE employees SET salary = salary * 1.05 WHERE department_code = 'ENG';
UPDATE projects SET status = 'Completed' WHERE status = 'Archived';
UPDATE project_tasks SET is_completed = TRUE WHERE deadline < CURRENT_DATE;
UPDATE task_comments SET visibility_level = 'private' WHERE comment_text LIKE '%secret%';
UPDATE project_assignments SET notes = 'Urgent' WHERE allocation_percentage > 80;
CREATE TABLE logs_archive (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50)
);
CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);
ALTER TABLE system_config ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_config ADD COLUMN created_by VARCHAR(50);
ALTER TABLE system_config ADD COLUMN is_enabled BOOLEAN DEFAULT TRUE;
INSERT INTO system_config (config_key, config_value, created_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO system_config (config_key, config_value, created_by) VALUES ('maintenance_mode', 'false', 'admin');
ALTER TABLE logs_archive ADD COLUMN severity_level INTEGER;
ALTER TABLE logs_archive ADD COLUMN actor_id INTEGER;
ALTER TABLE logs_archive ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES employees(employee_id),
    rating INTEGER,
    comments TEXT
);
ALTER TABLE feedback ADD COLUMN submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE feedback ADD COLUMN category VARCHAR(50);
ALTER TABLE feedback ADD COLUMN resolved BOOLEAN DEFAULT FALSE;
INSERT INTO feedback (user_id, rating, comments, category) VALUES (1, 5, 'Great work', 'UI');
INSERT INTO feedback (user_id, rating, comments, category) VALUES (2, 4, 'Needs improvement', 'Performance');