DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    bio TEXT,
    birth_date DATE,
    preferences TEXT
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(12, 2)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
INSERT INTO system_users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO departments (dept_name, manager_id) VALUES ('Engineering', 1);
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Migration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Validation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Cleanup', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Training', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Logging Implementation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Strategy', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disaster Recovery', 5);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN auth_token VARCHAR(255);
ALTER TABLE system_users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN lockout_time TIMESTAMP;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN logs TEXT;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linked_in_profile TEXT;
ALTER TABLE user_profiles ADD COLUMN personal_website TEXT;
ALTER TABLE user_profiles ADD COLUMN resume_blob_ref VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE user_profiles ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE department_assignments ADD COLUMN start_date DATE;
ALTER TABLE department_assignments ADD COLUMN end_date DATE;
ALTER TABLE department_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE department_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE department_assignments ADD COLUMN notes TEXT;
ALTER TABLE department_assignments ADD COLUMN hours_per_week NUMERIC(4, 2);
ALTER TABLE department_assignments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE department_assignments ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE department_assignments ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE department_assignments ADD COLUMN skill_set_snapshot TEXT;
UPDATE system_users SET preferred_language = 'en-US' WHERE username = 'admin';
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET status = 'pending' WHERE project_id = 1;
UPDATE departments SET budget_code = 'B-100' WHERE dept_name = 'Engineering';
UPDATE user_profiles SET security_clearance_level = 'High' WHERE profile_id = 1;
COMMIT;