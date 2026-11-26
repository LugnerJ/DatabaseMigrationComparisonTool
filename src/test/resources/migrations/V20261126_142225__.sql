DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    dept_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255),
    dept_id INTEGER REFERENCES organization_departments(dept_id),
    hired_date DATE,
    rank_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    priority_level VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    hours_allocated INTEGER
);
INSERT INTO organizations (org_id, org_name) VALUES (1, 'Global Tech');
INSERT INTO organization_departments (dept_id, org_id, dept_name) VALUES (101, 1, 'Engineering');
INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (1001, 'jsmith', 'jsmith@example.com', 101);
INSERT INTO projects (project_id, title, manager_id) VALUES (5001, 'Cloud Migration', 1001);
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9001, 5001, 'Initial Setup');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 9001, 1001, 'Starting the process');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE organization_departments ADD COLUMN manager_contact VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN internal_id UUID;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE organizations ALTER COLUMN org_name SET NOT NULL;
ALTER TABLE organization_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN exit_reason TEXT;
ALTER TABLE organizations ADD COLUMN sector VARCHAR(50);
ALTER TABLE organizations ADD COLUMN revenue_scale INTEGER;
ALTER TABLE organization_departments ADD COLUMN capacity INTEGER;
ALTER TABLE organization_departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN certifications TEXT;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE organizations ADD COLUMN foundation_year INTEGER;
ALTER TABLE organizations ADD COLUMN registry_number VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN floor_level INTEGER;
ALTER TABLE organization_departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN salary_bracket INTEGER;
ALTER TABLE users_profiles ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN standby_mode BOOLEAN;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organizations ADD COLUMN parent_org_id INTEGER;
ALTER TABLE organization_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organization_departments ADD COLUMN team_size INTEGER;
ALTER TABLE users_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN security_clearance VARCHAR(20)