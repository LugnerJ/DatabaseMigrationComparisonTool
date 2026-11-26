DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE TABLE company_branches (
    branch_id INTEGER PRIMARY KEY,
    branch_name TEXT NOT NULL,
    location_city TEXT,
    region_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    manager_id INTEGER,
    budget_limit NUMERIC(15, 2),
    fiscal_year INTEGER
);
CREATE TABLE app_users (
    user_id INTEGER PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    status TEXT DEFAULT 'pending',
    last_login TIMESTAMP,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    birth_date DATE,
    contact_number TEXT
);
CREATE TABLE users_metadata (
    metadata_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    ip_address TEXT,
    user_agent TEXT,
    session_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_assignment TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES app_users(user_id),
    task_description TEXT,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO company_branches (branch_id, branch_name, location_city, region_code) VALUES (1, 'North Office', 'New York', 'NY');
INSERT INTO company_branches (branch_id, branch_name, location_city, region_code) VALUES (2, 'West Office', 'Los Angeles', 'CA');
INSERT INTO departments (dept_id, dept_name, branch_id, budget_limit, fiscal_year) VALUES (101, 'Engineering', 1, 500000.00, 2024);
INSERT INTO departments (dept_id, dept_name, branch_id, budget_limit, fiscal_year) VALUES (102, 'Marketing', 2, 250000.00, 2024);
INSERT INTO app_users (user_id, username, email, dept_id) VALUES (1, 'admin_user', 'admin@corp.com', 101);
INSERT INTO app_users (user_id, username, email, dept_id) VALUES (2, 'guest_user', 'guest@corp.com', 102);
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (1, 1, 'John', 'Doe');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (2, 2, 'Jane', 'Smith');
INSERT INTO projects (project_id, project_name, dept_id) VALUES (500, 'Cloud Migration', 101);
INSERT INTO projects (project_id, project_name, dept_id) VALUES (501, 'Ad Campaign', 102);
INSERT INTO project_milestones (milestone_id, project_id, title, deadline) VALUES (10, 500, 'Design Phase', '2024-06-01');
INSERT INTO project_milestones (milestone_id, project_id, title, deadline) VALUES (11, 500, 'Implementation', '2024-12-01');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, estimated_hours) VALUES (1, 500, 1, 'Setup CI/CD', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, estimated_hours) VALUES (2, 501, 2, 'Design Banners', 20);
INSERT INTO project_members (membership_id, project_id, user_id, role_assignment) VALUES (1, 500, 1, 'Lead');
INSERT INTO project_members (membership_id, project_id, user_id, role_assignment) VALUES (2, 501, 2, 'Contributor');
INSERT INTO users_metadata (metadata_id, user_id, ip_address) VALUES (1, 1, '192.168.1.1');
INSERT INTO users_metadata (metadata_id, user_id, ip_address) VALUES (2, 2, '192.168.1.5');
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS middle_name TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS registration_ip TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS complexity_level INTEGER;
ALTER TABLE company_branches ADD COLUMN IF NOT EXISTS zip_code TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS profile_color_code TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS joined_at TIMESTAMP;
ALTER TABLE users_metadata ADD COLUMN IF NOT EXISTS device_type TEXT;
ALTER TABLE company_branches ADD COLUMN IF NOT EXISTS head_of_branch TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_room_number TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS account_tier TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS hobby_list TEXT;