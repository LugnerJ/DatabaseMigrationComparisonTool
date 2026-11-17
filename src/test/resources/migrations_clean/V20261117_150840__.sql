DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user_admin;
CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE ROLE viewer_role;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hired_date DATE,
    is_verified BOOLEAN DEFAULT FALSE,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    total_estimated_hours INTEGER,
    description TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assignment VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_points INTEGER,
    actual_points INTEGER,
    label_tag VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT manager_role TO app_user_admin;
INSERT INTO departments (dept_id, dept_name, dept_code, budget, manager_name) VALUES (1, 'Engineering', 'ENG', 500000.00, 'Alice Smith');
INSERT INTO departments (dept_id, dept_name, dept_code, budget, manager_name) VALUES (2, 'Marketing', 'MKT', 250000.00, 'Bob Jones');
INSERT INTO users_profiles (username, email, dept_id, first_name, last_name) VALUES ('jsmith', 'jsmith@company.com', 1, 'John', 'Smith');
INSERT INTO users_profiles (username, email, dept_id, first_name, last_name) VALUES ('droe', 'droe@company.com', 2, 'Jane', 'Doe');
INSERT INTO projects (project_name, status, priority, owner_id) VALUES ('Alpha Phase', 'In Progress', 1, 1);
INSERT INTO projects (project_name, status, priority, owner_id) VALUES ('Beta Launch', 'Planning', 2, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_title, estimated_points) VALUES (1, 1, 'Database Schema Setup', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_title, estimated_points) VALUES (1, 1, 'API Documentation', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_title, estimated_points) VALUES (2, 2, 'Market Research', 8);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level INTEGER;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE users_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reporter_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS phone_ext INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS git_repo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fiscal_year INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS employee_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_dept_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS is_remote BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS hours_spent NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_count_limit INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS overhead_rate NUMERIC(5, 2);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS slack_channel_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_required BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS country_code VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20)