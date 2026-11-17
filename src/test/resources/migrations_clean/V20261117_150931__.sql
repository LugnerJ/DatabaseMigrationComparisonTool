DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    department VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON users_profiles TO manager_role;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON tasks TO staff_user;
INSERT INTO users_profiles (username, email_address, full_name, department) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO users_profiles (username, email_address, full_name, department) VALUES ('dev_lead', 'lead@corp.com', 'Development Lead', 'Engineering');
INSERT INTO projects (project_name, description, budget, start_date, manager_id) VALUES ('Alpha Platform', 'Core migration project', 50000.00, '2024-01-01', 1);
INSERT INTO projects (project_name, description, budget, start_date, manager_id) VALUES ('Beta Integration', 'External API linking', 75000.00, '2024-02-01', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 2, 'Setup Architecture', 1, 40);
INSERT INTO tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 2, 'Define Schema', 1, 20);
INSERT INTO tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (2, 2, 'Build Middleware', 2, 80);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial task assigned');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Architecture design approved');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Schema needs review');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Schema defined');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Waiting for middleware');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead Developer');
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(20);
UPDATE users_profiles SET internal_code = 'ADM-001' WHERE username = 'admin_user';
UPDATE users_profiles SET internal_code = 'DEV-002' WHERE username = 'dev_lead';
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'in_progress';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 3;
ALTER TABLE projects ADD COLUMN region VARCHAR(30) DEFAULT 'Global';
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN skills TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN estimated_revenue NUMERIC(15, 2);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'internal';
ALTER TABLE users_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE tasks ADD COLUMN bug_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users_profiles ADD COLUMN training_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN availability_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE users_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_end_date DATE;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN home_address TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN build_version VARCHAR(50)