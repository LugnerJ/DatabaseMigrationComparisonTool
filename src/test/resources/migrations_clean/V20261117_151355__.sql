DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created DATE DEFAULT CURRENT_DATE,
    last_login_attempt TIMESTAMP,
    bio_text TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone_offset INTEGER DEFAULT 0,
    notification_preference BOOLEAN DEFAULT TRUE,
    security_level INTEGER DEFAULT 1,
    failure_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50),
    priority_level INTEGER,
    project_description TEXT,
    client_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    documentation_url VARCHAR(500),
    tag_list VARCHAR(500)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_token_id VARCHAR(100),
    hourly_rate_override NUMERIC(10, 2),
    weekly_limit_hours INTEGER,
    comment_notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_user_id INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_date TIMESTAMP,
    status_code VARCHAR(20),
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    created_by_user_id INTEGER REFERENCES users_profiles(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_type VARCHAR(50),
    priority_flag BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON users_profiles TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Product', 'Building B', 250000.00);
INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (101, 'admin_user', 'admin@corp.com', 1);
INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (102, 'dev_user_01', 'dev01@corp.com', 1);
INSERT INTO projects (project_id, project_name, start_date, lead_user_id, status) VALUES (5001, 'Migration Alpha', '2023-01-01', 101, 'ACTIVE');
INSERT INTO project_tasks (project_id, assignee_user_id, task_title, status_code) VALUES (5001, 102, 'Database Schema Setup', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, assignee_user_id, task_title, status_code) VALUES (5001, 102, 'Data Cleaning', 'PENDING');
INSERT INTO project_tasks (project_id, assignee_user_id, task_title, status_code) VALUES (5001, 102, 'API Integration', 'BLOCKED');
INSERT INTO project_tasks (project_id, assignee_user_id, task_title, status_code) VALUES (5001, 102, 'Security Audit', 'PENDING');
INSERT INTO project_tasks (project_id, assignee_user_id, task_title, status_code) VALUES (5001, 102, 'Documentation', 'TODO');
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE projects ADD COLUMN modification_log TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE users_profiles ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_members ADD COLUMN skills_required TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255)