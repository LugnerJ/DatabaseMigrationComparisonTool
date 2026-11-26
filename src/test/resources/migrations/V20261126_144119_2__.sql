DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS app_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN IN ROLE manager_role;
CREATE ROLE app_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN IN ROLE developer_role;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_by INTEGER REFERENCES user_profiles(user_id),
    updated_at TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    milestone_id INTEGER,
    is_recurring BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN region_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN security_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN account_locked BOOLEAN;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN release_date DATE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN file_attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (name, description, status) VALUES ('Migration Alpha', 'Database Migration Project', 'In Progress');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Setup Schema', 'Open');
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE projects SET budget = 50000.00 WHERE project_id = 1;
UPDATE user_profiles SET is_active = TRUE WHERE user_id = 1;
UPDATE project_members SET is_lead = TRUE WHERE member_id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE projects SET priority = 1 WHERE project_id = 1;
UPDATE user_profiles SET security_level = 10 WHERE user_id = 1;
UPDATE projects SET is_confidential = FALSE WHERE project_id = 1;
UPDATE project_tasks SET is_blocked = FALSE WHERE task_id = 1;
UPDATE user_profiles SET notification_enabled = TRUE WHERE user_id = 1;
UPDATE projects SET audit_required = TRUE WHERE project_id = 1;
UPDATE project_tasks SET peer_review_required = TRUE WHERE task_id = 1;
UPDATE user_profiles SET mfa_enabled = TRUE WHERE user_id = 1;
UPDATE projects SET archive_status = FALSE WHERE project_id = 1;
UPDATE project_tasks SET sub_task_count = 0 WHERE task_id = 1;
UPDATE user_profiles SET account_locked = FALSE WHERE user_id = 1;
UPDATE projects SET version_number = '1.0.0' WHERE project_id = 1;
UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1;
UPDATE user_profiles SET theme_setting = 'Dark' WHERE user_id = 1;
UPDATE projects SET category_tag = 'Internal' WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 12 WHERE task_id = 1;
UPDATE user_profiles SET language_pref = 'EN' WHERE user_id = 1;
UPDATE projects SET target_market = 'Internal' WHERE project_id = 1;
UPDATE project_tasks SET quality_rating = 10 WHERE task_id = 1;
UPDATE user_profiles SET time_zone = 'UTC' WHERE user_id = 1;
UPDATE projects SET compliance_standard = 'ISO27001' WHERE project_id = 1;
UPDATE project_tasks SET is_recurring = FALSE WHERE task_id = 1;
UPDATE user_profiles SET region_id = 1 WHERE user_id = 1;
UPDATE projects SET documentation_link = 'http://wiki.corp' WHERE project_id = 1;
UPDATE project_tasks SET tag_list = 'Initial,Schema' WHERE task_id = 1;
UPDATE user_profiles SET secondary_email = 'backup@company.com' WHERE user_id = 1;
UPDATE projects SET feedback_score = 5 WHERE project_id = 1;
UPDATE project_tasks SET blocker_reason = 'None' WHERE task_id = 1;
UPDATE user_profiles SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE projects SET release_date = '2024-12-31' WHERE project_id = 1;
UPDATE project_tasks SET reviewer_id = 1 WHERE task_id = 1;
UPDATE user_profiles SET bio = 'Lead Developer' WHERE user_id = 1;
UPDATE projects SET description = 'Core Migration' WHERE project_id = 1;
UPDATE project_tasks SET file_attachment_path = '/docs/task1.pdf' WHERE task_id = 1;
UPDATE user_profiles SET department = 'Engineering' WHERE user_id = 1;
UPDATE projects SET name = 'Migration Final' WHERE project_id = 1;
UPDATE project_tasks SET title = 'Finalize Schema' WHERE task_id = 1;
UPDATE user_profiles SET office_location = 'HQ' WHERE user_id = 1;
UPDATE projects SET status = 'Finalized' WHERE project_id = 1;
UPDATE project_tasks SET status = 'Finalized' WHERE task_id = 1;