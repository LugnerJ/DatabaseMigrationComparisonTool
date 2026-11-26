DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_type VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITHOUT TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Alpha', 'Core System', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Beta', 'Beta System', 75000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Gamma', 'Gamma System', 100000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Design', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Database Schema', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'API Integration', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Security Audit', 3);
INSERT INTO profiles (user_id, bio) VALUES (1, 'Senior System Administrator');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Lead');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Started working on initial design');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Design approved by stakeholders');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Schema design in progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'API documentation review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Security constraints identified');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE profiles ADD COLUMN office_location VARCHAR(150);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE profiles ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(10,2);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE profiles ADD COLUMN certifications TEXT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_engineer_id INTEGER REFERENCES users(user_id);
ALTER TABLE profiles ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN task_role VARCHAR(100);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_date DATE;
ALTER TABLE profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(5,2);
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE profiles ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_notes TEXT;
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE profiles ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_cost_rate NUMERIC(15,2);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE tasks ADD COLUMN effort_estimate_days NUMERIC(10,2);
ALTER TABLE profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE project_members ADD COLUMN is_on_call BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE profiles ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE profiles ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE profiles ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN testing_framework VARCHAR(100);
ALTER TABLE profiles ADD COLUMN hobbies TEXT;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN work_hours_start TIME;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN is_super_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(50);
ALTER TABLE profiles ADD COLUMN work_hours_end TIME;
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(100);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN deployment_server VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE profiles ADD COLUMN preferred_editor VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(15,2);
ALTER TABLE users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE profiles ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN report_to_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN final_deadline DATE;
ALTER TABLE profiles ADD COLUMN public_profile_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;