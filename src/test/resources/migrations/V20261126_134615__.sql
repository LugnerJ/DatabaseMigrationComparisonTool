DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    user_metadata TEXT,
    bio TEXT,
    profile_picture_url VARCHAR(1024)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    established_date DATE,
    department_head_email VARCHAR(255),
    is_internal BOOLEAN DEFAULT TRUE,
    operational_status VARCHAR(50),
    office_floor INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50),
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2)
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    can_edit BOOLEAN DEFAULT FALSE,
    is_lead BOOLEAN DEFAULT FALSE,
    participation_percentage INTEGER,
    remarks TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    severity VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO users (user_id, username, email, bio) VALUES (1, 'admin', 'admin@corp.com', 'System Administrator');
INSERT INTO users (user_id, username, email, bio) VALUES (2, 'analyst', 'analyst@corp.com', 'Data Analyst');
INSERT INTO departments (dept_id, dept_name, budget) VALUES (101, 'Engineering', 5000000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (102, 'Marketing', 2500000.00);
INSERT INTO projects (project_id, project_name, dept_id, priority_level) VALUES (1001, 'Cloud Migration', 101, 1);
INSERT INTO projects (project_id, project_name, dept_id, priority_level) VALUES (1002, 'Q4 Campaign', 102, 2);
INSERT INTO project_members (assignment_id, project_id, user_id, role_name) VALUES (5001, 1001, 1, 'Lead Architect');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9001, 1001, 'Setup VPC', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9002, 1001, 'Deploy DB', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9003, 1002, 'Market Research', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9004, 1002, 'Copywriting', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9005, 1001, 'Audit Security', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9006, 1001, 'Optimize Queries', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9007, 1002, 'Graphic Design', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (9008, 1002, 'Ad Placement', 2);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN expiry_date TIMESTAMP;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN approved_by INTEGER;
ALTER TABLE users ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_capacity INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50)