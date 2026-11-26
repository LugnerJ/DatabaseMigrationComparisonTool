DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS data_manager;
CREATE TABLE user_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_ref INTEGER REFERENCES user_roles(role_id)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    full_name VARCHAR(200),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES system_projects(project_id),
    description TEXT,
    priority_level INTEGER
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_id INTEGER REFERENCES system_projects(project_id),
    role_description VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES system_users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(assignment_id),
    hours_allocated NUMERIC(8, 2)
);
INSERT INTO user_roles (role_id, role_name, access_level) VALUES (1, 'Admin', 10), (2, 'Manager', 5), (3, 'Employee', 1);
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO data_manager;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE system_users ADD COLUMN force_password_change BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE system_users ADD COLUMN avatar_url TEXT;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN requires_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE system_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE system_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE system_projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE system_projects ADD COLUMN reporting_currency VARCHAR(3);
ALTER TABLE system_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE system_projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE system_projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE system_projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reference_url TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;