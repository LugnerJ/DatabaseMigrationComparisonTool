DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

CREATE TABLE user_accounts (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    last_login TIMESTAMP,
    is_admin BOOLEAN
);

CREATE TABLE user_roles (
    role_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES user_accounts(user_id),
    role_name VARCHAR(50),
    access_level INTEGER
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_alpha;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user_beta;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN regional_lead VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN mentioned_users TEXT;
ALTER TABLE task_comments ADD COLUMN attachments_present BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE user_accounts ADD COLUMN bio TEXT;
ALTER TABLE user_accounts ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE user_accounts ADD COLUMN session_timeout_mins INTEGER;
ALTER TABLE user_accounts ADD COLUMN language_code VARCHAR(5);
ALTER TABLE user_roles ADD COLUMN granted_by VARCHAR(50);
ALTER TABLE user_roles ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE user_roles ADD COLUMN region_restriction VARCHAR(20);
ALTER TABLE user_roles ADD COLUMN department_scope VARCHAR(20);
ALTER TABLE user_roles ADD COLUMN audit_log_enabled BOOLEAN;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000, CURRENT_TIMESTAMP, 'ENG-01', 50, TRUE, 'D1', 'Alice');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 1000000, CURRENT_TIMESTAMP, 'HR-01', 10, TRUE, 'D2', 'Bob');
INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'j.doe@company.com', '2020-01-01', 90000, TRUE, '555-0101', 'Jane Doe', 'TAX123', 'A+', '123 Main St');
INSERT INTO projects VALUES (1, 'Migration', '2023-01-01', '2024-01-01', 1, 'Active', 'Client X', 250000, TRUE, 'Java/PostgreSQL', 'github.com/repo');
INSERT INTO tasks VALUES (1, 1, 'Schema Design', 'Create tables', 1, 1, '2023-12-31', 40, 35, 5, 'None', 'Pending');
INSERT INTO task_comments VALUES (1, 1, 1, 'Good progress', CURRENT_TIMESTAMP, FALSE, 0, 'None', FALSE, 'None');
INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead', '2023-01-01', 100, TRUE, TRUE, 1);
INSERT INTO user_accounts VALUES (1, 'admin', 'hash', CURRENT_TIMESTAMP, TRUE, 'Admin account', 'dark', TRUE, 30, 'en');
INSERT INTO user_roles VALUES (1, 1, 'Admin', 99, 'System', '2025-01-01', 'Global', 'All', TRUE);